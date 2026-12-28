-- ============================================================
-- HYPERDIMENSIONAL: THE FRACTAL ENGINE
--
-- Construction crews assemble, transport and dismantle windows.
-- Every workspace becomes a separate planetary world.
-- ============================================================

hl.config({
    decoration = {
        wobble = {
            enabled = false
        }
    },

    plugin = {
        hyprimate = {

            -- ================================================
            -- WINDOW ENGINE
            -- ================================================

            window = {
                enabled = true,
                style = "construction",

                -- Keep window effects from interfering
                -- with the planetary workspace transition.
                during_workspace_switch = false,

                options = {
                    construction = {
                        worker_size = 1.30,
                    },
                },

                -- WINDOW CREATION
                -- Crews construct the window panel by panel.
                open = {
                    enabled = true,
                    options = {
                        construction = {
                            duration = 1450,
                        },
                    },
                },

                -- WINDOW DESTRUCTION
                -- Regional implosion with crew clearance.
                close = {
                    enabled = true,
                    options = {
                        construction = {
                            duration = 1250,
                        },
                    },
                },

                -- FRACTAL WINDOW TRANSPORT
                -- Individual live sections are carried
                -- to their destination by the workers.
                movement = {
                    enabled = true,
                    workspace_movement = false,

                    options = {
                        construction = {
                            variant = "piece_by_piece",
                        },
                    },
                },
            },

            -- ================================================
            -- MULTI-PLANET UNIVERSE
            -- PRESERVED FROM THE PLANETARY PRESET YOU LIKED
            -- ================================================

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

                        -- CAMERA AND DEPTH
                        indirect_brightness = 0.32,
                        elevation = 0.42,
                        fade = 0.12,

                        depth_enabled = true,
                        depth_strength = 0.075,
                        depth_source = "",

                        -- PLANET ROTATION
                        rotation_enabled = true,
                        rotation_limit = 1.25,

                        -- DEEP SPACE
                        stars_enabled = true,
                        star_density = 0.92,
                        star_parallax = 1.85,

                        -- ATMOSPHERIC GLOW
                        atmosphere_enabled = true,
                        atmosphere_intensity = 0.88,
                        atmosphere_thickness = 0.09,

                        -- DIRECTIONAL LIGHTING
                        lighting_enabled = true,
                        light_direction_x = -0.75,
                        light_direction_y = -0.4,
                        light_direction_z = 0.9,
                        night_brightness = 0.24,

                        -- PLANETARY CLOUDS
                        clouds_enabled = true,
                        cloud_coverage = 0.72,
                        cloud_opacity = 0.32,
                        cloud_speed = 0.075,
                    },

                    -- ========================================
                    -- ALTERNATIVE: INSIDE-OUT CUBE
                    -- Prepared but inactive while Planet Hop
                    -- is selected above.
                    -- ========================================

                    cube = {
                        variant = "inside_out",
                        duration = 950,
                        curve = "default",

                        inside_out = {
                            cube_tilt = 12,
                            zoom = 0.65,
                        },
                    },
                },
            },
        },
    },
})