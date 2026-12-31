hl.monitor({ output = "", mode = "1920x1080@60", position = "auto", scale = 1 })

local laptop, external = "eDP-1", "DP-1"

local function update(removed)
  local connected = false
  for _, m in ipairs(hl.get_monitors()) do
    if m.name == external and not (removed and removed.name == external) then
      connected = true
    end
  end
  hl.monitor({ output = laptop, mode = "preferred", position = "auto", scale = "1", disabled = connected })
end

hl.on("monitor.added", function() update() end)
hl.on("monitor.removed", function(m) update(m) end)
hl.on("config.reloaded", function() update() end)

