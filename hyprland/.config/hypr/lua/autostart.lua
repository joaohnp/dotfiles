-- https://wiki.hypr.land/configuring/core/autostart/
-- Startup-only: reloading the config must not relaunch daemons.
hl.on("hyprland.start", function()
    -- Retain systemd/D-Bus activation environment integration (including former envd).
    hl.exec_cmd("systemctl --user import-environment")
    hl.exec_cmd("command -v dbus-update-activation-environment >/dev/null 2>&1 && dbus-update-activation-environment --systemd HYPRCURSOR_SIZE XCURSOR_SIZE QT_CURSOR_SIZE")
    hl.exec_cmd("waybar")
    hl.exec_cmd("fcitx5 -d") -- One instance, rather than the duplicate legacy startup.
    hl.exec_cmd("mako")
    hl.exec_cmd("nm-applet --indicator")
    hl.exec_cmd([=[bash -c 'fifo="/tmp/$HYPRLAND_INSTANCE_SIGNATURE.wob"; { test -p "$fifo" || mkfifo "$fifo"; } && tail -f "$fifo" | wob']=])
    hl.exec_cmd("/usr/lib/polkit-kde-authentication-agent-1")
    -- Requires swayidle and swaylock for idle and before-sleep locking.
    hl.exec_cmd([=[swayidle -w timeout 300 'swaylock -f -c 000000' before-sleep 'swaylock -f -c 000000']=])
    -- Sole wallpaper provider; settings live in the separate hyprpaper.conf.
    hl.exec_cmd("hyprpaper")
end)
