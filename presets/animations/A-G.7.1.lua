-- ============================================================
-- GZML · FRACTAL VEIL
-- Hyprland 0.57+ / Hyprimate
-- DMT-smoke windows · planet-hop workspaces · prism glass
-- ============================================================
-- Theme: dense violet smoke, curling filaments, soft prism
-- refraction, deep purple shadows, solar-system hops.
-- All hyprimate keys validated against plugin README.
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
    -- DECORATION — prism glass + violet shadow
    -- --------------------------------------------------------
    decoration = {
        rounding = 14,

        -- required off while Hyprimate drives window motion
        wobble = {
            enabled = false,
        },

        shadow = {
            enabled        = true,
            color          = 0xAA4A1A8C,   -- deep violet, soft alpha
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
    -- MISC — 0.57 names only
    -- --------------------------------------------------------
    misc = {
        focus_on_activate          = true,
        on_focus_under_fullscreen  = 2,   -- NOT new_window_takes_over_fullscreen
        initial_workspace_tracking = 1,
        new_float_force_onscreen   = 2,   -- keep new floats fully on-screen
        float_force_onscreen       = 1,
    },

    -- --------------------------------------------------------
    -- NATIVE ANIMATIONS
    -- (custom beziers OK here — NOT for hyprimate workspace curve)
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
            -- native slide/popin is a light underlayer;
            -- hyprimate smoke owns the real open/close/move look
            { "windows",     true,  6, "veil_smooth", "slide" },
            { "windowsIn",   true,  6, "veil_enter",  "popin 90%" },
            { "windowsOut",  true,  6, "veil_exit",   "gnomed" },
            { "windowsMove", false },

            { "fade",        true,  5, "veil_smooth" },
            { "fadeIn",      true,  5, "veil_enter" },
            { "fadeOut",     true,  5, "veil_exit" },
            { "fadeSwitch",  true,  5, "veil_smooth" },
            { "fadeShadow",  true,  5, "veil_smooth" },

            -- keep layers calm so dialogs don't get flung
            { "layers",      true,  4, "veil_smooth", "fade" },
            { "fadeLayers",  true,  4, "veil_smooth" },
            { "fadePopups",  true,  3, "veil_smooth" },

            { "workspaces",  false },   -- planet_hop owns this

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
            -- Global material only under options.smoke
            -- open/close may only set duration + direction
            -- ================================================
            window = {
                enabled = true,
                during_workspace_switch = false,
                style   = "smoke",

                options = {
                    smoke = {
                        -- material (global for open / close / move)
                        strength   = 1.35,       -- unravel hard (max ~1.5)
                        turbulence = 0.98,       -- heavy curling filaments
                        trail      = 0.98,       -- thick content-coloured wake
                        color      = 0x664B1A9C, -- violet tint over window colour
                        density    = 1.70,       -- dense layered body
                        variation  = 0.85,       -- more random gather / swirl
                    },
                },

                open = {
                    enabled          = true,
                    effect           = "",
                    effect_parameters = "{}",
                    effect_duration  = 600,

                    options = {
                        smoke = {
                            duration  = 1550,     -- gather → mass → condense
                            direction = "inside", -- grows from a wisp inside the frame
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
                            duration  = 1700,     -- mass → stream off edge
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
                            drag_follow     = 0.28,  -- slight lag, still tracks
                            trail_length    = 900,   -- long wake (px)
                            trail_lifetime  = 1600,  -- wisps linger (ms)
                            trail_thickness = 1.55,  -- wider wake
                            reform          = 0.88,  -- slower condense after stop
                            settle_speed    = 0.68,  -- linger as smoke
                            mass            = 0.48,  -- denser contracted body
                            roundness       = 0.70,  -- more circular / turbulent
                        },
                    },
                },
            },

            -- ================================================
            -- WORKSPACE — planet hop (solar system)
            -- curve MUST be a native Hyprland name (default)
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

                        duration         = 1250,
                        curve            = "default",  -- never a custom bezier
                        live_boundary    = 0.24,
                        sampling_quality = 2,

                        planet_size            = 1.12,
                        planet_separation      = 3.9,
                        solar_vertical_spread  = 1.45,
                        solar_background_scale = 0.88,
                        planet_coverage        = 0.84,

                        indirect_brightness = 0.34,
                        elevation           = 0.52,
                        fade                = 0.09,

                        rotation_enabled = true,
                        rotation_limit   = 1.90,

                        stars_enabled = true,
                        star_density  = 0.88,
                        star_parallax = 1.65,

                        atmosphere_enabled   = true,
                        atmosphere_intensity = 0.82,
                        atmosphere_thickness = 0.12,

                        lighting_enabled  = true,
                        light_direction_x = -0.72,
                        light_direction_y = -0.50,
                        light_direction_z = 0.92,
                        night_brightness  = 0.26,

                        clouds_enabled = true,
                        cloud_coverage = 0.72,
                        cloud_opacity  = 0.46,
                        cloud_speed    = 0.17,

                        depth_enabled  = true,
                        depth_strength = 0.24,
                        depth_source   = "",
                    },
                },
            },
        },
    },
})

-- ============================================================
-- WINDOW RULES — portals / save / open dialogs
-- float + center on focused monitor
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