# 📁 DevMaster.nvim - Project Structure

Complete overview of the project organization and file purposes.

---

## 🗂️ Directory Tree

```
DevMaster.nvim/
├── init.lua                     # Main entry point
├── README.md                    # Complete documentation
├── QUICKSTART.md                # Quick start guide
├── KEYBINDINGS.md               # All keyboard shortcuts
├── CONTRIBUTING.md              # Contribution guidelines
├── PROJECT_STRUCTURE.md         # This file
├── LICENSE                      # MIT License
├── .gitignore                   # Git ignore rules
│
├── lua/
│   ├── core/                    # Core configuration
│   │   ├── configs.lua          # Neovim basic settings
│   │   ├── mappings.lua         # Keyboard shortcuts
│   │   ├── plugins.lua          # Plugin definitions (Lazy.nvim)
│   │   └── colors.lua           # Color scheme settings
│   │
│   └── plugins/                 # Plugin configurations
│       ├── lsp.lua              # LSP servers (Java, Kotlin, Python, JS/TS, etc.)
│       ├── mason.lua            # LSP/tool installer
│       ├── cmp.lua              # Autocompletion
│       ├── treesitter.lua       # Syntax highlighting
│       ├── nvim-tree.lua        # File explorer
│       ├── telescope.lua        # Fuzzy finder
│       ├── lualine.lua          # Status line
│       ├── bufferline.lua       # Buffer tabs
│       ├── dashboard.lua        # Start screen
│       ├── colorizer.lua        # Color highlighter
│       ├── indent.lua           # Indent guides
│       ├── trouble.lua          # Diagnostics panel
│       ├── todo.lua             # TODO comments
│       ├── formatting.lua       # Code formatting (Conform.nvim)
│       ├── linting.lua          # Code linting (nvim-lint)
│       ├── gitsigns.lua         # Git integration
│       ├── autopairs.lua        # Auto close brackets
│       ├── comment.lua          # Easy commenting
│       ├── surround.lua         # Surround text objects
│       ├── mini.lua             # Mini utilities
│       ├── toggleterm.lua       # Floating terminal
│       ├── whichkey.lua         # Keyboard shortcuts helper
│       ├── session.lua          # Session management
│       ├── cellular.lua         # Fun animations
│       ├── noice.lua            # Better UI
│       ├── neoscroll.lua        # Smooth scrolling
│       ├── typescript.lua       # TypeScript utilities
│       └── package-info.lua     # Package.json utilities
```

---

## 📄 File Descriptions

### Root Files

#### `init.lua`
Main entry point that loads all configurations in the correct order:
1. Core settings
2. Plugin definitions
3. Plugin configurations

#### `README.md`
Complete documentation including:
- Features overview
- Installation instructions (Windows, Linux, macOS)
- Usage guide
- Troubleshooting
- Customization tips

#### `QUICKSTART.md`
5-minute quick start guide for impatient developers.

#### `KEYBINDINGS.md`
Complete keyboard shortcuts reference with categories.

#### `CONTRIBUTING.md`
Guidelines for contributing to the project.

#### `LICENSE`
MIT License for the project.

#### `.gitignore`
Git ignore rules for Neovim-specific files.

---

## 🎯 Core Configuration (`lua/core/`)

### `configs.lua`
Basic Neovim settings:
- Line numbers, relative numbers
- Tabs and indentation (4 spaces default, 2 for JS/TS)
- Search settings
- Mouse support
- Clipboard integration
- Performance optimizations
- Language-specific autocmds

### `mappings.lua`
All keyboard shortcuts:
- Leader key (Space)
- General shortcuts (save, quit, copy)
- Window navigation
- Plugin-specific bindings
- LSP shortcuts
- Custom text object movements

### `plugins.lua`
Plugin definitions using Lazy.nvim:
- LSP & completion plugins
- Syntax highlighting (Treesitter)
- File navigation (NvimTree, Telescope)
- UI enhancements
- Git integration
- Editing tools
- Language-specific plugins

### `colors.lua`
Color scheme configuration:
- Default: Catppuccin Mocha
- Fallback handling
- Theme customization options
- Transparency settings (commented out)

---

## 🔧 Plugin Configurations (`lua/plugins/`)

### Language Support

#### `lsp.lua` (Most Important!)
LSP server configurations for:
- **Python**: Pyright + Ruff
- **JavaScript/TypeScript**: tsserver
- **Angular**: angularls
- **Java**: jdtls
- **Kotlin**: kotlin_language_server
- **HTML/CSS**: html, cssls, tailwindcss, emmet_ls
- **JSON/YAML**: jsonls, yamlls (with schemastore)
- **Lua**: lua_ls (for Neovim config development)
- **Bash**: bashls
- **Docker**: dockerls
- **SQL**: sqlls
- **Markdown**: marksman

Features:
- Diagnostics configuration
- Custom keybindings for each buffer
- Hover documentation
- Code actions
- Formatting
- References and definitions

#### `mason.lua`
Automatic installation of:
- LSP servers
- Formatters (Black, Prettier, Google Java Format)
- Linters (ESLint, MyPy, Checkstyle)
- Debuggers

#### `treesitter.lua`
Syntax highlighting for 30+ languages:
- Incremental selection
- Text objects (functions, classes, parameters)
- Smart indentation
- Code folding

#### `cmp.lua`
Autocompletion:
- LSP-based completion
- Snippet support (LuaSnip)
- Buffer and path completion
- Custom icons for completion items
- Tab/S-Tab navigation
- Language-specific snippets (Python, Java, React)

---

### File Navigation

#### `nvim-tree.lua`
File explorer:
- Git integration
- Custom file filters
- Icons and highlighting

#### `telescope.lua`
Fuzzy finder:
- File search
- Live grep
- Buffer search
- Help tags
- Custom keybindings

---

### UI Enhancements

#### `lualine.lua`
Status line showing:
- Mode
- Git branch and diff
- File path
- Diagnostics
- File type
- Position

#### `bufferline.lua`
Buffer tabs with:
- Diagnostics
- Close buttons
- File icons
- Git status

#### `dashboard.lua`
Start screen with:
- Quick shortcuts
- Recent files
- Projects
- Custom footer

#### `colorizer.lua`
Highlights color codes in:
- CSS
- HTML
- Lua files

#### `indent.lua`
Visual indent guides with scope highlighting.

#### `noice.lua`
Better UI for:
- Command line
- Messages
- Popups

#### `neoscroll.lua`
Smooth scrolling animations.

---

### Code Quality

#### `formatting.lua` (Conform.nvim)
Auto-formatting on save for:
- Python: Black + isort
- JavaScript/TypeScript: Prettier
- Java: Google Java Format
- HTML/CSS: Prettier
- Shell: shfmt
- SQL: sql-formatter

#### `linting.lua` (nvim-lint)
Real-time linting for:
- Python: MyPy
- JavaScript/TypeScript: ESLint
- Java: Checkstyle
- Shell: shellcheck
- Markdown: markdownlint

#### `trouble.lua`
Diagnostics panel showing:
- Errors
- Warnings
- Hints
- TODOs

#### `todo.lua`
Highlight and search for:
- TODO
- FIXME
- HACK
- NOTE
- WARN

---

### Git Integration

#### `gitsigns.lua`
Git decorations:
- Line additions/deletions
- Blame
- Stage hunks
- Navigate changes

---

### Editing Enhancements

#### `autopairs.lua`
Auto-close:
- Brackets: (), [], {}
- Quotes: "", '', ``
- Tags (HTML)

#### `comment.lua`
Easy commenting:
- Line comments: `gcc`
- Block comments: `gbc`
- Visual mode support

#### `surround.lua`
Surround text with:
- Quotes
- Brackets
- Tags
- Custom characters

#### `mini.lua`
Mini utilities:
- Move lines up/down
- Smart indentation

---

### Terminal

#### `toggleterm.lua`
Floating terminal:
- Multiple directions (float, horizontal, vertical)
- LazyGit integration
- Persistent terminals

---

### Utilities

#### `whichkey.lua`
Interactive keyboard shortcuts menu:
- Shows available shortcuts
- Organized by category
- Descriptions for each shortcut

#### `session.lua`
Session management:
- Auto-save sessions
- Restore last session
- Per-project sessions

#### `cellular.lua`
Fun animations:
- Make it rain
- Game of Life

---

### Language-Specific

#### `typescript.lua`
TypeScript utilities:
- Organize imports
- Fix all
- Rename file

#### `package-info.lua`
For JavaScript/TypeScript projects:
- Show package versions in package.json
- Update packages
- Install/delete packages

---

## 🎨 Supported Languages

### Full Support (LSP + Formatting + Linting)
✅ Python
✅ Java
✅ Kotlin
✅ JavaScript
✅ TypeScript
✅ JSX/TSX (React)
✅ Angular
✅ HTML
✅ CSS/SCSS
✅ JSON
✅ YAML

### LSP Support
✅ Lua
✅ Bash
✅ Docker
✅ SQL
✅ Markdown
✅ Tailwind CSS

### Syntax Highlighting (Treesitter)
✅ All of the above plus:
- C/C++
- Rust
- Go
- TOML
- XML
- Git configs
- And 20+ more

---

## 🔄 Configuration Flow

1. **Neovim starts** → Loads `init.lua`
2. **Load core settings** → `lua/core/configs.lua`
3. **Load plugin manager** → `lua/core/plugins.lua` (Lazy.nvim)
4. **Install/load plugins** → Lazy.nvim downloads missing plugins
5. **Load keybindings** → `lua/core/mappings.lua`
6. **Load theme** → `lua/core/colors.lua`
7. **Configure LSP** → `lua/plugins/lsp.lua`
8. **Configure UI** → All `lua/plugins/*.lua` files
9. **Ready to code!**

---

## 🎯 Adding New Languages

To add support for a new language:

1. **Add LSP in `lua/plugins/lsp.lua`**:
   ```lua
   lspconfig.your_lsp.setup {
       on_attach = on_attach,
       capabilities = capabilities,
   }
   ```

2. **Add to Mason in `lua/plugins/mason.lua`**:
   ```lua
   ensure_installed = {
       -- ...
       "your_lsp",
   }
   ```

3. **Add to Treesitter in `lua/plugins/treesitter.lua`**:
   ```lua
   ensure_installed = {
       -- ...
       "your_language",
   }
   ```

4. **Add formatter in `lua/plugins/formatting.lua`**:
   ```lua
   formatters_by_ft = {
       your_language = { "your_formatter" },
   }
   ```

5. **Add linter in `lua/plugins/linting.lua`**:
   ```lua
   linters_by_ft = {
       your_language = { "your_linter" },
   }
   ```

---

## 📚 Key Technologies

- **Neovim** - Text editor
- **Lazy.nvim** - Plugin manager
- **LSP (Language Server Protocol)** - Intelligent code completion
- **Treesitter** - Advanced syntax highlighting
- **Mason** - LSP installer
- **nvim-cmp** - Completion engine
- **Telescope** - Fuzzy finder
- **Catppuccin** - Color scheme

---

## 🔗 See Also

- [README.md](README.md) - Complete documentation
- [QUICKSTART.md](QUICKSTART.md) - Quick start guide
- [KEYBINDINGS.md](KEYBINDINGS.md) - Keyboard shortcuts
- [CONTRIBUTING.md](CONTRIBUTING.md) - How to contribute

---

**Last Updated**: 2025-01-11
**Version**: 1.0.0
