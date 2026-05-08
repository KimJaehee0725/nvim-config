#!/usr/bin/env bash
set -euo pipefail

NVIM_VERSION="${NVIM_VERSION:-latest}"
CONFIG_SOURCE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_TARGET="${HOME}/.config/nvim"
BIN_DIR="${HOME}/.local/bin"
SHARE_DIR="${HOME}/.local/share"
NVIM_DIR="${SHARE_DIR}/nvim-linux-x86_64"

install_neovim() {
  local archive_url
  local tmpdir

  case "$(uname -m)" in
    x86_64)
      archive_url="https://github.com/neovim/neovim/releases/${NVIM_VERSION}/download/nvim-linux-x86_64.tar.gz"
      if [[ "${NVIM_VERSION}" == "latest" ]]; then
        archive_url="https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz"
      fi
      ;;
    *)
      echo "Unsupported architecture for this installer: $(uname -m)" >&2
      exit 1
      ;;
  esac

  tmpdir="$(mktemp -d)"
  trap 'rm -rf "${tmpdir}"' RETURN

  mkdir -p "${BIN_DIR}" "${SHARE_DIR}"
  curl -fsSL "${archive_url}" -o "${tmpdir}/nvim.tar.gz"
  tar -xzf "${tmpdir}/nvim.tar.gz" -C "${tmpdir}"
  rm -rf "${NVIM_DIR}"
  mv "${tmpdir}/nvim-linux-x86_64" "${NVIM_DIR}"
  ln -sfn "${NVIM_DIR}/bin/nvim" "${BIN_DIR}/nvim"
}

install_config() {
  local backup

  mkdir -p "$(dirname "${CONFIG_TARGET}")"
  if [[ -e "${CONFIG_TARGET}" || -L "${CONFIG_TARGET}" ]]; then
    backup="${CONFIG_TARGET}.backup.$(date +%Y%m%d%H%M%S)"
    mv "${CONFIG_TARGET}" "${backup}"
    echo "Backed up existing config to ${backup}"
  fi

  cp -a "${CONFIG_SOURCE}" "${CONFIG_TARGET}"
  rm -rf "${CONFIG_TARGET}/.git"
}

install_optional_tools() {
  if command -v npm >/dev/null 2>&1; then
    npm install -g tree-sitter-cli
  fi

  if command -v uv >/dev/null 2>&1; then
    uv tool install ruff || true
  fi
}

sync_neovim() {
  export PATH="${BIN_DIR}:${PATH}"

  nvim --headless '+Lazy! sync' +qa
  nvim --headless '+MasonToolsInstallSync' +qa
  nvim --headless \
    '+TSInstallSync bash c cpp css html javascript json lua markdown markdown_inline python query regex tsx typescript vim vimdoc yaml' \
    +qa
  nvim --headless '+lua print("nvim-start-ok")' +qa
}

install_neovim
install_config
install_optional_tools
sync_neovim

echo "Neovim installed at ${BIN_DIR}/nvim"
