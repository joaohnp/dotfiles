-- https://wiki.hypr.land/Configuring/Basics/Variables/#input
hl.config({
    input = {
        follow_mouse = 2, float_switch_override_focus = 2,
        sensitivity = -0.5, kb_layout = "us", kb_variant = "intl", natural_scroll = true,
    },
    binds = {
        allow_workspace_cycles = true, workspace_back_and_forth = true,
        workspace_center_on = 1, movefocus_cycles_fullscreen = true,
        window_direction_monitor_fallback = true,
    },
})
-- https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/
hl.gesture({ fingers = 4, direction = "horizontal", action = "workspace" })
hl.gesture({ fingers = 3, direction = "down", action = "close" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
hl.gesture({ fingers = 3, direction = "left", action = "float" })
