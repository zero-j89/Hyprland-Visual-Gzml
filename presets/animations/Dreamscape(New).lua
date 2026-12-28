
--[[
    DMT — ETHERIC DIMENSION
    Hyprland 0.57+ / Hyprimate

    VISUAL CONCEPT:
      Cosmic aurora
      Iridescent dimensional surfaces
      Organic unfolding geometry
      Deep-space workspace travel
      Violet / turquoise / magenta palette

    WINDOW MATERIAL: CLOTH
    WORKSPACE MATERIAL: PLANET HOP
    BACKGROUND: HAZE

    Motion is intentionally damped.
]]

-- ============================================================
-- CURVES
-- ============================================================

hl.curve("etheric_smooth", {
    type = "bezier",
    points = {
        {0.22, 1.00},
        {0.36, 1.00},
    },
})

hl.curve("etheric_decel", {
    type = "bezier",
    points = {
        {0.16, 1.00},
        {0.30, 1.00},
    },
})


-- ============================================================
-- HYPRLAND VISUAL FOUNDATION
-- ============================================================

hl.config({

    decoration = {

        rounding = 15,
        rounding_power = 3.0,

        active_opacity = 1.0,
        inactive_opacity = 0.97,

        wobble = {
            enabled = false,
        },

        -- ----------------------------------------------------
        -- PEARLESCENT ATMOSPHERE
        -- ----------------------------------------------------

        blur = {
            enabled = true,

            size = 8,
            passes = 2,

            brightness = 0.95,
            contrast = 1.08,

            noise = 0.012,
            vibrancy = 0.42,
            vibrancy_darkness = 0.16,

            ignore_opacity = true,
            new_optimizations = true,

            special = false,
            popups = false,
            xray = false,

            variant = "haze",

            haze = {
                intensity = 0.48,
                iridescence = 0.82,
            },
        },

        -- ----------------------------------------------------
        -- DEPTH
        -- ----------------------------------------------------

        shadow = {
            enabled = true,

            range = 24,
            render_power = 2,

            sharp = false,
            scale = 1.0,
            offset = {0, 5},

            color = 0x66452B91,
            color_inactive = 0x33201843,
        },

        glow = {
            enabled = true,

            color = 0x6652D9D4,
            color_inactive = 0x223F2670,

            range = 14,
            render_power = 2,
        },

        motion_blur = {
            enabled = false,
        },
    },


    -- ========================================================
    -- CHROMATIC BORDER PALETTE
    -- ========================================================

    general = {

        border_size = 2,

        col = {

            active_border = {
                colors = {
                    "rgba(53E6D9FF)",
                    "rgba(806BFFFF)",
                    "rgba(D96CEBFF)",
                    "rgba(53E6D9FF)",
                },
                angle = 38,
            },

            inactive_border = {
                colors = {
                    "rgba(41345EFF)",
                    "rgba(28233DFF)",
                },
                angle = 38,
            },
        },
    },


    -- ========================================================
    -- HYPRIMATE
    -- ========================================================

    plugin = {
        ["hyprimate"] = {

            -- =================================================
            -- WINDOWS: IRIDESCENT CLOTH
            -- =================================================

            window = {

                enabled = true,
                style = "cloth",

                during_workspace_switch = false,

                options = {

                    cloth = {

                        -- Material deformation.
                        strength = 0.68,

                        -- Prevent excessive rebound.
                        springiness = 0.08,

                        gravity = 0.90,

                        -- Subtle fabric movement.
                        flutter = 0.16,

                        -- Strong dimensional lighting.
                        shading = 0.90,
                        shine = 0.78,

                        -- Keep window behavior consistent.
                        variation = 0.16,

                        default_animation_edge = "bottom",
                        edge_bounds = "screen",
                    },
                },


                -- ---------------------------------------------
                -- OPENING
                -- ---------------------------------------------

                open = {

                    enabled = true,

                    options = {

                        cloth = {
                            duration = 1150,
                            flutter = 0.18,
                            shine = 0.90,
                            shading = 0.92,
                        },
                    },
                },


                -- ---------------------------------------------
                -- CLOSING
                -- ---------------------------------------------

                close = {

                    enabled = true,

                    options = {

                        cloth = {
                            duration = 1000,
                            flutter = 0.10,
                            shine = 0.76,
                            shading = 0.88,
                        },
                    },
                },


                -- ---------------------------------------------
                -- WINDOW MOVEMENT
                -- ---------------------------------------------

                movement = {

                    enabled = true,
                    workspace_movement = false,

                    options = {

                        cloth = {
                            strength = 0.34,
                            springiness = 0.025,
                            gravity = 0.95,
                            flutter = 0.045,
                            shading = 0.82,
                            shine = 0.48,
                            variation = 0.08,
                        },
                    },
                },
            },


            -- =================================================
            -- WORKSPACES: COSMIC SOLAR SYSTEM
            -- =================================================

            workspace = {

                enabled = true,
                style = "planet_hop",

                options = {

                    planet_hop = {

                        window_mode = "surface",
                        overlay_mode = "fade",

                        planet_layout = "solar_system",

                        duration = 1450,
                        curve = "etheric_smooth",

                        live_boundary = 0.18,
                        sampling_quality = 2,

                        -- Planet arrangement.
                        planet_size = 1.05,
                        planet_separation = 4.5,

                        solar_vertical_spread = 0.48,
                        solar_background_scale = 0.70,
                        planet_coverage = 0.75,

                        -- Dimensional illumination.
                        indirect_brightness = 0.24,
                        elevation = 0.18,
                        fade = 0.16,

                        -- Restrained planetary rotation.
                        rotation_enabled = true,
                        rotation_limit = 0.16,

                        -- Deep-space star field.
                        stars_enabled = true,
                        star_density = 0.62,
                        star_parallax = 0.42,

                        -- Atmospheric glow.
                        atmosphere_enabled = true,
                        atmosphere_intensity = 0.48,
                        atmosphere_thickness = 0.045,

                        -- Directional lighting.
                        lighting_enabled = true,

                        light_direction_x = -0.50,
                        light_direction_y = -0.25,
                        light_direction_z = 1.0,

                        night_brightness = 0.42,

                        -- Planetary cloud layers.
                        clouds_enabled = true,
                        cloud_coverage = 0.38,
                        cloud_opacity = 0.14,
                        cloud_speed = 0.012,

                        -- Surface depth.
                        depth_enabled = true,
                        depth_strength = 0.020,

                        depth_source = "",
                    },
                },
            },
        },
    },
})


-- ============================================================
-- NATIVE ANIMATIONS
-- Avoid stacking native window and workspace transitions
-- over the Hyprimate effects.
-- ============================================================

hl.animation({
    leaf = "windows",
    enabled = false,
})

hl.animation({
    leaf = "workspaces",
    enabled = false,
})


-- ============================================================
-- LAYER TRANSITIONS
-- ============================================================

hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 8,
    bezier = "etheric_decel",
    style = "fade",
})


-- ============================================================
-- FOCUS AND OPACITY
-- ============================================================

hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 7,
    bezier = "etheric_smooth",
})


-- ============================================================
-- BORDER TRANSITIONS
-- ============================================================

hl.animation({
    leaf = "border",
    enabled = true,
    speed = 9,
    bezier = "etheric_smooth",
})
