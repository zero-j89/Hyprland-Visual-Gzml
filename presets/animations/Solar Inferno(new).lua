-- ============================================
-- SOLAR INFERNO
-- Fire-built windows + Planet Hop workspaces
-- ============================================

hl.config({
    decoration = {
        wobble = {
            enabled = false
        }
    },

    plugin = {
        hyprimate = {
            window = {
                enabled = true,
                style = "burn",

                -- Allow window effects during workspace transitions
                during_workspace_switch = true,

                options = {
                    burn = {
                        duration = 1250,

                        -- Combustion behavior
                        variation = 0.88,
                        fragment_density = 0.78,
                        ember_density = 0.95,

                        -- Atmospheric forces
                        wind_direction = 270,
                        wind_strength = 115,
                        gravity_strength = 210,

                        -- Wallpaper recovery
                        scorch_lifetime = 1.1,
                        healing_duration = 1.6,
                    },
                },

                -- WINDOW CREATION
                open = {
                    enabled = true,
                    options = {
                        burn = {
                            duration = 1450,
                        },
                    },
                },

                -- WINDOW REMOVAL
                close = {
                    enabled = true,
                    options = {
                        burn = {
                            duration = 1150,
                            closing_style = "consume",
                            debris_direction = "rise",
                        },
                    },
                },

                -- WINDOW MOVEMENT
                movement = {
                    enabled = true,
                    workspace_movement = true,

                    options = {
                        burn = {
                            smoke_density = 0.16,
                        },
                    },
                },
            },

            -- PLANETARY WORKSPACE TRANSITIONS
            workspace = {
                enabled = true,
                style = "planet_hop",

                options = {
                    planet_hop = {
                        -- Solar system presentation
                        planet_layout = "solar_system",
                        window_mode = "surface",
                        overlay_mode = "fade",

                        -- Journey timing
                        duration = 1100,
                        curve = "linear",
                        live_boundary = 0.24,
                        sampling_quality = 2,

                        -- Planet arrangement
                        planet_size = 1.12,
                        planet_separation = 4.8,
                        solar_vertical_spread = 0.82,
                        solar_background_scale = 0.65,
                        planet_coverage = 0.76,

                        -- Depth and perspective
                        elevation = 0.18,
                        depth_enabled = true,
                        depth_strength = 0.028,
                        depth_source = "",

                        -- Transition fade
                        fade = 0.16,

                        -- Planet rotation
                        rotation_enabled = true,
                        rotation_limit = 0.62,

                        -- Star field
                        stars_enabled = true,
                        star_density = 0.72,
                        star_parallax = 1.3,

                        -- Atmosphere
                        atmosphere_enabled = true,
                        atmosphere_intensity = 0.42,
                        atmosphere_thickness = 0.045,

                        -- Directional lighting
                        lighting_enabled = true,
                        light_direction_x = -0.65,
                        light_direction_y = -0.35,
                        light_direction_z = 1.0,
                        indirect_brightness = 0.22,
                        night_brightness = 0.32,

                        -- Planetary cloud layer
                        clouds_enabled = true,
                        cloud_coverage = 0.52,
                        cloud_opacity = 0.24,
                        cloud_speed = 0.04,
                    },
                },
            },
        },
    },
})