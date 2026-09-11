-- https://wiki.hypr.land/Configuring/Basics/Monitors/
-- Preserve the DP-1 profile, even when only HDMI-A-1 is connected.
-- Unmatched outputs continue using Hyprland's automatic configuration.
hl.monitor({ output = "DP-1", mode = "3440x1440@200", position = "0x0", scale = 1 })
