-- https://wiki.hypr.land/configuring/core/environment-variables/
-- Keep the existing app/toolkit environment; these are not hl.config options.
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("XCURSOR_SIZE", "24")
hl.env("QT_CURSOR_SIZE", "24")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")
-- GTK 4.20+ delegates dead-key composition to a Wayland input-method daemon by
-- default. We intentionally run no daemon, so select GTK's built-in Compose
-- implementation, which reads ~/.XCompose.
hl.env("GTK_IM_MODULE", "simple")
-- The former envd export is handled explicitly in autostart.lua.
