-- ============================================================
-- GZML VISUAL TOOLS — QUANTUM RIFT  (Smoke + Cube)
-- Hyprland 0.57+ / Hyprimate
-- Smoke windows · 3D cube workspace turns
-- ============================================================

hl.config({

    general = {
        gaps_in  = 2,
        gaps_out = 4,
        border_size = 2,
    },

    decoration = {
        rounding = 12,

        wobble = {
            enabled = false,   -- required with Hyprimate
        },

        shadow = {
            enabled        = true,
            color          = 0x883B168C,
            color_inactive = 0x443B168C,
            range          = 18,
            render_power   = 2,
            offset         = { 0, 0 },
            scale          = 1.0,
        },

        blur = {
            enabled           = true,
            variant           = "prism",
            size              = 2,
            passes            = 1,
            brightness        = 1.0,
            contrast          = 0.95,
            vibrancy          = 0.12,
            noise             = 0.006,
            ignore_opacity    = true,
            new_optimizations = true,
            xray              = false,
            special           = false,
            popups            = false,

            glass = {
                size       = 52,
                refraction = 4,
                roughness  = 0.92,
            },
        },
    },

    animations = {
        enabled = true,

        bezier = {
            { "rift_in",     0.16, 1.00, 0.30, 1.00 },
            { "rift_out",    0.55, 0.00, 0.85, 0.35 },
            { "rift_smooth", 0.22, 1.00, 0.36, 1.00 },
            { "rift_enter",  0.10, 0.90, 0.20, 1.00 },
            { "rift_exit",   0.50, 0.00, 0.90, 0.20 },
            { "rift_cube",   0.20, 0.70, 0.25, 1.00 },  -- cube camera
            { "rift_focus",  0.20, 0.00, 0.25, 1.00 },
        },

        animation = {
            { "windows",     true,  7, "rift_smooth", "slide" },
            { "windowsIn",   true,  7, "rift_enter",  "popin 88%" },
            { "windowsOut",  true,  7, "rift_exit",   "gnomed" },
            { "windowsMove", false },   -- smoke owns movement

            { "fade",        true,  6, "rift_smooth" },
            { "fadeIn",      true,  6, "rift_enter" },
            { "fadeOut",     true,  6, "rift_exit" },
            { "fadeSwitch",  true,  6, "rift_smooth" },
            { "fadeShadow",  true,  6, "rift_smooth" },

            { "layers",      true,  7, "rift_smooth", "slide" },
            { "fadeLayers",  true,  6, "rift_smooth" },
            { "fadePopups",  true,  6, "rift_smooth" },

            { "workspaces",  false },   -- cube handles this

            { "specialWorkspace", true, 10, "rift_smooth", "slidefadevert -40%" },
        },
    },

    plugin = {
        hyprimate = {

            -- ================================================
            -- WINDOWS — smoke (kept + tightened)
            -- ================================================
            window = {
                enabled = true,
                during_workspace_switch = false,
                style   = "smoke",

                options = {
                    smoke = {
                        strength    = 0.88,
                        turbulence  = 0.70,
                        trail       = 0.72,
                        color       = 0x00000000,   -- pure content-coloured smoke
                        density     = 1.0,
                        variation   = 0.55,
                    },
                },

                open = {
                    enabled = true,
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 600,

                    options = {
                        smoke = {
                            duration  = 1300,
                            direction = "inside",
                        },
                    },
                },

                close = {
                    enabled = true,
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 600,

                    options = {
                        smoke = {
                            duration  = 1500,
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

                movement = {
                    enabled = true,
                    workspace_movement = false,

                    options = {
                        smoke = {
                            drag_follow     = 0.14,
                            trail_length    = 380,
                            trail_lifetime  = 700,
                            trail_thickness = 0.92,
                            reform          = 0.58,
                            settle_speed    = 1.15,
                            mass            = 0.70,
                            roundness       = 0.30,
                        },
                    },
                },
            },

            -- ================================================
            -- WORKSPACE — cube (3D directional rotations)
            -- ================================================
            workspace = {
                enabled = true,
                style   = "cube",
                effect  = "",
                effect_parameters = "{}",
                effect_duration = 0,

                options = {
                    cube = {
                        -- solid = outer faces of a cube (classic 3D flip)
                        -- inside_out = camera inside a room (more immersive)
                        variant  = "solid",
                        duration = 720,
                        curve    = "rift_cube",

                        solid = {
                            cube_tilt = 12,   -- mid-turn tip (°). try 8–18
                            zoom      = 0.38, -- camera pull-back at peak of turn
                        },

                        inside_out = {
                            cube_tilt = 10,
                            zoom      = 0.55, -- stronger pull when you're "inside"
                        },
                    },
                },
            },
        },
    },
})