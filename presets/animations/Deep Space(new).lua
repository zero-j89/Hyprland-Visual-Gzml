-- =========================================================
-- UNIVERSE: DEEP SPACE
-- A multi-world planetary workspace experience
-- =========================================================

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
                during_workspace_switch = false,

                options = {
                    burn = {
                        variation = 0.92,
                        fragment_density = 0.82,
                        ember_density = 0.95,

                        wind_direction = 270,
                        wind_strength = 145,
                        gravity_strength = 240,

                        scorch_lifetime = 1.6,
                        healing_duration = 2.0,
                    },
                },

                open = {
                    enabled = true,
                    options = {
                        burn = {
                            duration = 1450,
                        },
                    },
                },

                close = {
                    enabled = true,
                    options = {
                        burn = {
                            duration = 1250,
                            closing_style = "curl",
                            debris_direction = "rise",
                            curl_intensity = 0.9,
                        },
                    },
                },

                movement = {
                    enabled = false,
                },
            },

            workspace = {
                enabled = true,
                style = "planet_hop",

                options = {
                    planet_hop = {
                        -- UNIVERSE LAYOUT
                        planet_layout = "solar_system",
                        window_mode = "surface",
                        overlay_mode = "fade",

                        -- JOURNEY
                        duration = 1450,
                        curve = "linear",
                        live_boundary = 0.28,
                        sampling_quality = 2,

                        -- PLANET SCALE AND ARRANGEMENT
                        planet_size = 1.35,
                        planet_separation = 5.8,
                        solar_vertical_spread = 1.45,
                        solar_background_scale = 0.48,
                        planet_coverage = 0.82,

                        -- DEPTH AND CAMERA
                        elevation = 0.28,
                        depth_enabled = true,
                        depth_strength = 0.085,
                        depth_source = "",

                        -- TRANSITION BLENDING
                        fade = 0.12,

                        -- PLANET ROTATION
                        rotation_enabled = true,
                        rotation_limit = 1.15,

                        -- DEEP SPACE STARFIELD
                        stars_enabled = true,
                        star_density = 0.95,
                        star_parallax = 1.85,

                        -- ATMOSPHERIC GLOW
                        atmosphere_enabled = true,
                        atmosphere_intensity = 0.78,
                        atmosphere_thickness = 0.075,

                        -- SUNLIGHT
                        lighting_enabled = true,
                        light_direction_x = -0.85,
                        light_direction_y = -0.45,
                        light_direction_z = 0.85,

                        indirect_brightness = 0.28,
                        night_brightness = 0.19,

                        -- CLOUD SYSTEM
                        clouds_enabled = true,
                        cloud_coverage = 0.68,
                        cloud_opacity = 0.34,
                        cloud_speed = 0.085,
                    },
                },
            },
        },
    },
})