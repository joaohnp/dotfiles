-- Pure-Lua regression checks: never execute commands or touch the live compositor.
-- Run from the hyprland Stow package: lua tests/config-test.lua
local root = arg[1] or ".config/hypr"
package.path = root .. "/?.lua;" .. package.path
local binds, options, gestures, animations, windows, layers, workspaces, startup, environment = {}, {}, {}, {}, {}, {}, {}, {}, {}
local submap, exec_count = "", 0
local function namespace(prefix)
    return setmetatable({}, { __index = function(_, key)
        return function(args) return { dispatcher = prefix .. key, args = args } end
    end })
end
local d = namespace("")
d.window, d.workspace, d.group = namespace("window."), namespace("workspace."), namespace("group.")
local function flatten(t, prefix)
    for k, v in pairs(t) do
        local key = prefix and prefix .. "." .. k or k
        if type(v) == "table" then flatten(v, key) else options[key] = v end
    end
end
hl = {
    dsp = d,
    config = flatten,
    env = function(name, value) environment[name] = value end,
    monitor = function(s) assert(s.output == "DP-1" and s.mode == "1920x1080@165") end,
    curve = function(name, s) assert(name == "overshot" and s.points[2][2] == 1.1) end,
    animation = function(s) animations[s.leaf] = s end,
    gesture = function(s) table.insert(gestures, s) end,
    bind = function(keys, dispatcher, flags)
        table.insert(binds, { keys = keys, action = dispatcher, flags = flags, submap = submap })
    end,
    define_submap = function(name, fn) submap = name; fn(); submap = "" end,
    window_rule = function(s) table.insert(windows, s) end,
    layer_rule = function(s) table.insert(layers, s) end,
    workspace_rule = function(s)
        s.enabled = true
        function s:set_enabled(enabled) self.enabled = enabled end
        table.insert(workspaces, s)
        return s
    end,
    on = function(event, fn) assert(event == "hyprland.start"); table.insert(startup, fn) end,
    exec_cmd = function() exec_count = exec_count + 1 end,
}
dofile(root .. "/hyprland.lua")
assert(exec_count == 0 and #startup == 1, "autostart must not execute on reload")
assert(#binds == 99, "missing or duplicate binds")
assert(#gestures == 4 and #windows == 23 and #layers == 3 and #workspaces == 2,
    string.format("rule counts: gestures=%d windows=%d layers=%d workspaces=%d", #gestures, #windows, #layers, #workspaces))
local function find(keys, map, index)
    local matches = {}
    for _, b in ipairs(binds) do
        if b.keys == keys and b.submap == (map or "") then table.insert(matches, b) end
    end
    return assert(matches[index or 1], "missing bind: " .. keys)
end
for keys, command in pairs({
    ["SUPER + Return"] = "ghostty", ["SUPER + E"] = "uwsm-app -- nautilus --new-window",
    ["SUPER + space"] = "wofi", ["SUPER + O"] = "uwsm-app -- obsidian --new-window",
    ["SUPER + B"] = "uwsm-app -- zen-browser", ["SUPER + T"] = "uwsm-app -- Telegram --new-window",
    ["SUPER + SHIFT + C"] = "rofi -show calc",
    ["SUPER + L"] = "swaylock-fancy -e -K -p 10 -f Hack-Regular",
    ["SUPER + SHIFT + O"] = "killall -SIGUSR2 waybar",
}) do
    local action = find(keys).action
    assert(action.dispatcher == "exec_cmd" and action.args == command, "changed app command: " .. keys)
end
assert(find("Print").action.args == "hyprshot --freeze -m region --raw | wl-copy")
assert(find("CTRL + Print").action.args == "grimblast copy active")
assert(find("ALT + Print").action.args == "grimblast copy output")
assert(find("SUPER + J").action.args == "togglesplit")
assert(find("SUPER + Q").action.dispatcher == "window.close")
assert(find("SUPER + Tab", "", 1).action.dispatcher == "group.next")
assert(find("SUPER + Tab", "", 2).action.args.workspace == "e+1")
for i = 1, 10 do
    local key = tostring(i % 10)
    assert(find("SUPER + " .. key).action.args.workspace == i)
    local move = find("SUPER + CTRL + " .. key).action.args
    local silent = find("SUPER + SHIFT + " .. key).action.args
    assert(move.workspace == i and move.follow == true)
    assert(silent.workspace == i and silent.follow == false)
end
local repeats, mouse, resizing = 0, 0, 0
for _, b in ipairs(binds) do
    if b.flags.repeating then assert(b.flags.locked); repeats = repeats + 1 end
    if b.flags.mouse then mouse = mouse + 1 end
    if b.submap == "resize" then resizing = resizing + 1 end
    if type(b.action) == "table" and b.action.dispatcher == "window.resize" and b.action.args then
        assert(b.action.args.relative == true)
    end
end
assert(repeats == 5 and mouse == 2 and resizing == 9)
assert(find("Escape", "resize").action.args == "reset")
assert(find("SUPER + equal").action.args == "")
assert(find("SUPER + F1").action.args == "scratchpad")
assert(find("SUPER + ALT + SHIFT + F1").action.args.follow == false)
assert(options["input.kb_layout"] == "us" and options["input.kb_variant"] == "intl")
assert(environment["GTK_IM_MODULE"] == "simple", "GTK must use its daemonless Compose implementation")
assert(options["render.direct_scanout"] == 1 and options["dwindle.pseudotile"] == nil)
assert(animations.windowsIn.speed == 4 and animations.workspacesOut.style == "slidefade 80%")
find("SUPER + G").action()
assert(options["general.gaps_in"] == 0 and not workspaces[1].enabled and not workspaces[2].enabled)
find("SUPER + SHIFT + G").action()
assert(options["general.gaps_in"] == 3 and options["general.gaps_out"] == 5 and workspaces[1].enabled)
print("OK: 99 binds, apps/screenshots, workspace movement, resize, flags, rules, gestures, gaps, startup isolation")
if arg[2] == "options" then
    for key, value in pairs(options) do print(key .. "\t" .. tostring(value)) end
end
