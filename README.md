# DevMaster.nvim

<h1 align="center">🚀 DevMaster.nvim</h1>

<p align="center">
Professional Multi-Language Development Environment for Neovim
</p>

<p align="center">
Optimized for Java, Kotlin, Spring Boot, Python, JavaScript, TypeScript, React, Angular
</p>

<p align="center">
  <a href="README.md">English</a> | <a href="README_RU.md">Русский</a>
</p>

---

## ✨ Features

- **🎯 Multi-Language Support**: Java, Kotlin, Python, JS/TS, React, Angular, HTML, CSS
- **🔧 LSP Integration**: Smart code completion and diagnostics
- **⚡ Auto-formatting**: Black, Prettier, Google Java Format
- **🔍 Code Navigation**: Telescope fuzzy finder
- **📁 File Explorer**: NvimTree with Git integration
- **🎨 Beautiful UI**: Catppuccin theme, Lualine, BufferLine
- **💻 Integrated Terminal**: Floating terminal with LazyGit support
- **🚀 Fast Startup**: Lazy-loaded plugins

---

## 📋 Requirements

- **Neovim** >= 0.9.0
- **Git** >= 2.19.0
- **Node.js** >= 16.0.0
- **npm** or **yarn**
- **A Nerd Font** ([Download](https://www.nerdfonts.com/))

---

## 🔧 Installation

### Windows

```powershell
# Install prerequisites (using Scoop)
scoop install git nodejs neovim gcc

# Backup old config
Move-Item $env:LOCALAPPDATA\nvim $env:LOCALAPPDATA\nvim.backup -ErrorAction SilentlyContinue

# Install DevMaster.nvim
git clone https://github.com/yourusername/DevMaster.nvim.git $env:LOCALAPPDATA\nvim

# Launch Neovim (plugins will auto-install)
nvim
```

### Linux (Ubuntu/Debian)

```bash
# Install prerequisites
sudo apt update
sudo apt install -y git curl build-essential

# Install Node.js
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
sudo apt install -y nodejs

# Install Neovim
sudo add-apt-repository ppa:neovim-ppa/stable
sudo apt update
sudo apt install -y neovim

# Backup old config
mv ~/.config/nvim ~/.config/nvim.backup 2>/dev/null

# Install DevMaster.nvim
git clone https://github.com/yourusername/DevMaster.nvim.git ~/.config/nvim

# Launch Neovim
nvim
```

### macOS

```bash
# Install prerequisites
brew install git node neovim gcc ripgrep fd

# Backup old config
mv ~/.config/nvim ~/.config/nvim.backup 2>/dev/null

# Install DevMaster.nvim
git clone https://github.com/yourusername/DevMaster.nvim.git ~/.config/nvim

# Launch Neovim
nvim
```

---

## 🎮 Quick Start

### First Launch

1. Open Neovim: `nvim`
2. Wait for plugins to install (2-5 minutes)
3. Restart Neovim after installation completes
4. Install language servers: `:Mason`

### Essential Commands

| Command | Action |
|---------|--------|
| `Space` | Open command menu |
| `Space e` | Toggle file explorer |
| `Space ff` | Find files |
| `Space fg` | Search in files |
| `Space t` | Toggle terminal |
| `Ctrl+s` | Save file |

### Install Language Servers

Open `:Mason` and install needed servers:

**Python**: `pyright`, `ruff`, `black`, `mypy`
**JavaScript/TypeScript**: `ts_ls`, `prettier`, `eslint_d`
**Java/Kotlin**: `jdtls`, `kotlin_language_server`
**Web**: `html`, `cssls`, `tailwindcss`

---

## ⌨️ Key Mappings

> Press `Space` in Neovim to see all available shortcuts!

### General

| Shortcut | Action |
|----------|--------|
| `Space` | Leader key (shows menu) |
| `Ctrl+s` | Save file |
| `Ctrl+q` | Quit |
| `Tab` | Next buffer |
| `Shift+Tab` | Previous buffer |

### LSP

| Shortcut | Action |
|----------|--------|
| `gd` | Go to definition |
| `K` | Hover documentation |
| `Space ca` | Code actions |
| `Space rn` | Rename symbol |
| `Space fm` | Format file |
| `[d` / `]d` | Previous/Next diagnostic |

### File Navigation

| Shortcut | Action |
|----------|--------|
| `Space e` | Toggle file explorer |
| `Space ff` | Find files |
| `Space fg` | Live grep |
| `Space fb` | Find buffers |

### Terminal

| Shortcut | Action |
|----------|--------|
| `Space t` | Floating terminal |
| `Space gg` | LazyGit |
| `Ctrl+\` | Quick terminal |

Full shortcuts list: [KEYBINDINGS.md](KEYBINDINGS.md)

---

## 🎨 Supported Languages

### Full Support (LSP + Format + Lint)
✅ Python
✅ Java
✅ Kotlin
✅ JavaScript
✅ TypeScript
✅ React (JSX/TSX)
✅ Angular
✅ HTML/CSS

### Additional Support
✅ Lua, Bash, Docker, SQL, Markdown, JSON, YAML, and more

---

## 🛠️ Customization

### Change Theme

Edit `lua/core/colors.lua`:
```lua
local colorscheme = "tokyonight"  -- or "gruvbox", "onedark"
```

Available: `catppuccin`, `tokyonight`, `gruvbox`, `onedark`, `nightfox`, `kanagawa`

### Modify Shortcuts

Edit `lua/core/mappings.lua`

### Configure LSP

Edit `lua/plugins/lsp.lua`

---

## 🐛 Troubleshooting

### Plugins not loading?
```vim
:Lazy sync
```

### LSP not working?
```vim
:Mason
:LspInfo
:checkhealth
```

### Clear cache
**Windows**:
```powershell
Remove-Item -Recurse $env:LOCALAPPDATA\nvim-data
```

**Linux/macOS**:
```bash
rm -rf ~/.local/share/nvim ~/.cache/nvim
```

---

## 📚 Documentation

- [KEYBINDINGS.md](KEYBINDINGS.md) - Complete shortcuts reference
- [KEYBINDINGS_RU.md](KEYBINDINGS_RU.md) - Shortcuts in Russian
- [README_RU.md](README_RU.md) - Russian documentation
- [FEATURES_RU.md](FEATURES_RU.md) - Feature highlights (Russian)

---

## 📄 License

MIT License - Free to use and modify!

---

## 🙏 Credits

Built with: Neovim, Lazy.nvim, Mason, LSP, Treesitter, Catppuccin

---

<p align="center">
  <b>Happy Coding! 🚀</b>
</p>
