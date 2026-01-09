<div align="center">

# ✨ iterm-styler

**Style your iTerm2 tabs with custom titles, emoji icons, and colors**

Perfect for distinguishing between multiple terminal sessions

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Made for iTerm2](https://img.shields.io/badge/Made%20for-iTerm2-green.svg)](https://iterm2.com/)
[![Shell: zsh](https://img.shields.io/badge/Shell-zsh-blue.svg)](https://www.zsh.org/)

![demo](demo.gif)

</div>

---

## 🎯 Why?

Running multiple terminal sessions? Claude in one tab, Docker in another, logs somewhere else?

**Stop squinting at identical tabs.** Give each one a name, icon, and color in seconds.

```bash
title "Claude" robot purple     # 🤖 Claude with purple tab
title "Docker" whale cyan       # 🐳 Docker with cyan tab
title "Hotfix" fire red         # 🔥 Hotfix with red tab
```

---

## 📦 Installation

### Homebrew (Recommended)

```bash
brew install paperdiamond/tap/iterm-styler
```

Then add to your `~/.zshrc`:
```bash
source $(brew --prefix)/opt/iterm-styler/iterm-styler.zsh
```

### Manual

```bash
# 1. Clone
git clone https://github.com/paperdiamond/iterm-styler.git ~/.iterm-styler

# 2. Add to ~/.zshrc
echo 'source ~/.iterm-styler/iterm-styler.zsh' >> ~/.zshrc

# 3. Reload
source ~/.zshrc
```

### Oh My Zsh

```bash
# 1. Clone to plugins
git clone https://github.com/paperdiamond/iterm-styler.git \
  ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/iterm-styler

# 2. Add to plugins in ~/.zshrc
plugins=(... iterm-styler)
```

---

## 🚀 Usage

```bash
title "My Title" [icon] [color]
```

### Quick Examples

```bash
title "Claude" robot purple     # 🤖 Claude with purple tab
title "Docker" whale cyan       # 🐳 Docker with cyan tab
title "API" bolt blue           # ⚡ API with blue tab
title "Hotfix" fire red         # 🔥 Hotfix with red tab
title "Logs" "" yellow          # Logs with yellow tab (no icon)
title "Reset" "" reset          # Reset tab color to default
```

### 💡 Pro tip

Type `title help` to see all available icons and colors right in your terminal.

---

## 🎨 Icons

| | | | |
|:---:|:---:|:---:|:---:|
| `robot` 🤖 | `skull` 💀 | `whale` 🐳 | `rocket` 🚀 |
| `fire` 🔥 | `bug` 🐛 | `gear` ⚙️ | `bolt` ⚡ |
| `star` ⭐ | `check` ✅ | `warn` ⚠️ | `db` 🗄️ |
| `web` 🌐 | `lock` 🔒 | `key` 🔑 | `cloud` ☁️ |
| `heart` ❤️ | `python` 🐍 | `node` 📗 | `ruby` 💎 |

---

## 🌈 Colors

| Color | Use Case |
|:------|:---------|
| 🔴 `red` | Errors, hotfixes |
| 🟢 `green` | Success, running |
| 🔵 `blue` | Default, main |
| 🟣 `purple` | AI / Claude sessions |
| 🩵 `cyan` | Docker, infrastructure |
| 🟡 `yellow` | Warnings |
| 🟠 `orange` | Builds |
| 🩷 `pink` | Misc |
| ⬜ `reset` | Back to default |

---

## 🔧 Customization

Want to add your own icons? Edit `iterm-styler.zsh`:

```bash
case "$icon" in
  myicon)  emoji="🎉 " ;;
  # ... existing icons
esac
```

---

## 📋 Requirements

- [iTerm2](https://iterm2.com/) (macOS)
- Zsh

---

## 🤝 Contributing

PRs welcome! Feel free to add more icons, colors, or features.

---

## 📄 License

MIT - do whatever you want with it.

---

<div align="center">

**Made with ☕ and too many terminal tabs**

</div>
