
--[[
    DMT — FRACTAL TECTONIC
    Hyprland 0.57+ / Hyprimate

    DESIGN:
      Window transitions : Paper — controlled unfolding/folding
      Window movement    : Paper Glide — grounded, damped movement
      Workspace changes  : Lava — restrained crust plates
      Backdrop           : Static aurora refraction
      Accents            : Violet / turquoise / magenta

    Motion philosophy:
      - No spring bounce
      - No random wandering
      - No continuously rotating gradients
      - No overlapping native/plugin window transitions
      - No animated workspace transition layered underneath Lava
]]

-- ============================================================
-- CURVES
-- ============================================================

hl.curve("tectonic_decel", {
    type = "bezier",
    points = {
        {0.16, 1.00},
        {0.30, 1.00},
    },
})

hl.curve("tectonic_smooth", {
    type = "bezier",
    points = {
        {0.40, 0.00},
        {0.20, 1.00},
    },
})


-- ============================================================
-- HYPRLAND DECORATION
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

        -- ----------------------------------------
        -- STATIC AURORA / REFRACTION BLUR
        -- ----------------------------------------

        blur = {
            enabled = true,
            size = 7,
            passes = 2,

            brightness = 0.96,
            contrast = 1.04,

            noise = 0.012,
            vibrancy = 0.32,
            vibrancy_darkness = 0.12,

            ignore_opacity = true,
            new_optimizations = true,

            special = false,
            popups = false,
            xray = false,

            variant = "aurora",

            aurora = {
                color1 = 0x5536E6D1,
                color2 = 0x664F35D9,
                intensity = 0.48,
                speed = 0,
            },

            glass = {
                refraction = 5.0,
                roughness = 0.62,
                size = 180,
            },
        },

        -- ----------------------------------------
        -- WINDOW SHADOW
        -- ----------------------------------------

        shadow = {
            enabled = true,
            range = 20,
            render_power = 2,
            sharp = false,
            scale = 1.0,
            offset = {0, 5},

            color = 0x663B1A70,
            color_inactive = 0x330D1028,
        },

        -- ----------------------------------------
        -- INNER WINDOW GLOW
        -- ----------------------------------------

        glow = {
            enabled = true,
            color = 0x5548DCCB,
            color_inactive = 0x222F245C,
            range = 12,
            render_power = 2,
        },

        motion_blur = {
            enabled = false,
        },
    },


    -- ========================================================
    -- BORDER PALETTE
    -- ========================================================

    general = {
        border_size = 2,

        col = {
            active_border = {
                colors = {
                    "rgba(55e6d4ff)",
                    "rgba(9670ffff)",
                    "rgba(d65ceaff)",
                },
                angle = 35,
            },

            inactive_border = {
                colors = {
                    "rgba(39344fff)",
                    "rgba(29283aff)",
                },
                angle = 35,
            },
        },
    },


    -- ========================================================
    -- HYPRIMATE
    -- ========================================================

    plugin = {
        ["hyprimate"] = {

            -- =================================================
            -- WINDOWS: PAPER
            -- =================================================

            window = {
                enabled = true,
                style = "paper",

                -- Keep window transitions separate from
                -- workspace transitions.
                during_workspace_switch = false,

                options = {
                    paper = {

                        -- Material and fold appearance.
                        crumpliness = 0.48,
                        shading = 0.82,
                        variation = 0.12,
                        fold_density = 0.38,

                        crumple_size = 0.22,
                        crumple_origin = "center",
                        force_direction = "inward",

                        rotation_intensity = 0.08,
                        simulation_quality = "adaptive",

                        -- High damping prevents residual
                        -- movement from continuing to wobble.
                        stiffness = 0.88,
                        inertia = 0.16,
                        settle_damping = 0.94,

                        -- Grounded movement rather than flutter.
                        move = {
                            style = "glide",

                            glide = {
                                friction = 0.90,
                                corner_lift = 0.08,
                                edge_curl = 0.10,
                                shadow_separation = 0.08,
                            },
                        },

                        -- Subtle deformation while resizing.
                        resize = {
                            fold_intensity = 0.16,
                            curl_intensity = 0.10,
                            crease_density = 0.28,
                        },
                    },
                },


                -- ---------------------------------------------
                -- OPENING
                -- ---------------------------------------------

                open = {
                    enabled = true,

                    options = {
                        paper = {
                            duration = 900,
                            unfold_tension = 0.42,
                            crease_persistence = 0.40,
                        },
                    },
                },


                -- ---------------------------------------------
                -- CLOSING
                -- ---------------------------------------------

                close = {
                    enabled = true,

                    options = {
                        paper = {
                            duration = 760,
                        },
                    },
                },


                -- ---------------------------------------------
                -- MOVEMENT
                -- ---------------------------------------------

                movement = {
                    enabled = true,
                    workspace_movement = false,
                },
            },


            -- =================================================
            -- WORKSPACES: LAVA / CRUST PLATES
            -- =================================================

            workspace = {
                enabled = true,
                style = "lava",

                options = {
                    lava = {
                        variant = "crust_plates",
                        window_behavior = "melt_with_workspace",

                        -- Shared material controls.
                        viscosity = 0.88,
                        cooling_rate = 0.58,
                        crust_amount = 0.68,
                        glow_intensity = 0.58,

                        detail_preservation = 0.92,
                        trail_smear = 0.12,
                        edge_drip = 0.04,
                        ash_amount = 0.025,

                        -- Crust plate geometry.
                        crust_plates = {
                            plate_size = 0.62,
                            plate_rigidity = 0.88,
                            seam_glow = 0.68,
                            plate_drift = 0.12,
                            plate_compression = 0.18,
                            submelt_visibility = 0.42,
                        },
                    },
                },
            },
        },
    },
})


-- ============================================================
-- NATIVE ANIMATIONS
-- ============================================================

-- Hyprimate handles window transitions.
-- Disable native window animation to avoid stacking.
hl.animation({
    leaf = "windows",
    enabled = false,
})

-- Hyprimate handles workspace transitions.
-- Disable native workspace animation underneath it.
hl.animation({
    leaf = "workspaces",
    enabled = false,
})

-- Keep layer surfaces smoothly appearing/disappearing.
hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 8,
    bezier = "tectonic_decel",
    style = "fade",
})

-- Avoid native fades competing with Paper transitions.
hl.animation({
    leaf = "fade",
    enabled = false,
})

-- Smooth color changes without animated rotation.
hl.animation({
    leaf = "border",
    enabled = true,
    speed = 9,
    bezier = "tectonic_smooth",
})
