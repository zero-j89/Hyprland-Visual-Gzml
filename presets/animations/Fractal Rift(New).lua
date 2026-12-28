
--[[
    DMT — FRACTAL RIFT
    Hyprland 0.57+ / Hyprimate

    VISUAL CONCEPT
      Dimensional tearing
      Molten liquid surfaces
      Iridescent refraction
      Organic deformation
      Deep violet / cyan / magenta

    WINDOW ENGINE: HYPRIMATE LIQUID
    WORKSPACE ENGINE: HYPRIMATE LAVA / COOLING FLOW
    BLUR ENGINE: HYPRLAND FLUID JAR

    All plugin options use the current generated
    Hyprimate configuration schema.

    All numeric values are within documented ranges.
]]

-- ============================================================
-- 01. MOTION CURVES
-- ============================================================

-- Smooth acceleration and deceleration.
hl.curve("rift_smooth", {
    type = "bezier",
    points = {
        {0.40, 0.00},
        {0.20, 1.00},
    },
})

-- Stronger deceleration for material settling.
hl.curve("rift_settle", {
    type = "bezier",
    points = {
        {0.16, 1.00},
        {0.30, 1.00},
    },
})


-- ============================================================
-- 02. DECORATION
-- ============================================================

hl.config({

    decoration = {

        rounding = 16,
        rounding_power = 3.0,

        active_opacity = 1.0,
        inactive_opacity = 0.97,

        -- Hyprimate handles window deformation.
        wobble = {
            enabled = false,
        },

        -- ----------------------------------------------------
        -- FLUID JAR: REFRACTIVE BACKGROUND
        -- ----------------------------------------------------

        blur = {

            enabled = true,

            size = 8,
            passes = 2,

            brightness = 0.94,
            contrast = 1.12,

            noise = 0.012,
            vibrancy = 0.48,
            vibrancy_darkness = 0.18,

            ignore_opacity = true,
            new_optimizations = true,

            special = false,
            popups = false,
            xray = false,

            variant = "fluid_jar",

            fluid_jar = {

                color = 0xAA713BDA,

                distortion = 7.2,
                fill_amount = 0.56,

                mass = 2.6,
                precision = 2.0,

                speed = 0.75,
                turbulence = 1.35,
            },
        },

        -- ----------------------------------------------------
        -- DEPTH SHADOW
        -- ----------------------------------------------------

        shadow = {

            enabled = true,

            range = 26,
            render_power = 3,

            sharp = false,
            scale = 1.0,
            offset = {0, 5},

            color = 0x884A208F,
            color_inactive = 0x44201945,
        },

        -- ----------------------------------------------------
        -- WINDOW EDGE LUMINOSITY
        -- ----------------------------------------------------

        glow = {

            enabled = true,

            color = 0x775B48E8,
            color_inactive = 0x332D266B,

            range = 16,
            render_power = 3,
        },
    },


    -- ========================================================
    -- 03. COLOR SYSTEM
    -- ========================================================

    general = {

        border_size = 2,

        col = {

            active_border = {

                colors = {
                    "rgba(42E6D9FF)",
                    "rgba(7664FFFF)",
                    "rgba(E35BEAFF)",
                    "rgba(42E6D9FF)",
                },

                angle = 42,
            },

            inactive_border = {

                colors = {
                    "rgba(44305EFF)",
                    "rgba(25223EFF)",
                },

                angle = 42,
            },
        },
    },


    -- ========================================================
    -- 04. HYPRIMATE
    -- ========================================================

    plugin = {

        ["hyprimate"] = {

            -- =================================================
            -- WINDOWS: LIQUID MEMBRANE
            -- =================================================

            window = {

                enabled = true,

                style = "liquid",

                during_workspace_switch = false,

                -- ------------------------------------------------
                -- SHARED LIQUID BEHAVIOR
                -- Primarily controls movement deformation.
                -- ------------------------------------------------

                

                -- ---------------------------------------------
                -- WINDOW CLOSING
                -- The window drains toward the lower edge.
                -- ---------------------------------------------

                close = {

                    enabled = true,

                    options = {

                        liquid = {

                            duration = 900,

                            strength = 1.18,
	
                            elasticity = 0.30,
                            momentum = 0.22,

                            color = 0xB84DE6E0,

                            side = "bottom",
                            splash = true,
                        },
                    },
                },


                -- ---------------------------------------------
                -- WINDOW MOVEMENT
                -- Restrained viscous deformation.
                -- ---------------------------------------------

                movement = {

                    enabled = true,

                    workspace_movement = false,

                    options = {

                        liquid = {

                            strength = 0.84,

                            viscosity = 0.74,
                            elasticity = 0.24,
                            momentum = 0.16,

                            variation = 0.10,
                        },
                    },
                },
            },


            -- =================================================
            -- WORKSPACES: DIMENSIONAL MELTDOWN
            -- =================================================

            workspace = {

                enabled = true,

                style = "lava",

                options = {

                    lava = {

                        variant = "cooling_flow",

                        window_behavior = "melt_with_workspace",

                        -- -------------------------------------
                        -- SHARED MOLTEN MATERIAL
                        -- -------------------------------------

                        viscosity = 0.48,

                        cooling_rate = 0.44,

                        crust_amount = 0.16,

                        glow_intensity = 0.88,

                        detail_preservation = 0.72,

                        trail_smear = 0.66,

                        edge_drip = 0.58,

                        ash_amount = 0.01,

                        -- -------------------------------------
                        -- COOLING FLOW GEOMETRY
                        -- -------------------------------------

                        cooling_flow = {

                            leading_bulge = 0.82,

                            trailing_stretch = 0.78,

                            molten_turbulence = 0.46,
                        },
                    },
                },
            },
        },
    },
})


-- ============================================================
-- 05. NATIVE WINDOW ANIMATIONS
-- Hyprimate provides the liquid deformation.
-- Hyprland supplies the underlying directional movement.
-- ============================================================

hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 9,
    bezier = "rift_smooth",
    style = "slide",
})

hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 10,
    bezier = "rift_settle",
    style = "slide",
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 8,
    bezier = "rift_smooth",
    style = "slide",
})

-- Avoid stacking another movement animation over
-- Hyprimate's liquid deformation while dragging.
hl.animation({
    leaf = "windowsMove",
    enabled = false,
})


-- ============================================================
-- 06. WORKSPACE TRANSITIONS
-- Hyprimate supplies the molten deformation.
-- Hyprland supplies the underlying spatial movement.
-- ============================================================

hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 12,
    bezier = "rift_smooth",
    style = "slidefade",
})


-- ============================================================
-- 07. LAYER TRANSITIONS
-- ============================================================

hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 8,
    bezier = "rift_settle",
    style = "fade",
})


-- ============================================================
-- 08. FOCUS AND OPACITY
-- ============================================================

hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 8,
    bezier = "rift_smooth",
})


-- ============================================================
-- 09. BORDER TRANSITIONS
-- ============================================================

hl.animation({
    leaf = "border",
    enabled = true,
    speed = 10,
    bezier = "rift_smooth",
})
