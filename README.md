# nvim-config

Personal Neovim setup used on local machines and in the Dolphin development
container.

## Includes

- Neovim config managed by `lazy.nvim`
- Telescope, nvim-tree, gitsigns, Comment.nvim, todo-comments
- Tree-sitter parsers for common web, Python, shell, Lua, Markdown, and YAML work
- LSP setup for Lua, TypeScript/JavaScript, Python, Bash, JSON, YAML, HTML, and CSS
- Completion with `nvim-cmp` and LuaSnip
- Formatting with Conform, Prettier, Ruff, shfmt, and StyLua
- OSC52 clipboard fallback for terminal/remote sessions

## Install

```bash
git clone https://github.com/KimJaehee0725/nvim-config.git ~/nvim-config
bash ~/nvim-config/install.sh
```

The install script places Neovim under `~/.local/share/nvim-linux-x86_64`,
links `~/.local/bin/nvim`, copies this config to `~/.config/nvim`, installs
available helper tools, and runs a headless plugin sync.

## Useful Keys

- `<Space>ff`: find files
- `<Space>fg`: live grep
- `<Space>ee`: toggle file tree
- `<Space>f`: format
- `gd`, `gr`, `K`, `<Space>ca`: LSP definition, references, hover, code action
