-- ============================================================
-- GZML VISUAL TOOLS — QUANTUM RIFT
-- Hyprland 0.57+ / Hyprimate
-- Smoke windows · Planet-hop workspaces · Dialog rules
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

        shadow = {
            enabled        = true,
            color          = 0x883B168C,
            color_inactive = 0x443B168C,
            range          = 18,
            render_power   = 2,
            offset         = { 0, 0 },
            scale          = 1.0,
        },

        blur = {
            enabled           = true,
            variant           = "prism",
            size              = 2,
            passes            = 1,
            brightness        = 1.0,
            contrast          = 0.95,
            vibrancy          = 0.12,
            noise             = 0.006,
            ignore_opacity    = true,
            new_optimizations = true,
            xray              = false,
            special           = false,
            popups            = false,

            glass = {
                size       = 52,
                refraction = 4,
                roughness  = 0.92,
            },
        },
    },

    misc = {
        focus_on_activate          = true,
        on_focus_under_fullscreen  = 2,
        initial_workspace_tracking = 1,
        new_float_force_onscreen   = 2,
        float_force_onscreen       = 1,
    },

    animations = {
        enabled = true,

        bezier = {
            { "rift_in",     0.16, 1.00, 0.30, 1.00 },
            { "rift_out",    0.55, 0.00, 0.85, 0.35 },
            { "rift_smooth", 0.22, 1.00, 0.36, 1.00 },
            { "rift_enter",  0.10, 0.90, 0.20, 1.00 },
            { "rift_exit",   0.50, 0.00, 0.90, 0.20 },
            { "rift_focus",  0.20, 0.00, 0.25, 1.00 },
            -- planet hop camera
        },

        animation = {
            { "windows",     true,  7, "rift_smooth", "slide" },
            { "windowsIn",   true,  7, "rift_enter",  "popin 88%" },
            { "windowsOut",  true,  7, "rift_exit",   "gnomed" },
            { "windowsMove", false },

            { "fade",        true,  6, "rift_smooth" },
            { "fadeIn",      true,  6, "rift_enter" },
            { "fadeOut",     true,  6, "rift_exit" },
            { "fadeSwitch",  true,  6, "rift_smooth" },
            { "fadeShadow",  true,  6, "rift_smooth" },

            { "layers",      true,  4, "rift_smooth", "fade" },
            { "fadeLayers",  true,  4, "rift_smooth" },
            { "fadePopups",  true,  3, "rift_smooth" },

            { "workspaces",  false },

            { "specialWorkspace", true, 10, "rift_smooth", "slidefadevert -40%" },
        },
    },

    plugin = {
        hyprimate = {

            -- ================================================
            -- WINDOWS — smoke (valid keys only)
            -- ================================================
            window = {
                enabled = true,
                during_workspace_switch = false,
                style   = "smoke",

                options = {
                    smoke = {
                        strength   = 1.30,
                        turbulence = 0.95,
                        trail      = 0.95,
                        color      = 0x553B168C,
                        density    = 1.60,
                        variation  = 0.80,
                    },
                },

                open = {
                    enabled          = true,
                    effect           = "",
                    effect_parameters = "{}",
                    effect_duration  = 600,

                    options = {
                        smoke = {
                            duration  = 1600,
                            direction = "inside",
                        },
                    },
                },

                close = {
                    enabled          = true,
                    effect           = "",
                    effect_parameters = "{}",
                    effect_duration  = 600,

                    options = {
                        smoke = {
                            duration  = 1750,
                            direction = "bottom",
                        },
                    },
                },

                move = {
                    effect           = "",
                    effect_parameters = "{}",
                    effect_duration  = 400,
                },

                resize = {
                    effect           = "",
                    effect_parameters = "{}",
                    effect_duration  = 400,
                },

                movement = {
                    enabled            = true,
                    workspace_movement = false,

                    options = {
                        smoke = {
                            drag_follow     = 0.25,
                            trail_length    = 800,
                            trail_lifetime  = 1500,
                            trail_thickness = 1.50,
                            reform          = 0.90,
                            settle_speed    = 0.70,
                            mass            = 0.50,
                            roundness       = 0.65,
                        },
                    },
                },
            },

            -- ================================================
            -- WORKSPACE — planet hop (solar system)
            -- ================================================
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

                        -- timing / camera
                        duration         = 1400,
                        curve            = "rift_planet",  -- falls back to default if unknown
                        live_boundary    = 0.28,
                        sampling_quality = 2,

                        -- solar system layout
                        planet_size            = 1.15,
                        planet_separation      = 4.2,
                        solar_vertical_spread  = 1.6,
                        solar_background_scale = 0.90,
                        planet_coverage        = 0.85,

                        -- depth / lighting
                        indirect_brightness = 0.35,
                        elevation           = 0.55,
                        fade                = 0.08,

                        rotation_enabled = true,
                        rotation_limit   = 2.10,

                        stars_enabled = true,
                        star_density  = 0.90,
                        star_parallax = 1.75,

                        atmosphere_enabled   = true,
                        atmosphere_intensity = 0.85,
                        atmosphere_thickness = 0.12,

                        lighting_enabled  = true,
                        light_direction_x = -0.72,
                        light_direction_y = -0.50,
                        light_direction_z = 0.92,
                        night_brightness  = 0.25,

                        clouds_enabled = true,
                        cloud_coverage = 0.75,
                        cloud_opacity  = 0.48,
                        cloud_speed    = 0.18,

                        depth_enabled  = true,
                        depth_strength = 0.25,
                        depth_source   = "",
                    },
                },
            },
        },
    },
})

-- ============================================================
-- DIALOG / PORTAL RULES
-- ============================================================

hl.window_rule({
    name   = "portal-gtk",
    match  = { class = [[xdg-desktop-portal-gtk]] },
    float  = true,
    center = true,
})

hl.window_rule({
    name   = "portal-kde",
    match  = { class = [[xdg-desktop-portal-kde]] },
    float  = true,
    center = true,
})

hl.window_rule({
    name   = "portal-gnome",
    match  = { class = [[xdg-desktop-portal-gnome]] },
    float  = true,
    center = true,
})

hl.window_rule({
    name   = "portal-impl-gtk",
    match  = { class = [[org.freedesktop.impl.portal.desktop.gtk]] },
    float  = true,
    center = true,
})

hl.window_rule({
    name   = "portal-impl-kde",
    match  = { class = [[org.freedesktop.impl.portal.desktop.kde]] },
    float  = true,
    center = true,
})

hl.window_rule({
    name   = "dialog-open-file",
    match  = { title = [[^Open File.*]] },
    float  = true,
    center = true,
})

hl.window_rule({
    name   = "dialog-save-as",
    match  = { title = [[^Save As.*]] },
    float  = true,
    center = true,
})

hl.window_rule({
    name   = "dialog-save-file",
    match  = { title = [[^Save File.*]] },
    float  = true,
    center = true,
})

hl.window_rule({
    name   = "dialog-save",
    match  = { title = [[^Save.*]] },
    float  = true,
    center = true,
})

hl.window_rule({
    name   = "dialog-open",
    match  = { title = [[^Open.*]] },
    float  = true,
    center = true,
})

hl.window_rule({
    name   = "dialog-file-upload",
    match  = { title = [[^File Upload.*]] },
    float  = true,
    center = true,
})

hl.window_rule({
    name   = "dialog-choose",
    match  = { title = [[^Choose.*]] },
    float  = true,
    center = true,
})