-- https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- Rules are ordered; later matching effects take precedence.
local c = require("lua.colors")
for _, class in ipairs({
    "^(org.pulseaudio.pavucontrol)", "^(blueman-manager)$",
    "^(xdg-desktop-portal-gtk|xdg-desktop-portal-kde|xdg-desktop-portal-hyprland)(.*)$",
    "^(polkit-gnome-authentication-agent-1|hyprpolkitagent|org.org.kde.polkit-kde-authentication-agent-1)(.*)$",
    "^(CachyOSHello)$", "^(zenity)$",
}) do
    hl.window_rule({ match = { class = class }, float = true })
end
for _, title in ipairs({ "Picture in picture", "Save File", "Open File", "Steam - Self Updater" }) do
    hl.window_rule({ match = { class = "^$", title = "^(" .. title .. ")$" }, float = true })
end
hl.window_rule({ match = { class = "^(LibreWolf)$", title = "^(Picture-in-Picture)$" }, float = true })
hl.window_rule({ match = { class = "^(thunar|nemo)$" }, opacity = "0.92" })
hl.window_rule({ match = { class = "^(discord|armcord|webcord)$" }, opacity = "0.96" })
hl.window_rule({ match = { title = "^(QQ|Telegram)$" }, opacity = "0.95" })
hl.window_rule({ match = { title = "^(NetEase Cloud Music Gtk4)$" }, opacity = "0.95" })
-- Replace the incomplete legacy `move 25%-` with explicit centering.
for _, title in ipairs({ "^(Picture-in-Picture)$", "^(imv|mpv|danmufloat|termfloat|nemo|ncmpcpp)$" }) do
    hl.window_rule({ match = { title = title }, float = true, size = {960, 540}, center = true })
end
hl.window_rule({ match = { title = "^(danmufloat)$" }, pin = true })
hl.window_rule({ match = { title = "^(danmufloat|termfloat)$" }, rounding = 5 })
hl.window_rule({ match = { class = "^(kitty|Alacritty)$" }, animation = "slide right" })
hl.window_rule({ match = { class = "^(org.mozilla.firefox)$" }, no_blur = true })
-- ID ranges use r[], not window-count w[] or fullscreen-state f[] selectors.
hl.window_rule({
    match = { float = true, workspace = "r[1-10]" },
    border_size = 2, border_color = c.light_blue, rounding = 8,
})
hl.window_rule({ match = { float = false, workspace = "r[1-10]" }, border_size = 3, rounding = 4 })

-- https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/
local gap_rules = {
    hl.workspace_rule({ workspace = "w[tv1-10]", gaps_out = 5, gaps_in = 3 }),
    hl.workspace_rule({ workspace = "f[1]", gaps_out = 5, gaps_in = 3 }),
}
-- https://wiki.hypr.land/configuring/core/rules/layer-rules/
hl.layer_rule({ match = { namespace = "logout_dialog" }, animation = "slide top" })
hl.layer_rule({ match = { namespace = "waybar" }, animation = "slide bottom" })
hl.layer_rule({ match = { namespace = "hyprpaper" }, animation = "fade" })

return {
    set_gaps = function(enabled)
        -- Workspace overrides must also be disabled for SUPER+G to remove gaps.
        for _, rule in ipairs(gap_rules) do rule:set_enabled(enabled) end
        hl.config({ general = { gaps_out = enabled and 5 or 0, gaps_in = enabled and 3 or 0 } })
    end,
}
