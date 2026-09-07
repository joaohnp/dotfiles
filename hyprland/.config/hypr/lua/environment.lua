-- https://wiki.hypr.land/configuring/core/environment-variables/
-- Keep the existing app/toolkit environment; these are not hl.config options.
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("XCURSOR_SIZE", "24")
hl.env("QT_CURSOR_SIZE", "24")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")
-- The former envd export is handled explicitly in autostart.lua.
