-- Ignore apps asking to maximize themselves
hl.window_rule({ match = { class = ".*" }, suppress_event = "maximize" })

-- some framedrawing stuff
hl.window_rule({ match = { class = "^steam_app_.*" }, immediate = true })

-- Fix XWayland drag issues
hl.window_rule({
  match = { class = "^$", title = "^$", xwayland = true, float = true, fullscreen = false, pin = false },
  no_focus = true,
})

-- Omarchy's slight transparency on terminals and the file manager
--hl.window_rule({
--  match = { class = "(Alacritty|kitty|com.mitchellh.ghostty|foot|org\\.gnome\\.Nautilus)" },
--  opacity = "0.985 0.96",
--})
--
hl.layer_rule({ match = { namespace = "rofi" }, no_anim = true })

hl.workspace_rule({ workspace = "1", layout = "scrolling" })
hl.workspace_rule({ workspace = "2", layout = "scrolling" })
