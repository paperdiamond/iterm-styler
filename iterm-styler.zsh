# iterm-styler - Style your iTerm2 tabs with titles, icons, and colors
# https://github.com/paperdiamond/iterm-styler

# Set iTerm2 tab title with optional emoji and color
# Usage: title "My Title" [icon] [color]
function title() {
  local text="$1"
  local icon="$2"
  local color="$3"
  local emoji=""

  # Show help
  if [[ "$text" == "help" || "$text" == "--help" || "$text" == "-h" || -z "$text" ]]; then
    echo "Usage: title \"My Title\" [icon] [color]"
    echo ""
    echo "Icons:"
    echo "  robot 🤖    skull 💀    whale 🐳    rocket 🚀"
    echo "  fire 🔥     bug 🐛      gear ⚙️      bolt ⚡"
    echo "  star ⭐     check ✅    warn ⚠️      db 🗄️"
    echo "  web 🌐      lock 🔒     key 🔑      cloud ☁️"
    echo "  heart ❤️    python 🐍   node 📗     ruby 💎"
    echo ""
    echo "Colors:"
    echo "  red     green    blue     purple"
    echo "  cyan    yellow   orange   pink"
    echo "  reset   (resets to default)"
    echo ""
    echo "Examples:"
    echo "  title \"Claude\" robot purple"
    echo "  title \"Docker\" whale cyan"
    echo "  title \"API\" bolt blue"
    echo "  title \"Logs\" \"\" red        # color only, no icon"
    echo "  title \"Reset\" \"\" reset     # reset tab color"
    return
  fi

  # Set emoji based on icon
  case "$icon" in
    robot)   emoji="🤖 " ;;
    skull)   emoji="💀 " ;;
    whale)   emoji="🐳 " ;;
    rocket)  emoji="🚀 " ;;
    fire)    emoji="🔥 " ;;
    bug)     emoji="🐛 " ;;
    gear)    emoji="⚙️ " ;;
    bolt)    emoji="⚡ " ;;
    star)    emoji="⭐ " ;;
    check)   emoji="✅ " ;;
    warn)    emoji="⚠️ " ;;
    db)      emoji="🗄️ " ;;
    web)     emoji="🌐 " ;;
    lock)    emoji="🔒 " ;;
    key)     emoji="🔑 " ;;
    cloud)   emoji="☁️ " ;;
    heart)   emoji="❤️ " ;;
    python)  emoji="🐍 " ;;
    node)    emoji="📗 " ;;
    ruby)    emoji="💎 " ;;
    *)       emoji="" ;;
  esac

  # Set tab color (RGB values)
  case "$color" in
    red)     echo -ne "\033]6;1;bg;red;brightness;247\a\033]6;1;bg;green;brightness;118\a\033]6;1;bg;blue;brightness;142\a" ;;
    green)   echo -ne "\033]6;1;bg;red;brightness;158\a\033]6;1;bg;green;brightness;206\a\033]6;1;bg;blue;brightness;106\a" ;;
    blue)    echo -ne "\033]6;1;bg;red;brightness;122\a\033]6;1;bg;green;brightness;162\a\033]6;1;bg;blue;brightness;247\a" ;;
    purple)  echo -ne "\033]6;1;bg;red;brightness;187\a\033]6;1;bg;green;brightness;154\a\033]6;1;bg;blue;brightness;247\a" ;;
    cyan)    echo -ne "\033]6;1;bg;red;brightness;125\a\033]6;1;bg;green;brightness;207\a\033]6;1;bg;blue;brightness;255\a" ;;
    yellow)  echo -ne "\033]6;1;bg;red;brightness;224\a\033]6;1;bg;green;brightness;175\a\033]6;1;bg;blue;brightness;104\a" ;;
    orange)  echo -ne "\033]6;1;bg;red;brightness;255\a\033]6;1;bg;green;brightness;158\a\033]6;1;bg;blue;brightness;100\a" ;;
    pink)    echo -ne "\033]6;1;bg;red;brightness;255\a\033]6;1;bg;green;brightness;121\a\033]6;1;bg;blue;brightness;198\a" ;;
    reset)   echo -ne "\033]6;1;bg;*;default\a" ;;
  esac

  # Set title
  echo -ne "\033]0;${emoji}${text}\007"
}
