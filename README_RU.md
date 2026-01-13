# DevMaster.nvim

<h1 align="center">🚀 DevMaster.nvim</h1>

<p align="center">
Профессиональная среда разработки для Neovim
</p>

<p align="center">
Оптимизирован для Java, Kotlin, Spring Boot, Python, JavaScript, TypeScript, React, Angular
</p>

<p align="center">
  <a href="README.md">English</a> | <a href="README_RU.md">Русский</a>
</p>

---

## ✨ Возможности

- **🎯 Множество языков**: Java, Kotlin, Python, JS/TS, React, Angular, HTML, CSS
- **🔧 Интеграция LSP**: Умное автодополнение и диагностика кода
- **⚡ Автоформатирование**: Black, Prettier, Google Java Format
- **🔍 Навигация по коду**: Быстрый поиск через Telescope
- **📁 Файловый менеджер**: NvimTree с интеграцией Git
- **🎨 Красивый интерфейс**: Тема Catppuccin, Lualine, BufferLine
- **💻 Встроенный терминал**: Плавающий терминал с поддержкой LazyGit
- **🚀 Быстрый запуск**: Плагины загружаются по требованию

---

## 📋 Требования

- **Neovim** >= 0.9.0
- **Git** >= 2.19.0
- **Node.js** >= 16.0.0
- **npm** или **yarn**
- **Nerd Font** ([Скачать](https://www.nerdfonts.com/))

---

## 🔧 Установка

### Windows

```powershell
# Установка зависимостей (через Scoop)
scoop install git nodejs neovim gcc

# Бэкап старой конфигурации
Move-Item $env:LOCALAPPDATA\nvim $env:LOCALAPPDATA\nvim.backup -ErrorAction SilentlyContinue

# Установка DevMaster.nvim
git clone https://github.com/yourusername/DevMaster.nvim.git $env:LOCALAPPDATA\nvim

# Запуск Neovim (плагины установятся автоматически)
nvim
```

### Linux (Ubuntu/Debian)

```bash
# Установка зависимостей
sudo apt update
sudo apt install -y git curl build-essential

# Установка Node.js
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
sudo apt install -y nodejs

# Установка Neovim
sudo add-apt-repository ppa:neovim-ppa/stable
sudo apt update
sudo apt install -y neovim

# Бэкап старой конфигурации
mv ~/.config/nvim ~/.config/nvim.backup 2>/dev/null

# Установка DevMaster.nvim
git clone https://github.com/yourusername/DevMaster.nvim.git ~/.config/nvim

# Запуск Neovim
nvim
```

### macOS

```bash
# Установка зависимостей
brew install git node neovim gcc ripgrep fd

# Бэкап старой конфигурации
mv ~/.config/nvim ~/.config/nvim.backup 2>/dev/null

# Установка DevMaster.nvim
git clone https://github.com/yourusername/DevMaster.nvim.git ~/.config/nvim

# Запуск Neovim
nvim
```

---

## 🎮 Быстрый старт

### Первый запуск

1. Откройте Neovim: `nvim`
2. Подождите установки плагинов (2-5 минут)
3. Перезапустите Neovim после установки
4. Установите языковые серверы: `:Mason`

### Основные команды

| Команда | Действие |
|---------|----------|
| `Space` | Открыть меню команд |
| `Space e` | Файловый менеджер |
| `Space ff` | Найти файлы |
| `Space fg` | Поиск в файлах |
| `Space t` | Терминал |
| `Ctrl+s` | Сохранить |

### Установка языковых серверов

Откройте `:Mason` и установите нужные серверы:

**Python**: `pyright`, `ruff`, `black`, `mypy`
**JavaScript/TypeScript**: `ts_ls`, `prettier`, `eslint_d`
**Java/Kotlin**: `jdtls`, `kotlin_language_server`
**Web**: `html`, `cssls`, `tailwindcss`

---

## ⌨️ Горячие клавиши

> Нажмите `Space` в Neovim чтобы увидеть все доступные команды!

### Общие

| Комбинация | Действие |
|------------|----------|
| `Space` | Главная клавиша (показывает меню) |
| `Ctrl+s` | Сохранить файл |
| `Ctrl+q` | Выход |
| `Tab` | Следующий буфер |
| `Shift+Tab` | Предыдущий буфер |

### LSP

| Комбинация | Действие |
|------------|----------|
| `gd` | Перейти к определению |
| `K` | Документация |
| `Space ca` | Действия с кодом |
| `Space rn` | Переименовать |
| `Space fm` | Форматировать файл |
| `[d` / `]d` | Предыдущая/Следующая ошибка |

### Навигация по файлам

| Комбинация | Действие |
|------------|----------|
| `Space e` | Файловый менеджер |
| `Space ff` | Найти файлы |
| `Space fg` | Поиск по содержимому |
| `Space fb` | Найти буферы |

### Терминал

| Комбинация | Действие |
|------------|----------|
| `Space t` | Плавающий терминал |
| `Space gg` | LazyGit |
| `Ctrl+\` | Быстрый терминал |

Полный список: [KEYBINDINGS_RU.md](KEYBINDINGS_RU.md)

---

## 🎨 Поддерживаемые языки

### Полная поддержка (LSP + форматирование + линтинг)
✅ Python
✅ Java
✅ Kotlin
✅ JavaScript
✅ TypeScript
✅ React (JSX/TSX)
✅ Angular
✅ HTML/CSS

### Дополнительная поддержка
✅ Lua, Bash, Docker, SQL, Markdown, JSON, YAML и другие

---

## 🛠️ Настройка

### Смена темы

Отредактируйте `lua/core/colors.lua`:
```lua
local colorscheme = "tokyonight"  -- или "gruvbox", "onedark"
```

Доступны: `catppuccin`, `tokyonight`, `gruvbox`, `onedark`, `nightfox`, `kanagawa`

### Изменение горячих клавиш

Отредактируйте `lua/core/mappings.lua`

### Настройка LSP

Отредактируйте `lua/plugins/lsp.lua`

---

## 🐛 Решение проблем

### Плагины не загружаются?
```vim
:Lazy sync
```

### LSP не работает?
```vim
:Mason
:LspInfo
:checkhealth
```

### Очистить кэш
**Windows**:
```powershell
Remove-Item -Recurse $env:LOCALAPPDATA\nvim-data
```

**Linux/macOS**:
```bash
rm -rf ~/.local/share/nvim ~/.cache/nvim
```

---

## 📚 Документация

- [KEYBINDINGS.md](KEYBINDINGS.md) - Все горячие клавиши (English)
- [KEYBINDINGS_RU.md](KEYBINDINGS_RU.md) - Все горячие клавиши (Русский)
- [README.md](README.md) - Английская документация
- [FEATURES_RU.md](FEATURES_RU.md) - Обзор возможностей

---

## 📄 Лицензия

MIT License - свободно используйте и изменяйте!

---

## 🙏 Благодарности

Создано с помощью: Neovim, Lazy.nvim, Mason, LSP, Treesitter, Catppuccin

---

<p align="center">
  <b>Приятного кодирования! 🚀</b>
</p>
