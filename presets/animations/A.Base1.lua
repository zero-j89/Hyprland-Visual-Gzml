-- ============================================================
-- GZML · QUANTUM RIFT
-- Hyprland 0.57+ / Hyprimate
-- Faster smoke · fixed dialogs · liquid glass on inactive
-- ============================================================

hl.config({

    general = {
        gaps_in     = 2,
        gaps_out    = 4,
        border_size = 2,
    },

    decoration = {
        rounding = 12,

        wobble = {
            enabled = false,
        },

        -- inactive windows: deeper, more “liquid glass”
        active_opacity   = 1.0,
        inactive_opacity = 0.92,
        dim_inactive     = true,
        dim_strength     = 0.28,

        shadow = {
            enabled        = true,
            color          = 0x993B168C,
            color_inactive = 0x443B168C,
            range          = 20,
            render_power   = 3,
            offset         = { 0, 1 },
            scale          = 0.99,
        },

        blur = {
            enabled           = true,
            variant           = "prism",
            size              = 4,
            passes            = 2,
            brightness        = 0.98,
            contrast          = 0.92,
            vibrancy          = 0.20,
            noise             = 0.008,
            ignore_opacity    = true,
            new_optimizations = true,
            xray              = false,
            special           = false,
            popups            = false,

            glass = {
                size       = 68,   -- thicker glass field
                refraction = 8,    -- stronger liquid bend
                roughness  = 0.80,
            },
        },
    },

    misc = {
        focus_on_activate          = true,
        on_focus_under_fullscreen  = 2,
        -- CRITICAL: stops dialogs following a "spawn token" to another workspace
        initial_workspace_tracking = 0,
        new_float_force_onscreen   = 2,
        float_force_onscreen       = 2,
    },

    animations = {
        enabled = true,

        bezier = {
            { "rift_in",        0.16, 1.00, 0.30, 1.00 },
            { "rift_out",       0.55, 0.00, 0.85, 0.35 },
            { "rift_smooth",    0.22, 1.00, 0.36, 1.00 },
            { "rift_enter",     0.10, 0.90, 0.20, 1.00 },
            { "rift_exit",      0.50, 0.00, 0.90, 0.20 },
            { "rift_workspace", 0.18, 0.90, 0.25, 1.00 },
        },

        animation = {
            { "windows",     true,  6, "rift_smooth", "slide" },
            { "windowsIn",   true,  6, "rift_enter",  "popin 90%" },
            { "windowsOut",  true,  6, "rift_exit",   "gnomed" },
            { "windowsMove", false },

            { "fade",        true,  5, "rift_smooth" },
            { "fadeIn",      true,  5, "rift_enter" },
            { "fadeOut",     true,  5, "rift_exit" },
            { "fadeSwitch",  true,  5, "rift_smooth" },
            { "fadeShadow",  true,  5, "rift_smooth" },

            { "layers",      true,  2, "rift_smooth", "fade" },
            { "fadeLayers",  true,  2, "rift_smooth" },
            { "fadePopups",  true,  2, "rift_smooth" },

            { "workspaces",  false },

            { "specialWorkspace", true, 9, "rift_workspace", "slidefadevert -40%" },
        },
    },

    plugin = {
        hyprimate = {

            window = {
                enabled = true,
                during_workspace_switch = false,
                style   = "smoke",

                options = {
                    smoke = {
                        strength   = 1.30,
                        turbulence = 0.94,
                        trail      = 0.95,
                        color      = 0x664B1A9C,
                        density    = 1.60,
                        variation  = 0.75,
                    },
                },

                -- faster smoke
                open = {
                    enabled          = true,
                    effect           = "",
                    effect_parameters = "{}",
                    effect_duration  = 500,

                    options = {
                        smoke = {
                            duration  = 1050,
                            direction = "inside",
                        },
                    },
                },

                close = {
                    enabled          = true,
                    effect           = "",
                    effect_parameters = "{}",
                    effect_duration  = 500,

                    options = {
                        smoke = {
                            duration  = 1150,
                            direction = "bottom",
                        },
                    },
                },

                move = {
                    effect           = "",
                    effect_parameters = "{}",
                    effect_duration  = 300,
                },

                resize = {
                    effect           = "",
                    effect_parameters = "{}",
                    effect_duration  = 300,
                },

                movement = {
                    enabled            = true,
                    workspace_movement = false,

                    options = {
                        smoke = {
                            drag_follow     = 0.28,
                            trail_length    = 520,
                            trail_lifetime  = 900,
                            trail_thickness = 1.35,
                            reform          = 0.55,
                            settle_speed    = 1.15,
                            mass            = 0.55,
                            roundness       = 0.55,
                        },
                    },
                },
            },

            workspace = {
                enabled          = true,
                style            = "planet_hop",
                effect           = "",
                effect_parameters = "{}",
                effect_duration  = 0,

                options = {
                    planet_hop = {
                        window_mode   = "surface",
                        overlay_mode  = "world",
                        planet_layout = "solar_system",

                        duration         = 1800,
                        curve            = "linear",
                        live_boundary    = 0.22,
                        sampling_quality = 2,

                        planet_size            = 1.10,
                        planet_separation      = 5.2,
                        solar_vertical_spread  = 1.85,
                        solar_background_scale = 0.85,
                        planet_coverage        = 0.80,

                        indirect_brightness = 0.38,
                        elevation           = 0.55,
                        fade                = 0.08,

                        rotation_enabled = true,
                        rotation_limit   = 2.30,

                        stars_enabled = true,
                        star_density  = 1.0,
                        star_parallax = 1.85,

                        atmosphere_enabled   = true,
                        atmosphere_intensity = 0.90,
                        atmosphere_thickness = 0.12,

                        lighting_enabled  = true,
                        light_direction_x = -0.75,
                        light_direction_y = -0.50,
                        light_direction_z = 0.92,
                        night_brightness  = 0.22,

                        clouds_enabled = true,
                        cloud_coverage = 0.80,
                        cloud_opacity  = 0.48,
                        cloud_speed    = 0.12,

                        depth_enabled  = true,
                        depth_strength = 0.15,
                        depth_source   = "",
                    },
                },
            },
        },
    },
})

-- ============================================================
-- DIALOGS — force float on CURRENT monitor, no workspace jump
-- no workspace = "current" (that was still allowing jumps)
-- pin + center + onscreen only
-- ============================================================

local function dialog_rule(name, match)
    hl.window_rule({
        name   = name,
        match  = match,
        float  = true,
        center = true,
        pin    = true,
    })
end

dialog_rule("portal-gtk",      { class = [[xdg-desktop-portal-gtk]] })
dialog_rule("portal-kde",      { class = [[xdg-desktop-portal-kde]] })
dialog_rule("portal-gnome",    { class = [[xdg-desktop-portal-gnome]] })
dialog_rule("portal-impl-gtk", { class = [[org.freedesktop.impl.portal.desktop.gtk]] })
dialog_rule("portal-impl-kde", { class = [[org.freedesktop.impl.portal.desktop.kde]] })

dialog_rule("dialog-open-file",   { title = [[^Open File.*]] })
dialog_rule("dialog-save-as",     { title = [[^Save As.*]] })
dialog_rule("dialog-save-file",   { title = [[^Save File.*]] })
dialog_rule("dialog-save",        { title = [[^Save.*]] })
dialog_rule("dialog-open",        { title = [[^Open.*]] })
dialog_rule("dialog-file-upload", { title = [[^File Upload.*]] })
dialog_rule("dialog-choose",      { title = [[^Choose.*]] })
dialog_rule("dialog-select",      { title = [[^Select.*]] })
dialog_rule("dialog-import",      { title = [[^Import.*]] })
dialog_rule("dialog-export",      { title = [[^Export.*]] })