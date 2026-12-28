
-- ============================================================
-- GZML VISUAL TOOLS — QUANTUM RIFT
-- Hyprland 0.57+ / Hyprimate
-- ============================================================

hl.config({

    -- --------------------------------------------------------
    -- GENERAL
    -- --------------------------------------------------------

    general = {
        gaps_in = 2,
        gaps_out = 4,
        border_size = 2,
    },

    -- --------------------------------------------------------
    -- DECORATION
    -- --------------------------------------------------------

    decoration = {
        rounding = 12,

        shadow = {
            enabled = true,
            color = 0x883B168C,
            color_inactive = 0x443B168C,
            range = 18,
            render_power = 2,
            offset = { 0, 0 },
            scale = 1.0,
        },

        blur = {
            enabled = true,
            variant = "prism",
            size = 2,
            passes = 1,
            brightness = 1.0,
            contrast = 0.95,
            vibrancy = 0.12,
            noise = 0.006,
            ignore_opacity = true,
            new_optimizations = true,
            xray = false,
            special = false,
            popups = false,

            glass = {
                size = 52,
                refraction = 4,
                roughness = 0.92,
            },
        },
    },

    -- --------------------------------------------------------
    -- NATIVE HYPRLAND ANIMATIONS
    -- --------------------------------------------------------

    animations = {
        enabled = true,

        bezier = {
            { "rift_in", 0.16, 1.0, 0.30, 1.0 },
            { "rift_out", 0.55, 0.0, 0.85, 0.35 },
            { "ghost_in", 0.12, 0.85, 0.20, 1.0 },
            { "ghost_out", 0.40, 0.0, 0.80, 0.20 },
            { "rift_smooth", 0.22, 1.0, 0.36, 1.0 },
            { "rift_enter", 0.10, 0.90, 0.20, 1.0 },
            { "rift_exit", 0.50, 0.0, 0.90, 0.20 },
            { "rift_workspace", 0.18, 0.90, 0.25, 1.0 },
            { "rift-workspace", 0.18, 0.90, 0.25, 1.0 },
            { "rift_focus", 0.20, 0.0, 0.25, 1.0 },

            -- Faster initial acceleration with a controlled arrival.
            { "rift-planet", 0.18, 0.48, 0.72, 1.0 },
        },

        animation = {
            { "windows", true, 7, "rift_smooth", "slide" },
            { "windowsIn", true, 7, "rift_enter", "popin 88%" },
            { "windowsOut", true, 7, "rift_exit", "gnomed" },

            -- Avoid competing with Hyprimate movement.
            { "windowsMove", false },

            { "fade", true, 7, "rift_smooth" },
            { "fadeIn", true, 7, "rift_enter" },
            { "fadeOut", true, 7, "rift_exit" },
            { "fadeSwitch", true, 7, "rift_smooth" },
            { "fadeShadow", true, 7, "rift_smooth" },

            { "layers", true, 7, "rift_smooth", "slide" },
            { "fadeLayers", true, 7, "rift_smooth" },
            { "fadePopups", true, 7, "rift_smooth" },

            { "workspaces", false },

            { "specialWorkspace", true, 11, "rift_workspace", "slidefadevert -50%" },
        },
    },

    -- --------------------------------------------------------
    -- HYPRIMATE
    -- --------------------------------------------------------

    plugin = {
        hyprimate = {

            window = {
                enabled = true,
                during_workspace_switch = false,
                style = "smoke",

                options = {
                    smoke = {
                        strength = 0.85,
                        turbulence = 0.65,
                        trail = 0.65,
                        color = 0x00000000,
                        density = 1.0,
                        variation = 0.5,
                    },

                    burn = {
                        variation = 0.82,
                        fragment_density = 0.72,
                        ember_density = 0.78,
                        wind_direction = 315,
                        wind_strength = 165,
                        gravity_strength = 420,
                        scorch_lifetime = 1.25,
                        healing_duration = 1.5,
                    },
                },

                open = {
                    enabled = true,
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 600,

                    options = {
                        smoke = {
                            duration = 1400,
                            direction = "inside",
                        },
                    },
                },

                close = {
                    enabled = true,
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 600,

                    options = {
                        smoke = {
                            duration = 1600,
                            direction = "inside",
                        },
                    },
                },

                move = {
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 350,
                },

                resize = {
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 350,
                },

                movement = {
                    enabled = true,
                    workspace_movement = false,

                    options = {
                        smoke = {
                            drag_follow = 0.12,
                            trail_length = 360,
                            trail_lifetime = 650,
                            trail_thickness = 0.90,
                            reform = 0.55,
                            settle_speed = 1.20,
                            mass = 0.72,
                            roundness = 0.28,
                        },

                        burn = {
                            smoke_density = 0.22,
                        },
                    },
                },
            },

            -- ------------------------------------------------
            -- PLANET HOP — SOLAR SYSTEM CAMERA
            -- ------------------------------------------------

            workspace = {
                enabled = true,
                style = "planet_hop",
                effect = "",
                effect_parameters = "{}",
                effect_duration = 0,

                options = {
                    planet_hop = {
                        window_mode = "surface",

                        -- Preserve the planetary ring effect.
                        overlay_mode = "world",

                        -- Show the spatial solar system.
                        planet_layout = "solar_system",

                        -- Faster overall transition.
                        duration = 2500,
                        curve = "rift-planet",
                        live_boundary = 0.30,
                        sampling_quality = 2,

                        -- Make more inactive planets visible.
                        planet_size = 1.10,
                        planet_separation = 4.5,
                        solar_vertical_spread = 2.0,
                        solar_background_scale = 1.0,
                        planet_coverage = 0.90,

                        -- Camera perspective and depth.
                        indirect_brightness = 0.38,
                        elevation = 0.70,
                        fade = 0.06,

                        -- Planet rotation.
                        rotation_enabled = true,
                        rotation_limit = 2.70,

                        -- Spatial parallax.
                        stars_enabled = true,
                        star_density = 1.0,
                        star_parallax = 2.0,

                        -- Planet atmosphere.
                        atmosphere_enabled = true,
                        atmosphere_intensity = 1.0,
                        atmosphere_thickness = 0.14,

                        -- Directional lighting.
                        lighting_enabled = true,
                        light_direction_x = -0.75,
                        light_direction_y = -0.55,
                        light_direction_z = 0.95,
                        night_brightness = 0.20,

                        -- Moving clouds.
                        clouds_enabled = true,
                        cloud_coverage = 0.90,
                        cloud_opacity = 0.55,
                        cloud_speed = 0.22,

                        -- Surface depth.
                        depth_enabled = true,
                        depth_strength = 0.30,
                    },
                },
            },
        },
    },
})
