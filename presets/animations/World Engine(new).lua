-- =========================================================
-- SOLARIS: SOFT FABRIC EDITION
-- Gentle cloth physics + multi-planet workspace universe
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
                style = "cloth",
                during_workspace_switch = false,

                options = {
                    cloth = {
                        strength = 0.65,
                        springiness = 0.0,
                        gravity = 1.0,
                        flutter = 0.5,
                        shading = 0.7,
                        shine = 0.0,
                        variation = 0.5,
                    },
                },

                open = {
                    enabled = true,
                    options = {
                        cloth = {
                            duration = 1100,
                            default_animation_edge = "bottom",
                            flutter = 0.35,
                            variation = 0.35,
                        },
                    },
                },

                close = {
                    enabled = true,
                    options = {
                        cloth = {
                            duration = 950,
                            flutter = 0.30,
                            variation = 0.35,
                        },
                    },
                },

                movement = {
                    enabled = true,
                    workspace_movement = true,

                    options = {
                        cloth = {
                            strength = 0.32,
                            springiness = 0.12,
                            gravity = 0.90,
                            flutter = 0.12,
                            shading = 0.55,
                            shine = 0.05,
                            variation = 0.20,
                        },
                    },
                },
            },

            workspace = {
                enabled = true,
                style = "planet_hop",

                options = {
                    planet_hop = {
                        -- MULTI-WORLD PRESENTATION
                        planet_layout = "all",
                        window_mode = "floating",
                        overlay_mode = "hud",

                        -- TRANSITION
                        duration = 1250,
                        curve = "linear",
                        live_boundary = 0.30,
                        sampling_quality = 2,

                        -- PLANET DISTRIBUTION
                        planet_size = 1.2,
                        planet_separation = 5.2,
                        solar_vertical_spread = 1.25,
                        solar_background_scale = 0.55,
                        planet_coverage = 0.85,

                        -- CAMERA / DEPTH
                        indirect_brightness = 0.32,
                        elevation = 0.42,
                        fade = 0.12,

                        depth_enabled = true,
                        depth_strength = 0.075,
                        depth_source = "",

                        -- ROTATION
                        rotation_enabled = true,
                        rotation_limit = 1.25,

                        -- STARFIELD
                        stars_enabled = true,
                        star_density = 0.92,
                        star_parallax = 1.85,

                        -- ATMOSPHERE
                        atmosphere_enabled = true,
                        atmosphere_intensity = 0.88,
                        atmosphere_thickness = 0.09,

                        -- LIGHTING
                        lighting_enabled = true,
                        light_direction_x = -0.75,
                        light_direction_y = -0.4,
                        light_direction_z = 0.9,
                        night_brightness = 0.24,

                        -- CLOUDS
                        clouds_enabled = true,
                        cloud_coverage = 0.72,
                        cloud_opacity = 0.32,
                        cloud_speed = 0.075,
                    },
                },
            },
        },
    },
})