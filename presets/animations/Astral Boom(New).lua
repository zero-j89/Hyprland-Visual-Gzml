--[[
    DMT — ASTRAL BLOOM
    Hyprland 0.57+ / Hyprimate

    Visual direction:
      - Iridescent, organic window material
      - Restrained microbubble activity
      - Slow solar-system workspace transitions
      - Prism-refraction background blur
      - Smooth, damped native animation curves

    No Smoke effect.
    No native wobble.
    No continuously rotating border animations.
]]

-- ============================================================
-- ANIMATION CURVES
-- ============================================================

hl.curve("astral_decel", {
    type = "bezier",
    points = {
        {0.16, 1.00},
        {0.30, 1.00},
    },
})

hl.curve("astral_smooth", {
    type = "bezier",
    points = {
        {0.40, 0.00},
        {0.20, 1.00},
    },
})

hl.curve("astral_workspace", {
    type = "bezier",
    points = {
        {0.22, 1.00},
        {0.36, 1.00},
    },
})


-- ============================================================
-- HYPRLAND + HYPRIMATE
-- ============================================================

hl.config({

    -- --------------------------------------------------------
    -- DECORATION
    -- --------------------------------------------------------

    decoration = {
        wobble = {
            enabled = false,
        },

        rounding = 14,
        rounding_power = 3.2,

        active_opacity = 1.0,
        inactive_opacity = 0.96,

        shadow = {
            enabled = true,
            range = 22,
            render_power = 2,
            sharp = false,
            scale = 1.0,
            offset = {0, 4},
            color = 0x55000000,
            color_inactive = 0x33000000,
        },

        blur = {
            enabled = true,
            size = 8,
            passes = 2,
            brightness = 0.94,
            contrast = 1.08,
            noise = 0.012,
            vibrancy = 0.28,
            vibrancy_darkness = 0.12,
            new_optimizations = true,
            ignore_opacity = true,
            xray = false,
            special = false,

            variant = "prism",

            glass = {
                refraction = 4.0,
                roughness = 0.55,
                size = 120,
            },
        },
    },


    -- --------------------------------------------------------
    -- BORDER COLOR
    -- Static gradient; no constant animated rotation.
    -- --------------------------------------------------------

    general = {
        border_size = 2,

        col = {
            active_border = {
                colors = {
                    "rgba(9b72dfff)",
                    "rgba(55d8cfff)",
                    "rgba(d18affff)",
                },
                angle = 45,
            },

            inactive_border = {
                colors = {
                    "rgba(45405fff)",
                    "rgba(343044ff)",
                },
                angle = 45,
            },
        },
    },


    -- --------------------------------------------------------
    -- NATIVE ANIMATIONS
    -- Hyprimate handles window and workspace transitions.
    -- Native window/workspace transitions are disabled to
    -- avoid stacking two competing transition systems.
    -- --------------------------------------------------------

    animations = {
        enabled = true,
    },

    -- --------------------------------------------------------
    -- HYPRIMATE
    -- --------------------------------------------------------

    plugin = {
        ["hyprimate"] = {

            -- ================================================
            -- WINDOW MATERIAL
            -- ================================================

            window = {
                enabled = true,

                style = "bubble",

                during_workspace_switch = false,

                -- Shared Bubble material settings.
                options = {
                    bubble = {
                        strength = 0.24,
                        microbubbles = 0.12,
                        trail = 0.08,

                        shape = "pillow",
                        roundness = 0.65,
                        shape_speed = 2200,

                        transparency = 0.28,
                    },
                },

                -- --------------------------------------------
                -- OPENING
                -- --------------------------------------------

                open = {
                    enabled = true,

                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 700,

                    options = {
                        bubble = {
                            duration = 850,
                            count = 48,
                            birth_rate = 0.45,
                            size_variation = 0.35,
                            growth_variation = 0.25,
                            interaction = 0.35,
                            damping = 1.0,
                            buoyancy = 0.65,
                            linger = 0.22,
                        },
                    },
                },

                -- --------------------------------------------
                -- CLOSING
                -- --------------------------------------------

                close = {
                    enabled = true,

                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 700,

                    options = {
                        bubble = {
                            duration = 680,
                        },
                    },
                },

                -- --------------------------------------------
                -- MOVEMENT
                -- --------------------------------------------

                movement = {
                    enabled = true,
                    workspace_movement = true,

                    options = {
                        bubble = {
                            strength = 0.16,
                            microbubbles = 0.04,
                            trail = 0.035,
                            shape = "pillow",
                            roundness = 0.55,
                            shape_speed = 2600,
                            transparency = 0.22,
                        },
                    },
                },
            },


            -- ================================================
            -- WORKSPACE TRANSITIONS
            -- ================================================

            workspace = {
                enabled = true,
                style = "planet_hop",

                effect = "",
                effect_parameters = "{}",
                effect_duration = 1200,

                options = {
                    planet_hop = {
                        window_mode = "surface",
                        overlay_mode = "fade",

                        planet_layout = "solar_system",

                        duration = 1200,
                        curve = "astral_workspace",

                        live_boundary = 0.18,
                        sampling_quality = 2,

                        planet_size = 1.0,
                        planet_separation = 4.5,

                        solar_vertical_spread = 0.48,
                        solar_background_scale = 0.78,
                        planet_coverage = 0.68,

                        indirect_brightness = 0.16,
                        elevation = 0.16,
                        fade = 0.18,

                        rotation_enabled = true,
                        rotation_limit = 0.18,

                        stars_enabled = true,
                        star_density = 0.28,
                        star_parallax = 0.55,

                        atmosphere_enabled = true,
                        atmosphere_intensity = 0.38,
                        atmosphere_thickness = 0.045,

                        lighting_enabled = true,
                        light_direction_x = -0.5,
                        light_direction_y = -0.3,
                        light_direction_z = 1.0,
                        night_brightness = 0.38,

                        clouds_enabled = true,
                        cloud_coverage = 0.32,
                        cloud_opacity = 0.12,
                        cloud_speed = 0.012,

                        depth_enabled = true,
                        depth_strength = 0.012,
                        depth_source = "",
                    },
                },
            },
        },
    },
})


-- ============================================================
-- NATIVE ANIMATION TREE
-- ============================================================

-- Hyprimate owns window transitions.
hl.animation({
    leaf = "windows",
    enabled = false,
})

-- Hyprimate owns workspace transitions.
hl.animation({
    leaf = "workspaces",
    enabled = false,
})

-- Keep layer transitions subtle.
hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 8,
    bezier = "astral_decel",
    style = "fade",
})

-- Keep fades restrained.
hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 6,
    bezier = "astral_smooth",
})

-- A restrained border transition.
hl.animation({
    leaf = "border",
    enabled = true,
    speed = 9,
    bezier = "astral_smooth",
})