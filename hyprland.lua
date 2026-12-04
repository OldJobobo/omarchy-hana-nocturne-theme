-- Hana Nocturne — Ink / Silk / Blossom
-- Omarchy 4 theme-level presentation only.
local activeBorderColor = { colors = { "rgb(D75C7C)", "rgb(F1A8BF)" }, angle = 55 }
local inactiveBorderColor = "rgba(B57FAF58)"
local shadowColor = "rgba(4A102EAA)"
local shellSurfaces = "^(omarchy-bar|omarchy-menu|omarchy-image-selector|omarchy-emojis|omarchy-clipboard|omarchy-keyboard-panel|omarchy-notifications|omarchy-osd|omarchy-polkit|omarchy-reminders|omarchy-network-qr|omarchy-network-speedtest|omarchy-disk-speedtest|omarchy-speed-test)$"

hl.config({
  general = {
    col = { active_border = activeBorderColor, inactive_border = inactiveBorderColor },
    border_size = 3,
    gaps_in = 10,
    gaps_out = 16,
  },
  group = {
    col = {
      border_active = activeBorderColor,
      border_inactive = inactiveBorderColor,
      border_locked_active = "rgb(EBC889)",
      border_locked_inactive = inactiveBorderColor,
    },
  },
  decoration = {
    rounding = 10,
    rounding_power = 2,
    blur = {
      enabled = true,
      size = 8,
      passes = 2,
      noise = 0.02,
      contrast = 0.93,
      brightness = 0.86,
      vibrancy = 0.14,
      vibrancy_darkness = 0.70,
      ignore_opacity = true,
    },
    shadow = {
      enabled = true,
      color = shadowColor,
      range = 18,
      render_power = 4,
    },
  },
})

-- A deliberate petal-unfold window motion: visible, quick, and physical.
hl.curve("hanaPetal", { type = "bezier", points = { { 0.16, 1 }, { 0.30, 1 } } })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.8, bezier = "hanaPetal", style = "popin 82%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 2.4, bezier = "easeInOutCubic", style = "popin 94%" })
hl.animation({ leaf = "border", enabled = true, speed = 5.2, bezier = "hanaPetal" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 4.2, bezier = "hanaPetal", style = "slide" })

hl.layer_rule({
  name = "hana-nocturne-shell-blur",
  match = { namespace = shellSurfaces },
  blur = true,
  blur_popups = true,
  ignore_alpha = 0.18,
})
