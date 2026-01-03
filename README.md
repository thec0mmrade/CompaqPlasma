# Compaq Plasma Theme for Omarchy Linux

A complete system theme that recreates the distinctive amber-orange plasma screen aesthetic of the classic Compaq Portable III (Model 2660) from the mid-1980s.

## Features

- 🖥️ **Authentic Plasma Display Colors** - Warm amber-orange palette based on real Compaq Portable III specifications
- ✨ **Bloom Shader Effect** - Subtle glow effect for authentic plasma warmth
- 🎨 **Complete System Coverage** - Terminals, window manager, GTK apps, editors, and more
- 🔴 **Red Icon Theme** - Yaru-red-dark icons complement the warm color palette
- 📝 **16+ Application Configurations** - Ghostty, Kitty, Alacritty, Neovim, VS Code, btop, and more

## Color Palette

| Color Name | Hex | RGB | Usage |
|------------|-----|-----|-------|
| Screen Black | `#1A0A08` | 26, 10, 8 | Background |
| Shadow Text | `#992611` | 153, 38, 17 | Dim elements |
| Deep Plasma | `#CC3319` | 204, 51, 25 | Secondary |
| Plasma Red | `#FF4422` | 255, 68, 34 | Accents |
| Bright Display | `#FF6B47` | 255, 107, 71 | Primary text |
| Amber Glow | `#FF8566` | 255, 133, 102 | Highlights |

## Installation

### Automatic Installation (Recommended)

\`\`\`bash
omarchy-theme-install https://github.com/YOUR-USERNAME/compaq-plasma-theme
\`\`\`

This will automatically clone and apply the theme.

### Manual Installation

\`\`\`bash
git clone https://github.com/YOUR-USERNAME/compaq-plasma-theme.git
cd compaq-plasma-theme
mkdir -p ~/.config/ghostty/shaders/
cp shaders/bloom.glsl ~/.config/ghostty/shaders/
mkdir -p ~/.config/omarchy/themes/
cp -r . ~/.config/omarchy/themes/compaq-plasma/
rm -rf ~/.config/omarchy/themes/compaq-plasma/shaders
omarchy-theme-set "compaq-plasma"
\`\`\`

Full installation instructions in INSTALL.md

## What's Included

- Terminal emulators: Ghostty, Kitty, Alacritty
- Window manager: Hyprland, Hyprlock, Waybar, Walker
- Notifications: Mako, SwayOSD
- Editors: Neovim, VS Code
- Apps: Chromium, btop
- Custom bloom shader for plasma glow

## Credits

- Based on Compaq Portable III plasma display specifications
- Bloom shader by qwerasd205
- For Omarchy Linux

## License

MIT
