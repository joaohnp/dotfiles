-- https://wiki.hypr.land/Configuring/Basics/Variables/
local c = require("lua.colors")
hl.config({
    general = {
        gaps_in = 3, gaps_out = 5, border_size = 3,
        col = { active_border = c.light_green, inactive_border = c.mid_blue },
        layout = "dwindle",
        snap = { enabled = true },
    },
    decoration = {
        active_opacity = 1.0,
        rounding = 4,
        blur = { size = 15, passes = 2, xray = true },
        shadow = { enabled = false },
    },
    group = {
        col = {
            border_active = c.dark_green, border_inactive = c.light_green,
            border_locked_active = c.mid_green, border_locked_inactive = c.dark_blue,
        },
        groupbar = {
            font_family = "Fira Sans",
            text_color = c.dark_blue,
            col = {
                active = c.dark_green, inactive = c.light_green,
                locked_active = c.mid_green, locked_inactive = c.dark_blue,
            },
        },
    },
    misc = {
        font_family = "Fira Sans", splash_font_family = "Fira Sans",
        disable_hyprland_logo = true,
        col = { splash = c.light_green },
        background_color = c.dark_blue,
        enable_swallow = true,
        swallow_regex = "^(nautilus|nemo|thunar|btrfs-assistant.)$",
        focus_on_activate = true,
        vrr = 2,
    },
    render = { direct_scanout = 1 }, -- Integer enum: 0=off, 1=on, 2=game only.
    -- https://wiki.hypr.land/Configuring/Layouts/Dwindle-Layout/
    -- dwindle.pseudotile was removed; do not force all windows into pseudo mode.
    dwindle = { special_scale_factor = 0.8, preserve_split = true },
    -- https://wiki.hypr.land/Configuring/Layouts/Master-Layout/
    master = { new_status = "master", special_scale_factor = 0.8 },
})
