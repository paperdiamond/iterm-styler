# iterm-styler

Style your iTerm2 tabs with custom titles, emoji icons, and colors.

Perfect for distinguishing between multiple terminal sessions (Claude, Docker, logs, etc.).

![demo](demo.gif)

## Installation

### Manual

1. Clone the repository:
   ```bash
   git clone https://github.com/paperdiamond/iterm-styler.git ~/.iterm-styler
   ```

2. Add to your `~/.zshrc`:
   ```bash
   source ~/.iterm-styler/iterm-styler.zsh
   ```

3. Reload your shell:
   ```bash
   source ~/.zshrc
   ```

### Oh My Zsh

1. Clone into your custom plugins directory:
   ```bash
   git clone https://github.com/paperdiamond/iterm-styler.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/iterm-styler
   ```

2. Add to your plugins list in `~/.zshrc`:
   ```bash
   plugins=(... iterm-styler)
   ```

### Homebrew (coming soon)

```bash
brew install paperdiamond/tap/iterm-styler
```

## Usage

```bash
title "My Title" [icon] [color]
```

### Examples

```bash
title "Claude" robot purple     # 🤖 Claude with purple tab
title "Docker" whale cyan       # 🐳 Docker with cyan tab
title "API" bolt blue           # ⚡ API with blue tab
title "Hotfix" fire red         # 🔥 Hotfix with red tab
title "Logs" "" yellow          # Logs with yellow tab (no icon)
title "Reset" "" reset          # Reset tab color to default
```

### Available Icons

| Icon | Emoji | Icon | Emoji |
|------|-------|------|-------|
| robot | 🤖 | skull | 💀 |
| whale | 🐳 | rocket | 🚀 |
| fire | 🔥 | bug | 🐛 |
| gear | ⚙️ | bolt | ⚡ |
| star | ⭐ | check | ✅ |
| warn | ⚠️ | db | 🗄️ |
| web | 🌐 | lock | 🔒 |
| key | 🔑 | cloud | ☁️ |
| heart | ❤️ | python | 🐍 |
| node | 📗 | ruby | 💎 |

### Available Colors

| Color | Description |
|-------|-------------|
| red | Errors, hotfixes |
| green | Success, running |
| blue | Default, main |
| purple | AI/Claude sessions |
| cyan | Docker, infrastructure |
| yellow | Warnings, caution |
| orange | Builds, compiling |
| pink | Misc |
| reset | Reset to default |

### Help

```bash
title help
```

## Adding Custom Icons

Edit the `iterm-styler.zsh` file and add your icons to the case statement:

```bash
case "$icon" in
  myicon)  emoji="🎉 " ;;
  # ... existing icons
esac
```

## Requirements

- iTerm2 (macOS)
- Zsh

## License

MIT
