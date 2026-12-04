# Hana Nocturne — Design System

## Intent

A nocturnal botanical dark theme built for calm, long-session daily work. Deep plum-black lacquer surfaces hold steady contrast, warm pearl foregrounds soften harsh glare, and controlled beni-rose and antique-gold accents keep focus and semantic hierarchy unmistakable without flooding the workspace with color.

## Palette roles

| Role | Color | Use |
|---|---:|---|
| Ink Lacquer | `#0d0b10` | terminal and application background |
| Mulberry Panel | `#181219` | shell cards, header bars, popovers |
| Pressed Lacquer | `#36202f` | selection and raised surfaces |
| Warm Pearl | `#e9e1e6` | normal foreground |
| Rice Paper | `#fff9fb` | high-emphasis text and cursor |
| Beni Rose | `#d75c7c` | focus, active control, primary signal |
| Carmine | `#cf625f` | destructive actions, errors, ANSI red and error-related syntax |
| Light Carmine | `#ec8580` | bright red, error outlines and high-temperature endpoints |
| Petal | `#f1a8bf` | active-edge highlight and fine emphasis |
| Tea Leaf | `#8ea58b` | success and live state |
| Antique Gold | `#d6ab68` | warning and countdown state |
| Dusk Blue | `#8596bf` | cool syntax and information role |
| Wisteria | `#b57faf` | secondary syntax role |
| Night Jade | `#78a9a4` | cool support and ANSI cyan role |

## State language

- **Normal:** warm pearl text, restrained fill, muted wisteria border.
- **Hover:** soft rose wash and single petal edge.
- **Keyboard focus:** two-pixel rose-to-petal gradient; beni rose remains the active-navigation signal.
- **Selected:** opaque lacquer ribbon with rice-paper text and a fine antique-gold keyline. The same lacquer-and-gold contract carries through shell rows, GTK lists, terminal and editor selections, active tabs, and btop selections.
- **Committed and locked:** antique gold is reserved for durable selection, locked groups, countdowns, and warnings rather than transient focus perimeters.
- **Pressed:** deeper rose fill without changing text semantics.
- **Error and destructive:** warm carmine separates destructive actions from rose suggested actions; light carmine marks error outlines. ANSI red and bright-red carry this same pair into terminal and editor mappings.
- **Success and warning:** tea leaf and antique gold remain cleanly separated from the beni-rose identity accent.

## Network telemetry

Download graphs travel from dusk blue (`#8596bf`), through night jade (`#78a9a4`), to moonlit celadon (`#9dcac4`). Upload graphs travel from smoked cedar (`#a56c6a`), through wisteria (`#b57faf`), to pale wisteria (`#d6a3d0`). Explicit middle stops keep each directional gradient clearly legible while preserving semantic separation from fault or warning states. The authored `btop.theme` carries these stops directly into btop without falling back to generic generated mappings.

## Material and depth

Shell cards and terminals sit over the wallpaper as dark lacquered glass. A two-pass blur softens detail without turning surfaces milky. Eighteen-pixel plum-black shadows separate overlapping windows, ten-pixel corners soften edges without pill geometry, and `10/16` gaps frame tiled layouts cleanly.

## Motion

Windows enter with an `82%` pop-in on a fast custom curve (`hanaPetal`) so appearance feels physical and immediate. Exit motion is shorter, and workspace switches glide with a direct slide.

## Wallpapers and ambient motion

Nine original 4K nocturnal botanical plates pair dark obsidian-plum negative space with macro blossoms, rain-wet lacquer architecture, kintsugi stoneware, draped raw silk, and moonlit wisteria. The hero plate (`01-night-plum-branch.jpg`) opens with a custom dark-lacquer boot intro (`backgrounds/intros/01-night-plum-branch.mp4`), and four plates (`01`, `02`, `03`, `06`) include seamless 1080p ambient loops in `backgrounds/loops/`.

## Boundaries

Hana Nocturne does not modify shell layout, plugin selection, keybindings, or application behavior. It remains a standard Omarchy 4.5+ theme directory relying on Omarchy's native template and integration lifecycle.
