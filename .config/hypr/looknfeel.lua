local active = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 }
local inactive = "rgba(595959aa)"

hl.config({
  general = {
    col = { active_border = active, inactive_border = inactive },
    resize_on_border = true,
    extend_border_grab_area = 8,
    hover_icon_on_border = true,
    allow_tearing = false,
    layout = "dwindle",
    gaps_in = 4,
    gaps_out = {
      top = 2,
      left = 6,
      right = 6,
      bottom = 6,
    },
    border_size = 0,
  },
  decoration = {
    shadow = { enabled = false },
    rounding = 4,
    active_opacity = 0.9,
    inactive_opacity = 0.9,
    blur = {
      enabled = true,
      size = 10,
      passes = 2,
      ignore_opacity = true,
      xray = false,
    },
  },
  group = {
    col = { border_active = active, border_inactive = inactive },
  },
  dwindle = { preserve_split = true, force_split = 2 },
  scrolling = { column_width = 0.49 },
  cursor = { hide_on_key_press = true, warp_on_change_workspace = 1 },
  binds = { hide_special_on_workspace_change = true },
  misc = {
    disable_hyprland_logo = true,
    disable_splash_rendering = true,
    background_color = "rgb(000000)",
    focus_on_activate = true,
    on_focus_under_fullscreen = 1,
    key_press_enables_dpms = true,
    mouse_move_enables_dpms = true,
  },
  animations = { enabled = true },
})

hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })

hl.animation({ leaf = "windows", enabled = true, speed = 3.03, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 3.28, bezier = "easeOutQuint", style = "popin 87%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.19, bezier = "linear", style = "popin 87%" })
hl.animation({ leaf = "border", enabled = true, speed = 4.31, bezier = "easeOutQuint" })
hl.animation({ leaf = "workspaces", enabled = false })
