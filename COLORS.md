# Compaq Plasma Color Palette Reference

## Primary Colors

### Screen Black (Background)
- **Hex**: `#1A0A08`
- **RGB**: `rgb(26, 10, 8)`
- **RGBA**: `rgba(26, 10, 8, 1)`
- **HSL**: `hsl(7°, 53%, 7%)`
- **Usage**: Primary background color, simulating the dark "off" state of plasma screen

### Shadow Text (Darkest Foreground)
- **Hex**: `#992611`
- **RGB**: `rgb(153, 38, 17)`
- **RGBA**: `rgba(153, 38, 17, 1)`
- **HSL**: `hsl(9°, 80%, 33%)`
- **Usage**: Dimmed text, inactive elements, subtle borders

### Deep Plasma (Dark Accent)
- **Hex**: `#CC3319`
- **RGB**: `rgb(204, 51, 25)`
- **RGBA**: `rgba(204, 51, 25, 1)`
- **HSL**: `hsl(9°, 78%, 45%)`
- **Usage**: Secondary elements, graph fills, selection backgrounds

### Plasma Red (Bright Accent)
- **Hex**: `#FF4422`
- **RGB**: `rgb(255, 68, 34)`
- **RGBA**: `rgba(255, 68, 34, 1)`
- **HSL**: `hsl(9°, 100%, 57%)`
- **Usage**: Bright accents, warnings, active states, syntax highlighting

### Bright Display (Primary Foreground)
- **Hex**: `#FF6B47`
- **RGB**: `rgb(255, 107, 71)`
- **RGBA**: `rgba(255, 107, 71, 1)`
- **HSL**: `hsl(12°, 100%, 64%)`
- **Usage**: Primary text color, main foreground elements

### Amber Glow (Brightest Highlight)
- **Hex**: `#FF8566`
- **RGB**: `rgb(255, 133, 102)`
- **RGBA**: `rgba(255, 133, 102, 1)`
- **HSL**: `hsl(12°, 100%, 70%)`
- **Usage**: Highlights, cursor, bright selected text, active elements

## Extended Palette (For UI Variations)

### Very Bright Amber (Optional)
- **Hex**: `#FFAA88`
- **RGB**: `rgb(255, 170, 136)`
- **RGBA**: `rgba(255, 170, 136, 1)`
- **Usage**: Extra bright highlights (used sparingly in some configs)

## Terminal ANSI Color Mapping

| ANSI | Color Name | Normal | Bright |
|------|------------|--------|--------|
| 0 | Black | `#1A0A08` | `#992611` |
| 1 | Red | `#FF4422` | `#FF6B47` |
| 2 | Green | `#CC3319` | `#FF4422` |
| 3 | Yellow | `#FF8566` | `#FF8566` |
| 4 | Blue | `#992611` | `#CC3319` |
| 5 | Magenta | `#FF6B47` | `#FF8566` |
| 6 | Cyan | `#CC3319` | `#FF6B47` |
| 7 | White | `#FF8566` | `#FF8566` |

## Color Usage Guidelines

### Contrast Ratios
- **Background → Primary Text**: High contrast (~12:1)
- **Background → Secondary Text**: Medium contrast (~6:1)
- **Background → Subtle Elements**: Low contrast (~3:1)

### Accessibility Notes
This theme prioritizes aesthetic authenticity over WCAG compliance. The monochromatic red-orange palette may not be suitable for:
- Users with red-green color blindness (deuteranopia/protanopia)
- Prolonged reading sessions
- Color-dependent information displays

For accessibility, consider using semantic variations:
- Errors: Use `#FF4422` (brightest red)
- Warnings: Use `#FF8566` (amber)
- Success: Use `#CC3319` (deeper orange)
- Info: Use `#FF6B47` (standard orange)

### Design Philosophy

The color palette recreates the warm, nostalgic glow of 1980s plasma display technology:

1. **Limited Color Range**: All colors share red-orange hue (9-12° on color wheel)
2. **Warm Temperature**: Colors evoke warmth (2000-2500K color temperature)
3. **High Saturation**: Plasma displays had vibrant, saturated colors
4. **Deep Blacks**: Near-black background with slight red tint

### Cross-Format References

#### CSS/HTML
```css
:root {
  --compaq-bg: #1A0A08;
  --compaq-fg: #FF6B47;
  --compaq-accent: #FF8566;
  --compaq-dim: #992611;
  --compaq-mid: #CC3319;
  --compaq-bright: #FF4422;
}
```

#### SCSS/Sass
```scss
$compaq-bg: #1A0A08;
$compaq-fg: #FF6B47;
$compaq-accent: #FF8566;
$compaq-dim: #992611;
$compaq-mid: #CC3319;
$compaq-bright: #FF4422;
```

#### JSON
```json
{
  "background": "#1A0A08",
  "foreground": "#FF6B47",
  "accent": "#FF8566",
  "dim": "#992611",
  "mid": "#CC3319",
  "bright": "#FF4422"
}
```

#### Python (RGB tuples)
```python
COMPAQ_COLORS = {
    'bg': (26, 10, 8),
    'fg': (255, 107, 71),
    'accent': (255, 133, 102),
    'dim': (153, 38, 17),
    'mid': (204, 51, 25),
    'bright': (255, 68, 34),
}
```

#### GTK3/GTK4
```css
@define-color compaq_bg #1A0A08;
@define-color compaq_fg #FF6B47;
@define-color compaq_accent #FF8566;
```

## Color Psychology

The amber-orange palette evokes:
- **Nostalgia**: Retro computing aesthetic
- **Warmth**: Inviting, comfortable workspace
- **Focus**: Reduced blue light for evening use
- **Energy**: Vibrant, active feeling

## Technical Notes

- All colors use sRGB color space
- Alpha channel typically 1.0 (fully opaque) for authenticity
- Plasma displays weren't transparent!
- Colors designed to work well with CRT shader effects
