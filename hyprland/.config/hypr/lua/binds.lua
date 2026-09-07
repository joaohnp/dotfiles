-- https://wiki.hypr.land/Configuring/Basics/Binds/
-- https://wiki.hypr.land/Configuring/Basics/Dispatchers/
local d = hl.dsp
local rules = require("lua.rules")
local function bind(keys, description, dispatcher, flags)
    flags = flags or {}
    flags.description = description
    hl.bind(keys, dispatcher, flags)
end
local function exec(keys, description, command, flags)
    bind(keys, description, d.exec_cmd(command), flags)
end

exec("SUPER + Return", "Opens your preferred terminal emulator (ghostty)", "ghostty")
exec("SUPER + E", "File manager", "uwsm-app -- nautilus --new-window")
bind("SUPER + Q", "Closes (not kill) current window", d.window.close())
-- Preserve the explicitly configured session-termination shortcut; never test automatically.
exec("SUPER + SHIFT + M", "Exits Hyprland by terminating the user sessions", 'loginctl terminate-user ""')
bind("SUPER + V", "Switches current window between floating and tiling mode", d.window.float({ action = "toggle" }))
exec("SUPER + space", "Runs your application launcher", "wofi")
bind("SUPER + F", "Toggles current window fullscreen mode", d.window.fullscreen({ action = "toggle" }))
bind("SUPER + Y", "Pin current window (shows on all workspaces)", d.window.pin())
bind("SUPER + J", "Toggles current window split mode", d.layout("togglesplit"))
exec("SUPER + O", "Obsidian", "uwsm-app -- obsidian --new-window")
exec("SUPER + B", "Browser", "uwsm-app -- zen-browser")
exec("SUPER + T", "Telegram", "uwsm-app -- Telegram --new-window")

-- Keep the custom freeze/clipboard pipeline. Commas are not part of grimblast arguments.
exec("Print", "Creates a screenshot of an area", "hyprshot --freeze -m region --raw | wl-copy")
exec("CTRL + Print", "Creates a screenshot of the active window", "grimblast copy active")
exec("ALT + Print", "Creates a screenshot of the active display", "grimblast copy output")
bind("SUPER + K", "Toggles current window group mode (ungroup all related)", d.group.toggle())
-- SUPER+Tab intentionally retains both original actions, in their original order.
bind("SUPER + Tab", "Switches to the next window in the group", d.group.next())
bind("SUPER + SHIFT + G", "Set CachyOS default gaps", function() rules.set_gaps(true) end)
bind("SUPER + G", "Remove gaps between windows", function() rules.set_gaps(false) end)

-- Long Lua strings preserve shell/awk backslashes and $ expansion verbatim.
exec("XF86AudioRaiseVolume", "Raise volume (maximum 100%)", [=[pactl set-sink-volume @DEFAULT_SINK@ +5% && pactl get-sink-volume @DEFAULT_SINK@ | grep -oP '\d+(?=%)' | awk '{if($1>100) system("pactl set-sink-volume @DEFAULT_SINK@ 100%")}' && pactl get-sink-volume @DEFAULT_SINK@ | grep -oP '\d+(?=%)' | awk '{print $1}' | head -1 > /tmp/$HYPRLAND_INSTANCE_SIGNATURE.wob]=], { locked = true, repeating = true })
exec("XF86AudioLowerVolume", "Lower volume", [=[pactl set-sink-volume @DEFAULT_SINK@ -5% && pactl get-sink-volume @DEFAULT_SINK@ | grep -oP '\d+(?=%)' | awk '{print $1}' | head -1 > /tmp/$HYPRLAND_INSTANCE_SIGNATURE.wob]=], { locked = true, repeating = true })
exec("XF86AudioMute", "Toggle mute", [=[amixer sset Master toggle | sed -En '/\[on\]/ s/.*\[([0-9]+)%\].*/\1/ p; /\[off\]/ s/.*/0/p' | head -1 > /tmp/$HYPRLAND_INSTANCE_SIGNATURE.wob]=], { locked = true, repeating = true })
exec("XF86AudioPlay", "Toggles play/pause", "playerctl play-pause")
exec("XF86AudioNext", "Next track", "playerctl next")
exec("XF86AudioPrev", "Previous track", "playerctl previous")
exec("XF86MonBrightnessUp", "Increase brightness 5%", "brightnessctl s +5%", { locked = true, repeating = true })
exec("XF86MonBrightnessDown", "Decrease brightness 5%", "brightnessctl s 5%-", { locked = true, repeating = true })
exec("SUPER + L", "Lock the screen", "swaylock-fancy -e -K -p 10 -f Hack-Regular")
exec("SUPER + SHIFT + O", "Reload/restarts Waybar", "killall -SIGUSR2 waybar")

-- Replace the redundant non-mouse movewindow bind with the proper drag binding.
bind("SUPER + mouse:272", "Drag window", d.window.drag(), { mouse = true })
bind("SUPER + mouse:273", "Resize window", d.window.resize(), { mouse = true })
for _, direction in ipairs({ "left", "right", "up", "down" }) do
    bind("SUPER + SHIFT + " .. direction, "Move active window " .. direction, d.window.move({ direction = direction }))
    bind("SUPER + " .. direction, "Move focus " .. direction, d.focus({ direction = direction }))
end
local sizes = {
    { "right", 15, 0 }, { "left", -15, 0 }, { "up", 0, -15 }, { "down", 0, 15 },
    { "l", 15, 0 }, { "h", -15, 0 }, { "k", 0, -15 }, { "j", 0, 15 },
}
bind("SUPER + R", "Activates window resizing mode", d.submap("resize"))
hl.define_submap("resize", function()
    for _, s in ipairs(sizes) do
        bind(s[1], "Resize window (resizing mode)", d.window.resize({ x = s[2], y = s[3], relative = true }))
    end
    bind("Escape", "Ends window resizing mode", d.submap("reset"))
end)
for _, s in ipairs(sizes) do
    bind("SUPER + CTRL + SHIFT + " .. s[1], "Resize window", d.window.resize({ x = s[2], y = s[3], relative = true }))
end

for i = 1, 10 do
    local key = tostring(i % 10)
    bind("SUPER + CTRL + " .. key, "Move window and switch to workspace " .. i, d.window.move({ workspace = i, follow = true }))
    bind("SUPER + SHIFT + " .. key, "Move window silently to workspace " .. i, d.window.move({ workspace = i, follow = false }))
    bind("SUPER + " .. key, "Switch to workspace " .. i, d.focus({ workspace = i }))
end
bind("SUPER + CTRL + left", "Move window and switch to previous workspace", d.window.move({ workspace = "-1", follow = true }))
bind("SUPER + CTRL + right", "Move window and switch to next workspace", d.window.move({ workspace = "+1", follow = true }))
bind("SUPER + Tab", "Scroll through workspaces incrementally", d.focus({ workspace = "e+1" }))
bind("SUPER + comma", "Scroll through workspaces decrementally", d.focus({ workspace = "e-1" }))
bind("SUPER + mouse_down", "Scroll through workspaces incrementally", d.focus({ workspace = "e+1" }))
bind("SUPER + mouse_up", "Scroll through workspaces decrementally", d.focus({ workspace = "e-1" }))
bind("SUPER + slash", "Switch to the previous workspace", d.focus({ workspace = "previous" }))
bind("SUPER + minus", "Move active window to Special workspace", d.window.move({ workspace = "special", follow = true }))
-- Empty name toggles the unnamed special workspace used by SUPER+minus.
bind("SUPER + equal", "Toggles the Special workspace", d.workspace.toggle_special(""))
bind("SUPER + F1", "Call special workspace scratchpad", d.workspace.toggle_special("scratchpad"))
bind("SUPER + ALT + SHIFT + F1", "Move active window to special workspace scratchpad", d.window.move({ workspace = "special:scratchpad", follow = false }))
exec("SUPER + SHIFT + C", "Calculator", "rofi -show calc")
