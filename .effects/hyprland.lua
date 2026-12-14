-- Local Drakkenheim enhancement. Mirror the stock colors.toml borders
-- and give focused windows a soft violet penumbra instead of black.
local active = { colors = { "rgba(9a54f7ff)", "rgba(e846f8ff)" }, angle = 45 }
local inactive = "rgba(49355fbb)"
hl.config({
  general = { col = { active_border = active, inactive_border = inactive } },
  group = { col = { border_active = active, border_inactive = inactive } },
  decoration = {
    shadow = {
      enabled = true,
      range = 22,
      render_power = 3,
      color = "rgba(922def66)",
      color_inactive = "rgba(06031388)",
    },
  },
})
-- Animate only the focus change. No continuous border rotation.
hl.animation({ leaf = "border", enabled = true, speed = 4.31, bezier = "easeOutQuint" })
