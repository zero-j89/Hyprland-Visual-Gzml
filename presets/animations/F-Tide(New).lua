
--[[
    DMT — FRACTAL TIDE
    Hyprland 0.57+
    Hyprimate

    Liquid window deformation
    Fluid Jar background blur
    Molten workspace transitions

    Liquid settings are defined ONLY in the shared options table.
    No per-action liquid overrides.
]]

-- ============================================================
-- ANIMATION CURVES
-- ============================================================

hl.curve("tide_smooth", {
    type = "bezier",
    points = {
        {0.40, 0.00},
        {0.20, 1.00},
    },
})

hl.curve("tide_settle", {
    type = "bezier",
    points = {
        {0.18, 0.80},
        {0.22, 1.00},
    },
})

-- ============================================================
-- HYPRLAND DECORATION
-- ============================================================

hl.config({
    decoration = {
        rounding = 16,
        rounding_power = 3.0,

        active_opacity = 1.0,
        inactive_opacity = 0.97,

        wobble = {
            enabled = false,
        },

        blur = {
            enabled = true,
            size = 8,
            passes = 2,
            brightness = 0.94,
            contrast = 1.08,
            noise = 0.012,
            vibrancy = 0.42,
            vibrancy_darkness = 0.18,
            ignore_opacity = true,
            new_optimizations = true,
            special = false,
            popups = false,
            xray = false,

            variant = "fluid_jar",

            fluid_jar = {
                color = 0xAA713BDA,
                distortion = 5.5,
                fill_amount = 0.54,
                mass = 3.0,
                precision = 2.0,
                speed = 0.9,
                turbulence = 0.55,
            },
        },

        shadow = {
            enabled = true,
            range = 24,
            render_power = 3,
            sharp = false,
            scale = 1.0,
            offset = {0, 5},
            color = 0x884A208F,
            color_inactive = 0x44201945,
        },

        glow = {
            enabled = true,
            color = 0x665B48E8,
            color_inactive = 0x332D266B,
            range = 14,
            render_power = 3,
        },
    },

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
    -- HYPRIMATE
    -- ========================================================

    plugin = {
        hyprimate = {
            window = {
                enabled = true,
                style = "liquid",
                during_workspace_switch = false,

                -- Shared Liquid parameters.
                -- Do not duplicate these in open/close overrides.
                options = {
                    liquid = {
                        strength = 0.82,
                        viscosity = 0.88,
                        elasticity = 0.42,
                        momentum = 0.08,
                        variation = 0.03,

                        color = 0xAA713BDA,

                        default_animation_edge = "bottom",
                        edge_bounds = "screen",
                        emerge_drag = 0.42,

                        side = "auto",
                        splash = false,
                    },
                },

                open = {
                    enabled = true,
                },

                close = {
                    enabled = true,
                },

                movement = {
                    enabled = true,
                    workspace_movement = false,
                },
            },

            workspace = {
                enabled = true,
                style = "lava",

                options = {
                    lava = {
                        variant = "cooling_flow",
                        window_behavior = "melt_with_workspace",

                        viscosity = 0.72,
                        cooling_rate = 0.62,
                        crust_amount = 0.24,
                        glow_intensity = 0.68,
                        detail_preservation = 0.82,
                        trail_smear = 0.42,
                        edge_drip = 0.28,
                        ash_amount = 0.02,

                        cooling_flow = {
                            leading_bulge = 0.58,
                            trailing_stretch = 0.52,
                            molten_turbulence = 0.22,
                        },
                    },
                },
            },
        },
    },
})

-- ============================================================
-- NATIVE WINDOW ANIMATIONS
-- ============================================================

hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 9,
    bezier = "tide_smooth",
    style = "slide",
})

hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 9,
    bezier = "tide_settle",
    style = "slide",
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 8,
    bezier = "tide_smooth",
    style = "slide",
})

-- Hyprimate handles the liquid movement deformation.
hl.animation({
    leaf = "windowsMove",
    enabled = false,
})

-- ============================================================
-- WORKSPACE ANIMATIONS
-- ============================================================

hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 12,
    bezier = "tide_smooth",
    style = "slidefade",
})

-- ============================================================
-- LAYERS AND FADING
-- ============================================================

hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 8,
    bezier = "tide_settle",
    style = "fade",
})

hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 8,
    bezier = "tide_smooth",
})

-- ============================================================
-- BORDER ANIMATION
-- ============================================================

hl.animation({
    leaf = "border",
    enabled = true,
    speed = 10,
    bezier = "tide_smooth",
})
