-- ============================================================
-- GZML · QUANTUM RIFT — BASELINE + PROPER PURPLE GLOW
-- Hyprland 0.57+ / Hyprimate
-- Faster smoke · richer planet_hop · purple border & glow
-- ============================================================

hl.config({

    general = {
        gaps_in     = 1,
        gaps_out    = 4,
        border_size = 1,

        col = {
            active_border = {
                colors = { "rgba(B06AFFee)", "rgba(5A1A9Ccc)" },
                angle  = 135,
            },
            inactive_border = "rgba(4A1A8C66)",
        },
    },

    decoration = {
        rounding = 12,

        wobble = {
            enabled = false,
        },

        active_opacity   = 1.0,
        inactive_opacity = 0.92,
        dim_inactive     = true,
        dim_strength     = 0.28,

        -- Balanced outer purple glow
        shadow = {
            enabled        = true,
            color          = 0x889D4EDD,
            color_inactive = 0x385A1A9C,
            range          = 22,
            render_power   = 2,
            offset         = { 0, 0 },
            scale          = 0.99,
        },

        -- Subtle inner edge glow
        glow = {
            enabled        = true,
            color          = 0x55B06AFF,
            color_inactive = 0x205A1A9C,
            range          = 6,
            render_power   = 2,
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
                size       = 68,
                refraction = 8,
                roughness  = 0.80,
            },
        },
    },

    misc = {
        focus_on_activate          = true,
        on_focus_under_fullscreen  = 2,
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
            { "windows",     true,  5, "rift_smooth", "slide" },
            { "windowsIn",   true,  5, "rift_enter",  "popin 90%" },
            { "windowsOut",  true,  5, "rift_exit",   "gnomed" },
            { "windowsMove", false },

            { "fade",        true,  4, "rift_smooth" },
            { "fadeIn",      true,  4, "rift_enter" },
            { "fadeOut",     true,  4, "rift_exit" },
            { "fadeSwitch",  true,  4, "rift_smooth" },
            { "fadeShadow",  true,  4, "rift_smooth" },
            { "fadeGlow",    true,  4, "rift_smooth" },
            { "glowangle",   true,  5, "rift_smooth", "once" },

            { "layers",      true,  2, "rift_smooth", "fade" },
            { "fadeLayers",  true,  2, "rift_smooth" },
            { "fadePopups",  true,  2, "rift_smooth" },

            { "workspaces",  false },

            { "specialWorkspace", true, 8, "rift_workspace", "slidefadevert -40%" },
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
                        strength   = 1.25,
                        turbulence = 0.92,
                        trail      = 0.90,
                        color      = 0x664B1A9C,
                        density    = 1.50,
                        variation  = 0.72,
                    },
                },

                open = {
                    enabled           = true,
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 450,

                    options = {
                        smoke = {
                            duration  = 950,
                            direction = "inside",
                        },
                    },
                },

                close = {
                    enabled           = true,
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 450,

                    options = {
                        smoke = {
                            duration  = 1050,
                            direction = "bottom",
                        },
                    },
                },

                move = {
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 270,
                },

                resize = {
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 270,
                },

                movement = {
                    enabled            = true,
                    workspace_movement = false,

                    options = {
                        smoke = {
                            drag_follow     = 0.28,
                            trail_length    = 480,
                            trail_lifetime  = 800,
                            trail_thickness = 1.30,
                            reform          = 0.58,
                            settle_speed    = 1.25,
                            mass            = 0.52,
                            roundness       = 0.55,
                        },
                    },
                },
            },

            workspace = {
                enabled           = true,
                style             = "planet_hop",
                effect            = "",
                effect_parameters = "{}",
                effect_duration   = 0,

                options = {
                    planet_hop = {
                        window_mode   = "surface",
                        overlay_mode  = "world",
                        planet_layout = "solar_system",

                        duration         = 1650,
                        curve            = "linear",
                        live_boundary    = 0.20,
                        sampling_quality = 2,

                        planet_size            = 1.05,
                        planet_separation      = 5.8,
                        solar_vertical_spread  = 2.0,
                        solar_background_scale = 0.78,
                        planet_coverage        = 0.78,

                        indirect_brightness = 0.32,
                        elevation           = 0.62,
                        fade                = 0.06,

                        rotation_enabled = true,
                        rotation_limit   = 2.60,

                        stars_enabled = true,
                        star_density  = 1.0,
                        star_parallax = 2.0,

                        atmosphere_enabled   = true,
                        atmosphere_intensity = 0.95,
                        atmosphere_thickness = 0.14,

                        lighting_enabled  = true,
                        light_direction_x = -0.85,
                        light_direction_y = -0.35,
                        light_direction_z = 0.55,
                        night_brightness  = 0.14,

                        clouds_enabled = true,
                        cloud_coverage = 0.82,
                        cloud_opacity  = 0.50,
                        cloud_speed    = 0.10,

                        depth_enabled  = true,
                        depth_strength = 0.18,
                        depth_source   = "",
                    },
                },
            },
        },
    },
})

-- ============================================================
-- DIALOGS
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