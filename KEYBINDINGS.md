# ⌨️ Keyboard Shortcuts Reference

Complete list of all keyboard shortcuts in DevMaster.nvim

> **Tip:** Press `Space` in Neovim to see an interactive menu with all shortcuts!

---

## 🎯 General

| Shortcut | Mode | Action |
|----------|------|--------|
| `Space` | Normal | Leader key (opens menu) |
| `Ctrl+s` | Normal/Insert | Save file |
| `Ctrl+q` | Normal | Quit |
| `Ctrl+a` | Normal | Copy all text |
| `Esc` | Normal | Clear search highlight |

---

## 🪟 Window Management

| Shortcut | Mode | Action |
|----------|------|--------|
| `Ctrl+h` | Normal | Move to left window |
| `Ctrl+j` | Normal | Move to bottom window |
| `Ctrl+k` | Normal | Move to top window |
| `Ctrl+Up` | Normal | Decrease window height |
| `Ctrl+Down` | Normal | Increase window height |
| `Ctrl+Left` | Normal | Decrease window width |
| `Ctrl+Right` | Normal | Increase window width |

---

## 📁 File Explorer (NvimTree)

| Shortcut | Mode | Action |
|----------|------|--------|
| `Space e` | Normal | Toggle file explorer |
| `Space tf` | Normal | Focus file explorer |

### Inside NvimTree:
| Key | Action |
|-----|--------|
| `Enter` | Open file/folder |
| `a` | Create new file/folder |
| `d` | Delete |
| `r` | Rename |
| `x` | Cut |
| `c` | Copy |
| `p` | Paste |
| `y` | Copy name |
| `Y` | Copy relative path |
| `gy` | Copy absolute path |
| `R` | Refresh |
| `H` | Toggle hidden files |
| `q` | Close |

---

## 🔍 Telescope (Fuzzy Finder)

| Shortcut | Mode | Action |
|----------|------|--------|
| `Space ff` | Normal | Find files |
| `Space fg` | Normal | Live grep (search in files) |
| `Space fb` | Normal | Find buffers |
| `Space fh` | Normal | Help tags |
| `Space fr` | Normal | Recent files |

### Inside Telescope:
| Key | Action |
|-----|--------|
| `Ctrl+j/k` or `Up/Down` | Navigate results |
| `Enter` | Open file |
| `Ctrl+x` | Open in horizontal split |
| `Ctrl+v` | Open in vertical split |
| `Ctrl+t` | Open in new tab |
| `Esc` | Close |

---

## 📝 Buffer Management

| Shortcut | Mode | Action |
|----------|------|--------|
| `Tab` | Normal | Next buffer |
| `Shift+Tab` | Normal | Previous buffer |
| `Space x` | Normal | Pick buffer to close |
| `Space bc` | Normal | Close all other buffers |

---

## 💻 Terminal

| Shortcut | Mode | Action |
|----------|------|--------|
| `Space t` | Normal | Toggle floating terminal |
| `Space th` | Normal | Toggle horizontal terminal |
| `Space tv` | Normal | Toggle vertical terminal |
| `Ctrl+\` | Normal | Quick toggle terminal |
| `Space gg` | Normal | Open LazyGit |

---

## 🔧 LSP (Language Server)

### Navigation
| Shortcut | Mode | Action |
|----------|------|--------|
| `gd` | Normal | Go to definition |
| `gD` | Normal | Go to declaration |
| `gi` | Normal | Go to implementation |
| `gr` | Normal | Show references |
| `K` | Normal | Hover documentation |
| `Ctrl+k` | Normal/Insert | Signature help |
| `Space D` | Normal | Type definition |

### Code Actions
| Shortcut | Mode | Action |
|----------|------|--------|
| `Space ca` | Normal/Visual | Code actions |
| `Space rn` | Normal | Rename symbol |
| `Space fm` | Normal | Format file |

### Diagnostics
| Shortcut | Mode | Action |
|----------|------|--------|
| `Space e` | Normal | Show diagnostic float |
| `[d` | Normal | Previous diagnostic |
| `]d` | Normal | Next diagnostic |
| `Space q` | Normal | Diagnostic list |
| `Space xx` | Normal | Toggle diagnostics panel |
| `Space xd` | Normal | Document diagnostics |

---

## ✏️ Editing

### Comments
| Shortcut | Mode | Action |
|----------|------|--------|
| `gcc` | Normal | Toggle line comment |
| `gbc` | Normal | Toggle block comment |
| `gc` | Visual | Toggle comment |

### Surround
| Shortcut | Mode | Action |
|----------|------|--------|
| `ys{motion}{char}` | Normal | Surround with character |
| `yss{char}` | Normal | Surround entire line |
| `S{char}` | Visual | Surround selection |
| `ds{char}` | Normal | Delete surround |
| `cs{old}{new}` | Normal | Change surround |

### Movement
| Shortcut | Mode | Action |
|----------|------|--------|
| `Alt+j` | Normal/Visual | Move line down |
| `Alt+k` | Normal/Visual | Move line up |
| `Alt+h` | Normal/Visual | Move left |
| `Alt+l` | Normal/Visual | Move right |

### Visual Mode
| Shortcut | Mode | Action |
|----------|------|--------|
| `<` | Visual | Indent left (repeatable) |
| `>` | Visual | Indent right (repeatable) |
| `J` | Visual | Move selection down |
| `K` | Visual | Move selection up |
| `p` | Visual | Paste without yanking |

---

## 📦 Package Management

| Shortcut | Mode | Action |
|----------|------|--------|
| `Space m` | Normal | Open Mason (LSP installer) |

### Package.json (JS/TS projects)
| Shortcut | Mode | Action |
|----------|------|--------|
| `Space ns` | Normal | Show package versions |
| `Space nc` | Normal | Hide package versions |
| `Space nt` | Normal | Toggle package versions |
| `Space nu` | Normal | Update package |
| `Space nd` | Normal | Delete package |
| `Space ni` | Normal | Install package |
| `Space np` | Normal | Change package version |

---

## 🎨 TODO Comments

| Shortcut | Mode | Action |
|----------|------|--------|
| `Space td` | Normal | Search TODO comments |

---

## 🎮 Fun

| Shortcut | Mode | Action |
|----------|------|--------|
| `Space fml` | Normal | Make it rain animation |
| `Space gol` | Normal | Game of Life animation |

---

## 🔄 Autocompletion

| Shortcut | Mode | Action |
|----------|------|--------|
| `Ctrl+Space` | Insert | Trigger completion |
| `Tab` | Insert | Next completion item |
| `Shift+Tab` | Insert | Previous completion item |
| `Enter` | Insert | Confirm selection |
| `Ctrl+e` | Insert | Abort completion |
| `Ctrl+f` | Insert | Scroll docs down |
| `Ctrl+b` | Insert | Scroll docs up |

---

## 📊 Git

| Shortcut | Mode | Action |
|----------|------|--------|
| `Space gg` | Normal | Open LazyGit |

---

## ℹ️ Help

| Shortcut | Mode | Action |
|----------|------|--------|
| `Space` | Normal | Show all shortcuts (Which-Key) |
| `:help <topic>` | Command | Neovim help |
| `:checkhealth` | Command | Check Neovim health |
| `:Mason` | Command | LSP installer |
| `:Lazy` | Command | Plugin manager |

---

## 🎯 Pro Tips

1. **Explore with Space**: Press `Space` and wait to see all available shortcuts
2. **Visual Mode**: Select text first, then use shortcuts for better control
3. **Repeatable Actions**: Use `.` to repeat the last action
4. **Macros**: Record with `q{letter}`, execute with `@{letter}`
5. **Marks**: Set with `m{letter}`, jump with `'{letter}`

---

For more help, see [README.md](README.md) or [README_RU.md](README_RU.md)
