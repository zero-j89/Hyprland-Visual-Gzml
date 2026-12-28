-- ============================================================
-- HYPERDIMENSIONAL: RAPID CREW EDITION
--
-- Construction workers build, carry and dismantle windows.
-- Multi-planet workspace presentation preserved.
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
            -- WINDOW CONSTRUCTION ENGINE
            -- ================================================

            window = {
                enabled = true,
                style = "construction",
                during_workspace_switch = false,

                options = {
                    construction = {
                        -- Slightly larger, more visible workers
                        worker_size = 1.2,

                        -- Shared construction/teardown duration
                        duration = 650,
                    },
                },

                -- BUILD WINDOWS
                open = {
                    enabled = true,
                },

                -- DISMANTLE WINDOWS
                close = {
                    enabled = true,
                },

                -- RAPID WINDOW TRANSPORT
                movement = {
                    enabled = true,

                    -- Don't trigger construction movement
                    -- during planetary workspace transitions.
                    workspace_movement = false,

                    options = {
                        construction = {
                            -- Workers carry the intact window
                            -- instead of relocating every piece.
                            variant = "crew_carry",
                        },
                    },
                },
            },

            -- ================================================
            -- PLANETARY WORKSPACE UNIVERSE
            -- ORIGINAL PRESENTATION PRESERVED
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

                    -- ========================================
                    -- ALTERNATIVE CUBE CONFIGURATION
                    -- Preconfigured, but inactive while
                    -- Planet Hop is selected.
                    -- ========================================

                    cube = {
                        variant = "inside_out",
                        duration = 950,
                        curve = "default",

                        inside_out = {
                            cube_tilt = 8,
                            zoom = 0.65,
                        },
                    },
                },
            },
        },
    },
})