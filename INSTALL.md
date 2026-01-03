# Installation Guide - Compaq Plasma Theme

Complete installation instructions for the Compaq Portable III Plasma Display theme on Omarchy Linux.

## Quick Start (Recommended)

### For Omarchy Linux Users

```bash
# Navigate to theme directory
cd /home/c0mmrade/Documents/claude/CompaqIII_theme

# Copy theme to system themes location
mkdir -p ~/.local/share/omarchy/themes/
cp -r Base/compaq-plasma ~/.local/share/omarchy/themes/

# Apply theme using Omarchy theme manager (if available)
omarchy-theme set compaq-plasma
```

## Component-by-Component Installation

### 1. Ghostty Terminal (Primary Terminal)

**Option A: Direct Config**
```bash
# Backup existing config
cp ~/.config/ghostty/config ~/.config/ghostty/config.backup

# Append theme config
cat Base/compaq-plasma/ghostty.conf >> ~/.config/ghostty/config

# Copy CRT shader (update path in ghostty.conf if needed)
mkdir -p ~/.config/ghostty/shaders
cp ghostty/shaders/crt.glsl ~/.config/ghostty/shaders/
```

**Option B: Include Method**
```bash
# Copy theme as separate file
cp Base/compaq-plasma/ghostty.conf ~/.config/ghostty/compaq-plasma.conf

# Add to main config:
echo "include = compaq-plasma.conf" >> ~/.config/ghostty/config
```

**Important**: Update the shader path in `ghostty.conf`:
```bash
# Change from:
custom-shader = /home/c0mmrade/Documents/claude/CompaqIII_theme/ghostty/shaders/crt.glsl

# To your actual shader location:
custom-shader = ~/.config/ghostty/shaders/crt.glsl
```

### 2. Kitty Terminal

```bash
# Create themes directory
mkdir -p ~/.config/kitty/themes/

# Copy theme
cp Base/compaq-plasma/kitty.conf ~/.config/kitty/themes/compaq-plasma.conf

# Apply theme in kitty.conf
echo "include ./themes/compaq-plasma.conf" >> ~/.config/kitty/kitty.conf

# Reload Kitty
killall -SIGUSR1 kitty
```

### 3. Alacritty Terminal

```bash
# Backup existing config
cp ~/.config/alacritty/alacritty.toml ~/.config/alacritty/alacritty.toml.backup

# Append theme (method 1)
cat Base/compaq-plasma/alacritty.toml >> ~/.config/alacritty/alacritty.toml

# OR create separate theme file (method 2)
cp Base/compaq-plasma/alacritty.toml ~/.config/alacritty/compaq-plasma.toml
# Then add to main config: import = ["~/.config/alacritty/compaq-plasma.toml"]
```

### 4. Hyprland Window Manager

```bash
# Create themes directory
mkdir -p ~/.config/hypr/themes/

# Copy theme
cp Base/compaq-plasma/hyprland.conf ~/.config/hypr/themes/compaq-plasma.conf

# Add to hyprland.conf
echo "source = ~/.config/hypr/themes/compaq-plasma.conf" >> ~/.config/hypr/hyprland.conf

# Reload Hyprland
hyprctl reload
```

### 5. Hyprlock (Lock Screen)

```bash
# Copy config
cp Base/compaq-plasma/hyprlock.conf ~/.config/hypr/hyprlock-compaq.conf

# Use theme-specific lock command:
alias lock-plasma='hyprlock -c ~/.config/hypr/hyprlock-compaq.conf'

# OR replace default:
cp Base/compaq-plasma/hyprlock.conf ~/.config/hypr/hyprlock.conf
```

### 6. Waybar (Status Bar)

```bash
# Create themes directory
mkdir -p ~/.config/waybar/themes/

# Copy theme
cp Base/compaq-plasma/waybar.css ~/.config/waybar/themes/compaq-plasma.css

# Import in main style.css
echo "@import 'themes/compaq-plasma.css';" | cat - ~/.config/waybar/style.css > temp && mv temp ~/.config/waybar/style.css

# Reload Waybar
killall waybar && waybar &
```

### 7. Mako (Notifications)

```bash
# Copy config
cp Base/compaq-plasma/mako.ini ~/.config/mako/compaq-plasma.ini

# Use as default
ln -sf ~/.config/mako/compaq-plasma.ini ~/.config/mako/config

# Reload Mako
makoctl reload
```

### 8. Neovim

```bash
# Copy theme plugin
mkdir -p ~/.config/nvim/lua/plugins/
cp Base/compaq-plasma/neovim.lua ~/.config/nvim/lua/plugins/compaq-plasma.lua

# LazyVim will auto-load on next launch
# Or manually activate:
nvim -c "colorscheme compaq-plasma"
```

### 9. VS Code

**Method 1: Manual Installation**
```bash
# Create theme extension directory
mkdir -p ~/.vscode/extensions/compaq-plasma-1.0.0/themes/

# Copy theme file
cp Base/compaq-plasma/vscode.json ~/.vscode/extensions/compaq-plasma-1.0.0/themes/compaq-plasma.json

# Create package.json
cat > ~/.vscode/extensions/compaq-plasma-1.0.0/package.json << 'EOF'
{
  "name": "compaq-plasma",
  "displayName": "Compaq Plasma",
  "description": "Compaq Portable III Plasma Display Theme",
  "version": "1.0.0",
  "engines": {
    "vscode": "^1.60.0"
  },
  "categories": ["Themes"],
  "contributes": {
    "themes": [{
      "label": "Compaq Plasma",
      "uiTheme": "vs-dark",
      "path": "./themes/compaq-plasma.json"
    }]
  }
}
EOF

# Reload VS Code and select theme
# Ctrl+K Ctrl+T → Select "Compaq Plasma"
```

### 10. btop (System Monitor)

```bash
# Copy theme to btop themes directory
mkdir -p ~/.config/btop/themes/
cp Base/compaq-plasma/btop.theme ~/.config/btop/themes/compaq-plasma.theme

# Set in btop
# Launch btop → Options → Color theme → compaq-plasma
```

### 11. Walker (App Launcher)

```bash
# Copy CSS theme
cp Base/compaq-plasma/walker.css ~/.config/walker/compaq-plasma.css

# Apply in Walker config
# Reference the CSS file in Walker's config
```

### 12. SwayOSD

```bash
# Copy CSS theme
mkdir -p ~/.config/swayosd/
cp Base/compaq-plasma/swayosd.css ~/.config/swayosd/style.css
```

### 13. Chromium/Chrome Browser

```bash
# Copy theme manifest
mkdir -p ~/.config/chromium/Default/Extensions/compaq-plasma/
cp Base/compaq-plasma/chromium.theme ~/.config/chromium/Default/Extensions/compaq-plasma/manifest.json

# Or install manually:
# 1. Open chrome://extensions/
# 2. Enable Developer Mode
# 3. Load unpacked extension
# 4. Select the chromium theme directory
```

## Post-Installation

### Verify Installation

```bash
# Check Ghostty
ghostty --version && grep "Compaq" ~/.config/ghostty/config

# Check Hyprland
grep "compaq" ~/.config/hypr/hyprland.conf

# Check active terminals
echo -e "\033[31mRed \033[32mGreen \033[33mYellow \033[34mBlue \033[35mMagenta \033[36mCyan\033[0m"
```

### Recommended System Settings

```bash
# For best visual effect with the theme:

# 1. Disable transparency in terminals
# 2. Use monospace fonts (IBM Plex Mono, Cascadia Code, JetBrains Mono)
# 3. Font size: 9-11pt
# 4. Terminal padding: 12-16px
# 5. Disable window shadows for CRT effect
```

### Optional Shader Configurations

Try different shaders for variety:

```bash
# In ghostty.conf, replace crt.glsl with:

# Retro terminal effect
custom-shader = ~/.config/ghostty/shaders/retro-terminal.glsl

# TFT display effect
custom-shader = ~/.config/ghostty/shaders/tft.glsl

# Bloom glow effect
custom-shader = ~/.config/ghostty/shaders/bloom.glsl

# CRT with bloom (use multiple shaders)
custom-shader = ~/.config/ghostty/shaders/crt.glsl
custom-shader = ~/.config/ghostty/shaders/bloom.glsl
```

## Troubleshooting

### Ghostty shader not loading
```bash
# Verify shader path exists
ls -la ~/.config/ghostty/shaders/crt.glsl

# Check Ghostty output for errors
ghostty --verbose

# Test without shader
# Comment out custom-shader line temporarily
```

### Colors look wrong in terminal
```bash
# Verify color support
echo $COLORTERM  # Should show: truecolor or 24bit

# Test 24-bit color
printf "\x1b[38;2;255;107;71m Compaq Orange \x1b[0m\n"
```

### Theme not applying
```bash
# Clear config cache
rm -rf ~/.cache/omarchy/
rm -rf ~/.cache/hyprland/

# Restart window manager
hyprctl reload
# Or logout and back in
```

## Uninstallation

```bash
# Remove theme files
rm -rf ~/.local/share/omarchy/themes/compaq-plasma

# Restore config backups
cp ~/.config/ghostty/config.backup ~/.config/ghostty/config
cp ~/.config/alacritty/alacritty.toml.backup ~/.config/alacritty/alacritty.toml

# Remove theme includes from configs
sed -i '/compaq-plasma/d' ~/.config/hypr/hyprland.conf
sed -i '/compaq-plasma/d' ~/.config/kitty/kitty.conf
```

## Support

For issues or questions:
- Check README.md for general information
- See COLORS.md for color reference
- Review component-specific documentation
- File issues on the theme repository

## Next Steps

After installation:
1. Restart your terminal emulator
2. Open Neovim to see syntax highlighting
3. Launch btop to see system monitor theme
4. Test notification appearance with `notify-send "Test" "Compaq Plasma Theme"`
5. Enjoy your retro plasma display aesthetic!
