-- ============================================================
-- GZML · FRACTAL VEIL
-- Hyprland 0.57+ / Hyprimate
-- DMT-smoke windows · slow multi-planet hop · prism glass
-- ============================================================
-- Validated against Hyprimate README + Hyprland 0.57 misc names.
-- ============================================================

hl.config({

    -- --------------------------------------------------------
    -- GENERAL
    -- --------------------------------------------------------
    general = {
        gaps_in     = 3,
        gaps_out    = 6,
        border_size = 2,
    },

    -- --------------------------------------------------------
    -- DECORATION
    -- --------------------------------------------------------
    decoration = {
        rounding = 14,

        wobble = {
            enabled = false,   -- required with Hyprimate
        },

        shadow = {
            enabled        = true,
            color          = 0xAA4A1A8C,
            color_inactive = 0x554A1A8C,
            range          = 22,
            render_power   = 3,
            offset         = { 0, 2 },
            scale          = 0.98,
        },

        blur = {
            enabled           = true,
            variant           = "prism",
            size              = 3,
            passes            = 2,
            brightness        = 0.98,
            contrast          = 0.92,
            vibrancy          = 0.18,
            noise             = 0.008,
            ignore_opacity    = true,
            new_optimizations = true,
            xray              = false,
            special           = false,
            popups            = false,

            glass = {
                size       = 56,
                refraction = 5,
                roughness  = 0.88,
            },
        },
    },

    -- --------------------------------------------------------
    -- MISC (0.57 names only)
    -- --------------------------------------------------------
    misc = {
        focus_on_activate          = true,
        on_focus_under_fullscreen  = 2,
        initial_workspace_tracking = 1,
        new_float_force_onscreen   = 2,
        float_force_onscreen       = 1,
    },

    -- --------------------------------------------------------
    -- NATIVE ANIMATIONS
    -- Custom beziers OK here. Hyprimate workspace.curve = "default" only.
    -- --------------------------------------------------------
    animations = {
        enabled = true,

        bezier = {
            { "veil_in",     0.14, 1.00, 0.28, 1.00 },
            { "veil_out",    0.55, 0.00, 0.88, 0.30 },
            { "veil_smooth", 0.20, 1.00, 0.34, 1.00 },
            { "veil_enter",  0.08, 0.92, 0.18, 1.00 },
            { "veil_exit",   0.48, 0.00, 0.92, 0.18 },
            { "veil_focus",  0.18, 0.00, 0.22, 1.00 },
        },

        animation = {
            { "windows",     true,  6, "veil_smooth", "slide" },
            { "windowsIn",   true,  6, "veil_enter",  "popin 90%" },
            { "windowsOut",  true,  6, "veil_exit",   "gnomed" },
            { "windowsMove", false },

            { "fade",        true,  5, "veil_smooth" },
            { "fadeIn",      true,  5, "veil_enter" },
            { "fadeOut",     true,  5, "veil_exit" },
            { "fadeSwitch",  true,  5, "veil_smooth" },
            { "fadeShadow",  true,  5, "veil_smooth" },

            { "layers",      true,  4, "veil_smooth", "fade" },
            { "fadeLayers",  true,  4, "veil_smooth" },
            { "fadePopups",  true,  3, "veil_smooth" },

            { "workspaces",  false },

            { "specialWorkspace", true, 9, "veil_smooth", "slidefadevert -35%" },
        },
    },

    -- --------------------------------------------------------
    -- HYPRIMATE
    -- --------------------------------------------------------
    plugin = {
        hyprimate = {

            -- ================================================
            -- WINDOWS — fractal DMT smoke
            -- options.smoke: strength, turbulence, trail,
            --                color, density, variation
            -- open/close:    duration, direction ONLY
            -- movement:      drag_follow, trail_*, reform,
            --                settle_speed, mass, roundness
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
                        color      = 0x664B1A9C,
                        density    = 1.65,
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
                            trail_length    = 850,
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
            -- WORKSPACE — slow multi-planet hop
            -- solar_system = multiple planets visible at once
            -- duration 3200 = long cinematic flight
            -- curve MUST stay "default"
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

                        duration         = 3200,
                        curve            = "default",
                        live_boundary    = 0.3,
                        sampling_quality = 2,

                        -- roomy stage so several planets stay in frame
                        planet_size            = 1.05,
                        planet_separation      = 5.6,
                        solar_vertical_spread  = 2.0,
                        solar_background_scale = 0.82,
                        planet_coverage        = 0.72,

                        -- higher camera, clearer distant planets
                        indirect_brightness = 0.40,
                        elevation           = 0.72,
                        fade                = 0.05,

                        -- stronger turning during travel
                        rotation_enabled = true,
                        rotation_limit   = 3.10,

                        stars_enabled = true,
                        star_density  = 1.0,
                        star_parallax = 2.0,

                        atmosphere_enabled   = true,
                        atmosphere_intensity = 0.90,
                        atmosphere_thickness = 0.14,

                        lighting_enabled  = true,
                        light_direction_x = -0.78,
                        light_direction_y = -0.42,
                        light_direction_z = 0.88,
                        night_brightness  = 0.22,

                        clouds_enabled = true,
                        cloud_coverage = 0.78,
                        cloud_opacity  = 0.50,
                        cloud_speed    = 0.14,

                        depth_enabled  = true,
                        depth_strength = 0.32,
                        depth_source   = "",
                    },
                },
            },
        },
    },
})

-- ============================================================
-- DIALOG / PORTAL RULES — float + center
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