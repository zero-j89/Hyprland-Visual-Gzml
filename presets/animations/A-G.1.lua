-- ============================================================
-- GZML VISUAL TOOLS — QUANTUM RIFT  (Phase Shift)
-- Hyprland 0.57+ / Hyprimate
-- Liquid windows + refined planet hop
-- ============================================================

hl.config({

    -- --------------------------------------------------------
    -- GENERAL
    -- --------------------------------------------------------

    general = {
        gaps_in  = 2,
        gaps_out = 4,
        border_size = 2,
    },

    -- --------------------------------------------------------
    -- DECORATION
    -- --------------------------------------------------------

    decoration = {
        rounding = 12,

        -- Hyprimate conflicts with wobble — keep it off
        wobble = {
            enabled = false,
        },

        shadow = {
            enabled        = true,
            color          = 0xAA3B168C,   -- slightly stronger active
            color_inactive = 0x553B168C,
            range          = 20,
            render_power   = 2,
            offset         = { 0, 0 },
            scale          = 1.0,
        },

        blur = {
            enabled          = true,
            variant          = "prism",
            size             = 3,
            passes           = 2,
            brightness       = 1.0,
            contrast         = 0.92,
            vibrancy         = 0.18,
            noise            = 0.005,
            ignore_opacity   = true,
            new_optimizations = true,
            xray             = false,
            special          = false,
            popups           = false,

            glass = {
                size       = 56,
                refraction = 5,
                roughness  = 0.88,
            },
        },
    },

    -- --------------------------------------------------------
    -- NATIVE HYPRLAND ANIMATIONS
    -- --------------------------------------------------------

    animations = {
        enabled = true,

        bezier = {
            -- Snappy but soft arrival (good with liquid)
            { "rift_in",        0.16, 1.00, 0.30, 1.00 },
            { "rift_out",       0.55, 0.00, 0.85, 0.35 },
            { "rift_smooth",    0.22, 1.00, 0.36, 1.00 },
            { "rift_enter",     0.10, 0.90, 0.20, 1.00 },
            { "rift_exit",      0.50, 0.00, 0.90, 0.20 },
            { "rift_workspace", 0.18, 0.90, 0.25, 1.00 },
            { "rift_focus",     0.20, 0.00, 0.25, 1.00 },

            -- Planet hop: quick lift, controlled settle
            { "rift_planet",    0.20, 0.55, 0.35, 1.00 },
        },

        animation = {
            -- Let Hyprimate own the interesting part of windows
            { "windows",     true,  6, "rift_smooth", "slide" },
            { "windowsIn",   true,  6, "rift_enter",  "popin 90%" },
            { "windowsOut",  true,  6, "rift_exit",   "gnomed" },
            { "windowsMove", false },   -- critical: don't fight liquid movement

            { "fade",        true,  5, "rift_smooth" },
            { "fadeIn",      true,  5, "rift_enter" },
            { "fadeOut",     true,  5, "rift_exit" },
            { "fadeSwitch",  true,  5, "rift_smooth" },
            { "fadeShadow",  true,  5, "rift_smooth" },

            { "layers",      true,  6, "rift_smooth", "slide" },
            { "fadeLayers",  true,  5, "rift_smooth" },
            { "fadePopups",  true,  5, "rift_smooth" },

            { "workspaces",  false },   -- planet_hop handles this

            { "specialWorkspace", true, 10, "rift_workspace", "slidefadevert -40%" },
        },
    },

    -- --------------------------------------------------------
    -- HYPRIMATE
    -- --------------------------------------------------------

    plugin = {
        hyprimate = {

            -- ================================================
            -- WINDOWS — liquid (quantum fluid / spacetime stretch)
            -- ================================================
            window = {
                enabled = true,
                during_workspace_switch = false,
                style   = "liquid",

                options = {
                    liquid = {
                        strength   = 0.78,   -- visible stretch without cartoon
                        viscosity  = 0.68,   -- flows, doesn't glue
                        elasticity = 0.62,   -- snaps back cleanly
                        momentum   = 0.48,   -- light overshoot on move
                        variation  = 0.40,   -- subtle per-window difference
                        color      = 0x663B168C,  -- tinted liquid edge (matches shadow)
                        default_animation_edge = "bottom",
                        edge_bounds = "screen",
                        emerge_drag = 0.55,
                        side        = "auto",
                        splash      = true,
                    },

                    -- Keep other styles ready if you want to switch later
                    smoke = {
                        strength    = 0.85,
                        turbulence  = 0.65,
                        trail       = 0.65,
                        color       = 0x00000000,
                        density     = 1.0,
                        variation   = 0.5,
                    },
                    bubble = {
                        strength      = 0.70,
                        microbubbles  = 0.55,
                        trail         = 0.45,
                        shape         = "pillow",
                        roundness     = 0.85,
                        shape_speed   = 1100,
                        transparency  = 0.82,
                    },
                },

                open = {
                    enabled = true,
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 600,

                    options = {
                        liquid = {
                            -- slightly longer pop for presence
                            duration = 720,
                        },
                    },
                },

                close = {
                    enabled = true,
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 600,

                    options = {
                        liquid = {
                            duration = 680,
                        },
                    },
                },

                move = {
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 320,
                },

                resize = {
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 320,
                },

                movement = {
                    enabled = true,
                    workspace_movement = false,

                    options = {
                        liquid = {
                            -- movement uses the shared strength/viscosity/etc.
                            -- no extra overrides needed for a clean feel
                        },
                    },
                },
            },

            -- ================================================
            -- WORKSPACE — planet hop (tight solar system)
            -- ================================================
            workspace = {
                enabled = true,
                style   = "planet_hop",
                effect  = "",
                effect_parameters = "{}",
                effect_duration = 0,

                options = {
                    planet_hop = {
                        window_mode   = "surface",
                        overlay_mode  = "world",
                        planet_layout = "solar_system",

                        -- Much tighter than 2500 ms
                        duration      = 1100,
                        curve         = "rift_planet",
                        live_boundary = 0.26,
                        sampling_quality = 2,

                        planet_size            = 1.05,
                        planet_separation      = 3.8,
                        solar_vertical_spread  = 1.35,
                        solar_background_scale = 0.85,
                        planet_coverage        = 0.82,

                        indirect_brightness = 0.32,
                        elevation           = 0.45,
                        fade                = 0.10,

                        rotation_enabled = true,
                        rotation_limit   = 1.40,

                        stars_enabled  = true,
                        star_density   = 0.75,
                        star_parallax  = 1.55,

                        atmosphere_enabled   = true,
                        atmosphere_intensity = 0.72,
                        atmosphere_thickness = 0.10,

                        lighting_enabled  = true,
                        light_direction_x = -0.70,
                        light_direction_y = -0.48,
                        light_direction_z = 0.90,
                        night_brightness  = 0.28,

                        clouds_enabled  = true,
                        cloud_coverage  = 0.70,
                        cloud_opacity   = 0.40,
                        cloud_speed     = 0.16,

                        depth_enabled  = true,
                        depth_strength = 0.22,
                    },
                },
            },
        },
    },
})