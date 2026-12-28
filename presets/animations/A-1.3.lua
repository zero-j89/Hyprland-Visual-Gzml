
-- ============================================================
-- GZML VISUAL TOOLS — QUANTUM RIFT
-- Cube Edition
-- Hyprland 0.57+ / Hyprimate
-- ============================================================

hl.config({

    -- --------------------------------------------------------
    -- GENERAL
    -- --------------------------------------------------------

    general = {
        gaps_in = 2,
        gaps_out = 4,
        border_size = 2,
    },

    -- --------------------------------------------------------
    -- DECORATION
    -- --------------------------------------------------------

    decoration = {
        rounding = 12,

        -- Hyprimate requires native wobble to be disabled.
        wobble = {
            enabled = false,
        },

        shadow = {
            enabled = true,
            color = 0x883B168C,
            color_inactive = 0x443B168C,
            range = 18,
            render_power = 2,
            offset = { 0, 0 },
            scale = 1.0,
        },

        blur = {
            enabled = true,
            variant = "prism",
            size = 2,
            passes = 1,
            brightness = 1.0,
            contrast = 0.95,
            vibrancy = 0.12,
            noise = 0.006,
            ignore_opacity = true,
            new_optimizations = true,
            xray = false,
            special = false,
            popups = false,

            glass = {
                size = 52,
                refraction = 4,
                roughness = 0.92,
            },
        },
    },

    -- --------------------------------------------------------
    -- NATIVE HYPRLAND ANIMATIONS
    -- --------------------------------------------------------

    animations = {
        enabled = true,

        bezier = {
            { "rift_in", 0.16, 1.0, 0.30, 1.0 },
            { "rift_out", 0.55, 0.0, 0.85, 0.35 },
            { "ghost_in", 0.12, 0.85, 0.20, 1.0 },
            { "ghost_out", 0.40, 0.0, 0.80, 0.20 },
            { "rift_smooth", 0.22, 1.0, 0.36, 1.0 },
            { "rift_enter", 0.10, 0.90, 0.20, 1.0 },
            { "rift_exit", 0.50, 0.0, 0.90, 0.20 },
            { "rift_workspace", 0.18, 0.90, 0.25, 1.0 },
            { "rift_focus", 0.20, 0.0, 0.25, 1.0 },

            -- Smooth acceleration and deceleration for the cube.
            { "rift_cube", 0.45, 0.05, 0.55, 0.95 },
        },

        animation = {
            { "windows", true, 7, "rift_smooth", "slide" },
            { "windowsIn", true, 7, "rift_enter", "popin 88%" },
            { "windowsOut", true, 7, "rift_exit", "gnomed" },

            -- Hyprimate handles window movement deformation.
            { "windowsMove", false },

            { "fade", true, 7, "rift_smooth" },
            { "fadeIn", true, 7, "rift_enter" },
            { "fadeOut", true, 7, "rift_exit" },
            { "fadeSwitch", true, 7, "rift_smooth" },
            { "fadeShadow", true, 7, "rift_smooth" },

            { "layers", true, 7, "rift_smooth", "slide" },
            { "fadeLayers", true, 7, "rift_smooth" },
            { "fadePopups", true, 7, "rift_smooth" },

            -- Hyprimate owns regular workspace transitions.
            { "workspaces", false },

            { "specialWorkspace", true, 11, "rift_workspace", "slidefadevert -50%" },
        },
    },

    -- --------------------------------------------------------
    -- HYPRIMATE
    -- --------------------------------------------------------

    plugin = {
        hyprimate = {

            -- ------------------------------------------------
            -- WINDOW ANIMATIONS
            -- ------------------------------------------------

            window = {
                enabled = true,
                during_workspace_switch = false,

                style = "smoke",

                options = {
                    smoke = {
                        strength = 0.85,
                        turbulence = 0.65,
                        trail = 0.65,
                        color = 0x00000000,
                        density = 1.0,
                        variation = 0.5,
                    },

                    burn = {
                        variation = 0.82,
                        fragment_density = 0.72,
                        ember_density = 0.78,
                        wind_direction = 315,
                        wind_strength = 165,
                        gravity_strength = 420,
                        scorch_lifetime = 1.25,
                        healing_duration = 1.5,
                    },
                },

                -- Window opening: smoke gathers and condenses.
                open = {
                    enabled = true,
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 600,

                    options = {
                        smoke = {
                            duration = 1400,
                            direction = "inside",
                        },
                    },
                },

                -- Window closing: window collapses into smoke.
                close = {
                    enabled = true,
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 600,

                    options = {
                        smoke = {
                            duration = 1600,
                            direction = "inside",
                        },
                    },
                },

                move = {
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 350,
                },

                resize = {
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 350,
                },

                -- ------------------------------------------------
                -- WINDOW DRAGGING / MOVEMENT
                -- ------------------------------------------------

                movement = {
                    enabled = true,

                    -- Do not apply smoke movement during cube turns.
                    -- Ordinary window dragging remains enabled.
                    workspace_movement = false,

                    options = {
                        smoke = {
                            -- How closely the smoke core follows the window.
                            drag_follow = 0.18,

                            -- Trailing smoke wake.
                            trail_length = 420,
                            trail_lifetime = 700,
                            trail_thickness = 0.95,

                            -- How quickly the smoke reforms after release.
                            reform = 0.55,
                            settle_speed = 1.15,

                            -- Compact, rounded moving smoke body.
                            mass = 0.68,
                            roundness = 0.65,
                        },

                        burn = {
                            smoke_density = 0.22,
                        },
                    },
                },
            },

            -- ------------------------------------------------
            -- WORKSPACE TRANSITIONS — 3D CUBE
            -- ------------------------------------------------

            workspace = {
                enabled = true,
                style = "cube",

                effect = "",
                effect_parameters = "{}",

                -- Zero selects the built-in cube transition.
                effect_duration = 0,

                options = {
                    cube = {
                        -- Solid cube: each workspace is an outer face.
                        variant = "solid",

                        -- Longer, smoother rotation.
                        duration = 1050,

                        curve = "rift_cube",

                        solid = {
                            -- Vertical tilt during the horizontal turn.
                            -- Positive values tip the workspace face upward.
                            cube_tilt = 8,

                            -- Subtle camera retreat at the midpoint.
                            zoom = 0.18,
                        },

                        -- Retained as documented defaults for the
                        -- alternative inside-out cube variant.
                        inside_out = {
                            cube_tilt = 0,
                            zoom = 0.45,
                        },
                    },
                },
            },
        },
    },
})
