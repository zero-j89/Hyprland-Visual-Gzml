-- =========================================================
-- BIOLUMINESCENCE
-- Bubble-formed windows + multi-monitor Planet Hop
-- =========================================================

hl.config({
    decoration = {
        wobble = { enabled = false }
    },

    plugin = {
        hyprimate = {
            window = {
                enabled = true,
                style = "bubble",
                during_workspace_switch = false,

                options = {
                    bubble = {
                        strength = 1.25,
                        microbubbles = 0.95,
                        trail = 0.9,
                        shape = "ellipse",
                        roundness = 0.95,
                        shape_speed = 850,
                        transparency = 0.78,
                    },
                },

                open = {
                    enabled = true,
                    options = {
                        bubble = {
                            duration = 1450,
                            count = 155,
                            birth_rate = 1.65,
                            size_variation = 0.92,
                            growth_variation = 0.88,
                            interaction = 1.8,
                            damping = 0.72,
                            buoyancy = 1.7,
                            linger = 0.85,
                        },
                    },
                },

                close = {
                    enabled = true,
                    options = {
                        bubble = {
                            duration = 850,
                        },
                    },
                },

                movement = {
                    enabled = true,
                    workspace_movement = false,
                },
            },

            workspace = {
                enabled = true,
                style = "planet_hop",

                options = {
                    planet_hop = {
                        planet_layout = "all",
                        window_mode = "floating",
                        overlay_mode = "hud",

                        duration = 1250,
                        curve = "linear",
                        live_boundary = 0.30,
                        sampling_quality = 2,

                        planet_size = 1.2,
                        planet_separation = 5.2,
                        solar_vertical_spread = 1.25,
                        solar_background_scale = 0.55,
                        planet_coverage = 0.85,

                        indirect_brightness = 0.32,
                        elevation = 0.42,
                        fade = 0.12,

                        rotation_enabled = true,
                        rotation_limit = 1.25,

                        stars_enabled = true,
                        star_density = 0.92,
                        star_parallax = 1.85,

                        atmosphere_enabled = true,
                        atmosphere_intensity = 0.88,
                        atmosphere_thickness = 0.09,

                        lighting_enabled = true,
                        light_direction_x = -0.75,
                        light_direction_y = -0.4,
                        light_direction_z = 0.9,
                        night_brightness = 0.24,

                        clouds_enabled = true,
                        cloud_coverage = 0.72,
                        cloud_opacity = 0.32,
                        cloud_speed = 0.075,

                        depth_enabled = true,
                        depth_strength = 0.075,
                    },
                },
            },
        },
    },
})