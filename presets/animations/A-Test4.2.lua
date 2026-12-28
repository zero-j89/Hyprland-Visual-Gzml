
-- ============================================================
-- GZML VISUAL TOOLS — QUANTUM RIFT
-- Hyprland animations + Hyprimate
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
            { "rift-planet", 0.32, 0.0, 0.68, 1.0 },
        },

        animation = {
            { "windows", true, 7, "rift_smooth", "slide" },
            { "windowsIn", true, 7, "rift_enter", "popin 88%" },
            { "windowsOut", true, 7, "rift_exit", "gnomed" },
            { "windowsMove", true, 7, "rift_smooth", "slide" },

            { "fade", true, 7, "rift_smooth" },
            { "fadeIn", true, 7, "rift_enter" },
            { "fadeOut", true, 7, "rift_exit" },
            { "fadeSwitch", true, 7, "rift_smooth" },
            { "fadeShadow", true, 7, "rift_smooth" },

            { "layers", true, 7, "rift_smooth", "slide" },
            { "fadeLayers", true, 7, "rift_smooth" },
            { "fadePopups", true, 7, "rift_smooth" },

            -- Hyprimate handles workspace transitions.
            { "workspaces", false, 7, "rift_workspace", "slide" },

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

                -- Smoke is retained for closing and movement.
                -- Built-in Burn/Smoke cannot be independently
                -- selected for open and close using style keys.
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

                -- IMPORTANT:
                -- Ordinary dragging remains enabled.
                -- Workspace slides do not trigger extra window
                -- movement effects while Planet Hop is running.
                movement = {
                    enabled = true,
                    workspace_movement = false,

                    options = {
                        smoke = {
                            drag_follow = 0.18,
                            trail_length = 520,
                            trail_lifetime = 850,
                            trail_thickness = 1.15,
                            reform = 0.48,
                            settle_speed = 1.15,
                            mass = 0.45,
                            roundness = 0.7,
                        },

                        burn = {
                            smoke_density = 0.22,
                        },
                    },
                },
            },

            -- ------------------------------------------------
            -- PLANET HOP — SOLAR SYSTEM
            -- ------------------------------------------------

            
workspace = {
    enabled = true,
    style = "planet_hop",
    effect = "",
    effect_parameters = "{}",
    effect_duration = 0,

    options = {
        planet_hop = {
            -- Full 3D solar system
            window_mode = "surface",
            overlay_mode = "hud",
            planet_layout = "solar_system",

            -- Longer transition to reveal the constellation
            duration = 3400,
            curve = "rift-planet",
            live_boundary = 0.30,
            sampling_quality = 2,

            -- Bring all workspaces into a tighter visible formation
            planet_size = 1.15,
            planet_separation = 5.5,
            solar_vertical_spread = 2.0,
            solar_background_scale = 1.0,
            planet_coverage = 0.78,

            -- More pronounced 3D perspective
            indirect_brightness = 0.38,
            elevation = 0.55,
            fade = 0.06,

            -- Full planetary rotation
            rotation_enabled = true,
            rotation_limit = 3.14,

            -- Deep-space movement
            stars_enabled = true,
            star_density = 1.0,
            star_parallax = 2.0,

            -- Thick atmospheric halo
            atmosphere_enabled = true,
            atmosphere_intensity = 1.0,
            atmosphere_thickness = 0.14,

            -- Directional lighting
            lighting_enabled = true,
            light_direction_x = -0.75,
            light_direction_y = -0.55,
            light_direction_z = 0.95,
            night_brightness = 0.20,

            -- Dense, drifting planetary cloud layers
            clouds_enabled = true,
            cloud_coverage = 0.90,
            cloud_opacity = 0.55,
            cloud_speed = 0.22,

            -- Stronger planetary surface relief
            depth_enabled = true,
            depth_strength = 0.35,
                    },
                },
            },
        },
    },
})
