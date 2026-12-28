-- ============================================================
-- GZML VISUAL TOOLS — QUANTUM RIFT
-- Hyprland 0.57+ / Hyprimate
-- Liquid windows (flow/stretch) · planet_hop · prism glass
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
            size              = 3,
            passes            = 2,
            brightness        = 1.0,
            contrast          = 0.94,
            vibrancy          = 0.16,
            noise             = 0.006,
            ignore_opacity    = true,
            new_optimizations = true,
            xray              = false,
            special           = false,
            popups            = false,

            glass = {
                size       = 58,
                refraction = 6,
                roughness  = 0.86,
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
            { "rift_in",        0.16, 1.00, 0.30, 1.00 },
            { "rift_out",       0.55, 0.00, 0.85, 0.35 },
            { "ghost_in",       0.12, 0.85, 0.20, 1.00 },
            { "ghost_out",      0.40, 0.00, 0.80, 0.20 },
            { "rift_smooth",    0.22, 1.00, 0.36, 1.00 },
            { "rift_enter",     0.10, 0.90, 0.20, 1.00 },
            { "rift_exit",      0.50, 0.00, 0.90, 0.20 },
            { "rift_workspace", 0.18, 0.90, 0.25, 1.00 },
            { "rift_focus",     0.20, 0.00, 0.25, 1.00 },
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

            { "specialWorkspace", true, 10, "rift_workspace", "slidefadevert -40%" },
        },
    },

    plugin = {
        hyprimate = {

            -- ================================================
            -- WINDOWS — liquid (flow / stretch)
            -- ================================================
            window = {
                enabled = true,
                during_workspace_switch = false,
                style   = "liquid",

                options = {
                    liquid = {
                        strength   = 1.20,
                        viscosity  = 0.68,
                        elasticity = 0.42,
                        momentum   = 0.58,
                        variation  = 0.55,

                        color  = 0xCC3B168C,
                        side   = "auto",
                        splash = true,

                        default_animation_edge = "bottom",
                        edge_bounds            = "screen",
                        emerge_drag            = 0.55,
                    },
                },

                open = {
                    enabled          = true,
                    effect           = "",
                    effect_parameters = "{}",
                    effect_duration  = 600,

                    options = {
                        liquid = {
                            duration = 1100,
                        },
                    },
                },

                close = {
                    enabled          = true,
                    effect           = "",
                    effect_parameters = "{}",
                    effect_duration  = 600,

                    options = {
                        liquid = {
                            duration = 1250,
                        },
                    },
                },

                move = {
                    effect           = "",
                    effect_parameters = "{}",
                    effect_duration  = 350,
                },

                resize = {
                    effect           = "",
                    effect_parameters = "{}",
                    effect_duration  = 350,
                },

                movement = {
                    enabled            = true,
                    workspace_movement = false,
                    options            = {},
                },
            },

            -- ================================================
            -- WORKSPACE — planet hop (tuned ~1.8s)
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

                        duration         = 1800,
                        curve            = "linear",
                        live_boundary    = 0.22,
                        sampling_quality = 2,

                        planet_size            = 1.10,
                        planet_separation      = 5.0,
                        solar_vertical_spread  = 1.8,
                        solar_background_scale = 0.85,
                        planet_coverage        = 0.82,

                        indirect_brightness = 0.38,
                        elevation           = 0.55,
                        fade                = 0.08,

                        rotation_enabled = true,
                        rotation_limit   = 2.20,

                        stars_enabled = true,
                        star_density  = 1.0,
                        star_parallax = 1.8,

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