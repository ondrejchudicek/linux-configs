-- Your apps
local terminal = "foot"
local browser = "firefox"
local files = terminal .. " -e yazi"
local editor = terminal .. " -e nvim"
local launcher = "rofi -terminal foot -show drun"

local function bind(keys, what, opts)
  if type(what) == "string" then what = hl.dsp.exec_cmd(what) end
  hl.bind(keys, what, opts)
end

-- Apps
bind("SUPER + RETURN", terminal)
bind("SUPER + SHIFT + RETURN", browser)
bind("SUPER + SHIFT + B", browser)
bind("SUPER + E", files)
bind("SUPER + SHIFT + F", editor)
bind("SUPER + SPACE", launcher)

-- Windows
bind("SUPER + W", hl.dsp.window.close())
bind("SUPER + Q", hl.dsp.window.close())
bind("CTRL + ALT + DELETE", function()
  for _, w in ipairs(hl.get_windows()) do
    hl.dispatch(hl.dsp.window.close({ window = "address:" .. w.address }))
  end
end)
bind("SUPER + CTRL + J", hl.dsp.layout("togglesplit"))
bind("SUPER + F", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
bind("SUPER + ALT + F", hl.dsp.window.fullscreen({ mode = "maximized" }))

-- SUPER + L: toggle this workspace between dwindle and scrolling
local scrolling = {}
bind("SUPER + ALT + L", function()
  local id = hl.get_active_workspace().id
  scrolling[id] = not scrolling[id]
  hl.workspace_rule({ workspace = tostring(id), layout = scrolling[id] and "scrolling" or "dwindle" })
end)

-- Focus, swap, monitors, groups (arrows)
for key, dir in pairs({ ["h"] = "l", ["l"] = "r", ["k"] = "u", ["j"] = "d" }) do
  bind("SUPER + " .. key, hl.dsp.focus({ direction = dir }))
  bind("SUPER + SHIFT + " .. key, hl.dsp.window.swap({ direction = dir }))
  bind("SUPER + ALT + " .. key, hl.dsp.window.move({ into_group = dir }))
  bind("SUPER + SHIFT + CTRL + " .. key, hl.dsp.window.move({ monitor = dir }))
  bind("SUPER + SHIFT + ALT + " .. key, hl.dsp.workspace.move({ monitor = dir }))
end

-- Workspaces (keycodes, so they work on the Czech layout too)
for i = 1, 10 do
  local key = "code:" .. (i + 9)
  bind("SUPER + " .. key, hl.dsp.focus({ workspace = i }))
  bind("SUPER + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
  bind("SUPER + SHIFT + ALT + " .. key, hl.dsp.window.move({ workspace = i, follow = false }))
end
bind("SUPER + TAB", hl.dsp.focus({ workspace = "m+1" }))
bind("SUPER + SHIFT + TAB", hl.dsp.focus({ workspace = "m-1" }))
bind("SUPER + CTRL + TAB", hl.dsp.focus({ workspace = "previous_per_monitor" }))
bind("SUPER + mouse_down", hl.dsp.focus({ workspace = "m+1" }))
bind("SUPER + mouse_up", hl.dsp.focus({ workspace = "m-1" }))

-- Scratchpad
bind("SUPER + S", hl.dsp.workspace.toggle_special("scratchpad"))
bind("SUPER + ALT + S", hl.dsp.window.move({ workspace = "special:scratchpad", follow = false }))

-- Cycle windows and monitors
bind("ALT + TAB", hl.dsp.window.cycle_next())
bind("ALT + SHIFT + TAB", hl.dsp.window.cycle_next({ next = false }))
bind("CTRL + ALT + TAB", hl.dsp.focus({ monitor = "+1" }))
bind("CTRL + ALT + SHIFT + TAB", hl.dsp.focus({ monitor = "-1" }))

-- Resize: code:20 is the - key, code:21 is the = key
for mods, step in pairs({ ["SUPER"] = 100, ["SUPER + ALT"] = 25, ["SUPER + CTRL"] = 300 }) do
  local function resize(x, y) return hl.dsp.window.resize({ x = x, y = y, relative = true }) end
  bind(mods .. " + code:20", resize(-step, 0))
  bind(mods .. " + code:21", resize(step, 0))
  bind(mods .. " + SHIFT + code:20", resize(0, -step))
  bind(mods .. " + SHIFT + code:21", resize(0, step))
end

-- Mouse
bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true })
bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Groups
bind("SUPER + G", hl.dsp.group.toggle())
bind("SUPER + ALT + G", hl.dsp.window.move({ out_of_group = true }))
bind("SUPER + ALT + TAB", hl.dsp.group.next())
bind("SUPER + ALT + SHIFT + TAB", hl.dsp.group.prev())
bind("SUPER + CTRL + LEFT", hl.dsp.group.prev())
bind("SUPER + CTRL + RIGHT", hl.dsp.group.next())
for i = 1, 5 do
  bind("SUPER + ALT + code:" .. (i + 9), hl.dsp.group.active({ index = i }))
end

-- Universal copy / paste
local terminals = { foot = true, kitty = true, Alacritty = true, ["com.mitchellh.ghostty"] = true }

local function send(mods, key)
  hl.dispatch(hl.dsp.send_key_state({ mods = mods, key = key, state = "down" }))
  hl.timer(function()
    hl.dispatch(hl.dsp.send_key_state({ mods = mods, key = key, state = "up" }))
  end, { timeout = 50, type = "oneshot" })
end

local function clipboard(key)
  return function()
    local w = hl.get_active_window()
    send((w and terminals[w.class]) and "CTRL SHIFT" or "CTRL", key)
  end
end

bind("SUPER + C", clipboard("C"))
bind("SUPER + V", clipboard("V"))
bind("SUPER + X", function() send("CTRL", "X") end)
bind("SUPER + A", function() send("CTRL", "A") end)
bind("SUPER + CTRL + V", "cliphist list | fuzzel --dmenu | cliphist decode | wl-copy")

-- System
bind("SUPER + CTRL + L", "hyprlock")
bind("SUPER + SHIFT + ESCAPE", hl.dsp.exit()) -- not from Omarchy: log out
--bind("PRINT", [[grim -g "$(slurp)" - | wl-copy]])
bind("PRINT", [[mkdir -p ~/Pictures/Screenshots && g=$(slurp) && f=~/Pictures/Screenshots/$(date +%F_%H-%M-%S).png && grim -g "$g" "$f" && wl-copy -t image/png < "$f"]])
bind("SHIFT + PRINT", [[mkdir -p ~/Pictures/Screenshots && grim ~/Pictures/Screenshots/$(date +%F_%H-%M-%S).png]])
bind("SUPER + PRINT", "pkill hyprpicker || hyprpicker -a")

-- Media keys
local held = { locked = true, repeating = true }
bind("XF86AudioRaiseVolume", "wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+", held)
bind("XF86AudioLowerVolume", "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-", held)
bind("XF86AudioMute", "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle", { locked = true })
bind("XF86AudioMicMute", "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle", { locked = true })
bind("XF86MonBrightnessUp", "brightnessctl set 5%+", held)
bind("XF86MonBrightnessDown", "brightnessctl set 5%-", held)
bind("XF86AudioPlay", "playerctl play-pause", { locked = true })
bind("XF86AudioPause", "playerctl play-pause", { locked = true })
bind("XF86AudioNext", "playerctl next", { locked = true })
bind("XF86AudioPrev", "playerctl previous", { locked = true })


hl.unbind("SUPER + code:20")
hl.unbind("SUPER + code:21")

local function resize_smaller()
    local ws = hl.get_active_workspace()
    if not ws then return end

    if ws.tiled_layout == "scrolling" then
        -- Shrink the active column
        hl.dispatch(hl.dsp.layout("colresize -0.1"))

    elseif ws.tiled_layout == "dwindle" then
        -- Shrink the focused window
        hl.dispatch(hl.dsp.window.resize({x = -100, y = 0, relative =true}))
    end
end

bind("SUPER + code:20", resize_smaller)

local function resize_bigger()
    local ws = hl.get_active_workspace()
    if not ws then return end

    if ws.tiled_layout == "scrolling" then
        hl.dispatch(hl.dsp.layout("colresize +0.1"))

    elseif ws.tiled_layout == "dwindle" then
        hl.dispatch(hl.dsp.window.resize({x = 100, y = 0, relative =true}))
    end
end

bind("SUPER + code:21", resize_bigger)
