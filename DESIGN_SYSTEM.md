# 🎮 AlistoPH - Visual Design System

## Color Palette

### Primary Colors
```
Blue-600    #3B82F6  ← Main brand color (buttons, links)
Blue-700    #1D4ED8  ← Hover state
Blue-50     #EFF6FF  ← Light background
Blue-950    #0C2D78  ← Dark background (dark mode)
```

### Status Colors
```
Green-600   #16A34A  ← Success, Safe (low risk)
Yellow-600  #CA8A04  ← Warning, Caution (medium risk)
Red-600     #DC2626  ← Danger, Alert (high risk)
```

### Neutral Colors
```
Gray-900    #111827  ← Text (light mode)
Gray-600    #4B5563  ← Secondary text
Gray-100    #F3F4F6  ← Light backgrounds
Black       #000000  ← Dark mode background
```

## Typography

### Headings
- **H1**: 48px, Bold (home hero)
- **H2**: 36px, Bold (section titles)
- **H3**: 24px, Semibold (feature titles)
- **H4**: 20px, Semibold (card titles)

### Body
- **Default**: 16px, Regular
- **Small**: 14px, Regular (secondary text)
- **Tiny**: 12px, Regular (labels)

## Spacing System

```
xs    → 4px     (smallest gaps)
sm    → 8px     (small spacing)
md    → 16px    (medium spacing)
lg    → 24px    (large spacing)
xl    → 32px    (extra large)
2xl   → 48px    (heading spacing)
3xl   → 64px    (section spacing)
```

## Component Examples

### Button Styles

```
Primary Button:
bg-blue-600 hover:bg-blue-700
px-8 py-4 rounded-lg
text-white font-semibold

Secondary Button:
border-2 border-blue-600
text-blue-600 hover:bg-blue-50

Ghost Button (links):
text-blue-600 hover:underline
```

### Card Styles

```
Feature Card:
bg-blue-50 dark:bg-blue-950
p-8 rounded-lg
border border-blue-200 dark:border-blue-800
hover:shadow-lg

Alert Card (High Risk):
border-l-4 border-red-600
bg-red-50 dark:bg-red-950
p-6 rounded-lg
```

### Input Styles

```
Text Input:
px-4 py-3
bg-white dark:bg-gray-800
border border-gray-300 dark:border-gray-700
rounded-lg
focus:ring-2 focus:ring-blue-600
```

## Layout Grid

### Desktop (> 1024px)
- Max-width: 1280px (80rem)
- 3-4 column grids
- Sidebar layouts
- 24px gutter

### Tablet (640px - 1024px)
- Max-width: 900px
- 2 column grids
- 16px gutter

### Mobile (< 640px)
- Full width
- 1 column
- 12px gutter

## Responsive Breakpoints

```
Mobile:    320px - 639px   (sm)
Tablet:    640px - 1023px  (md)
Desktop:   1024px+         (lg, xl)

Tailwind Prefixes:
sm:  → 640px
md:  → 768px
lg:  → 1024px
xl:  → 1280px
2xl: → 1536px
```

## Animation & Transitions

### Hover Effects
```
Button:     bg color change + scale
Links:      color change + underline
Cards:      shadow + scale
Inputs:     border color + ring
```

### Durations
```
Instant:  0ms
Quick:    150ms (hovers)
Standard: 200ms (transitions)
Slow:     300ms (modals)
```

## Dark Mode Implementation

### Toggles Used
```
class="dark:bg-gray-900"
class="dark:text-white"
class="dark:border-gray-700"
```

### System-wide
- Detects OS dark mode preference
- Respects user preference
- Smooth transitions

## Accessibility

### Color Contrast
- Text on background: 7:1 ratio (AAA)
- Button text: 4.5:1 minimum
- Focus states: Clear 2px rings

### Focus States
```
input:focus ring-2 ring-blue-600
a:focus outline-2 outline-blue-600
button:focus ring-2 ring-blue-600
```

### Icons & Emojis
- All icons have fallback text
- Emojis used for visual enhancement
- Important info not emoji-only

## Spacing Examples

### Padding
- Small cards: p-4 to p-6
- Large cards: p-8
- Sections: py-12 to py-20

### Margins
- Heading to content: mb-4
- Sections: my-20
- Between items: gap-4 to gap-8

## Border Radius

```
Subtle:    rounded (4px)
Medium:    rounded-lg (8px)
Large:     rounded-lg to rounded-xl (12px)
Pill:      rounded-full (50%)
```

## Shadow Usage

```
Card hover:      shadow-lg
Floating:        shadow-xl
Subtle:          shadow-sm
None:            shadow-none
```

## Component Sizes

### Buttons
- Small:  px-4 py-2
- Medium: px-6 py-3
- Large:  px-8 py-4

### Icons
- Small:  text-xl (24px)
- Medium: text-3xl (32px)
- Large:  text-5xl (48px)
- Hero:   text-6xl (64px)

### Feature Cards
- Width:  Full responsive
- Height: Auto (content-driven)
- Spacing: gap-8

## Responsive Text

```
Mobile First:
text-lg md:text-xl lg:text-2xl

Hero:
text-3xl sm:text-4xl md:text-5xl lg:text-6xl
```

## Form Layout

### Field Spacing
```
w-full              → Full width input
flex gap-3          → Input + button inline
mb-6                → Space between fields
```

### Form States
```
Valid:     border-green-500
Invalid:   border-red-500
Focus:     ring-2 ring-blue-600
Disabled:  opacity-50 cursor-not-allowed
```

## Page Structure Pattern

```
<nav> Fixed Navigation
  
<section hero>
  Hero content
  
<section features>
  Cards in grid
  
<section cta>
  Call to action
  
<footer>
  Links and info
```

## Media Query Patterns

```
Mobile-first:
<element class="base-style md:medium-style lg:large-style">

Examples:
grid-cols-1 md:grid-cols-2 lg:grid-cols-3
text-2xl md:text-4xl
px-4 md:px-8
```

## Z-Index Hierarchy

```
Navbar:     z-50   (fixed, always on top)
Modal:      z-40
Dropdown:   z-30
Content:    z-0
```

## Image Optimization

### Hero Images
- Width: full, Height: auto or fixed aspect
- Loading: lazy (for below fold)
- Alt text: descriptive

### Thumbnails
- Size: 300px max
- Aspect: 16:9 or 4:3
- Loading: lazy

## Link States

```
Visited:   text-purple-600
Hover:     text-blue-700 underline
Active:    text-blue-800 font-semibold
Focus:     ring-2 ring-blue-600
```

## Form Labels

```
font-semibold
text-gray-900 dark:text-white
mb-2
text-sm
```

---

## Quick Reference Card

```
Primary Button:      bg-blue-600 hover:bg-blue-700 text-white
Secondary Button:    border-2 border-blue-600 text-blue-600
Heading:             text-4xl font-bold text-gray-900 dark:text-white
Body Text:           text-gray-600 dark:text-gray-400
Card:                bg-blue-50 dark:bg-blue-950 p-8 rounded-lg
Input:               px-4 py-3 border border-gray-300 rounded-lg
Success:             text-green-600 dark:text-green-400
Warning:             text-yellow-600 dark:text-yellow-400
Error:               text-red-600 dark:text-red-400
```

---

**This design system ensures consistency and maintainability across all pages.**
