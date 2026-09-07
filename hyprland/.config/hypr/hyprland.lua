-- Hyprland 0.56: https://wiki.hypr.land/Configuring/Start/
-- Keep explicit loading order; require isolates errors in individual modules.
require("lua.environment")
require("lua.monitors")
require("lua.appearance")
require("lua.animations")
require("lua.input")
require("lua.rules")
require("lua.binds")
require("lua.autostart")
