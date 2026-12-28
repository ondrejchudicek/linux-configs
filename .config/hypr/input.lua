hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })

hl.config({
  input = {
    kb_layout = "us,cz",
    kb_variant = "",  -- e.g. ",qwerty"
    kb_options = "shift:both_capslock_cancel,grp:alts_toggle,caps:swapescape",
    follow_mouse = 1,
    sensitivity = 0.3,
    repeat_rate = 40,
    repeat_delay = 250,
    accel_profile = "flat",
    numlock_by_default = true,
    touchpad = {
      natural_scroll = false,
      clickfinger_behavior = true,
      scroll_factor = 0.4,
    },
  },
})
