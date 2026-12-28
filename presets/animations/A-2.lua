
-- GZML VISUAL TOOLS — QUANTUM RIFT
-- Hyprland 0.57+ / Hyprimate
--
-- Workspace note:
-- This uses Hyprimate's built-in cube. The built-in cube does not expose
-- independent pitch/yaw rotation or wallpaper gap-fill controls.

hl.config = {
    general = {
        gaps_in = 2,
        gaps_out = 4,
        border_size = 2,
    },

    decoration = {
        rounding = 12,

        shadow = {
            enabled = true,
            color = 0x883B168C,
            color_inactive = 0x443B168C,
            range = 18,
            render_power = 2,
            offset = { 0, 0 },
            scale = 1,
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

    animations = {
        enabled = true,

        -- Animation curves
        bezier = {
            rift_in =       { 0.16, 1.00, 0.30, 1.00 },
            rift_out =      { 0.70, 0.00, 0.84, 0.00 },
            ghost_in =      { 0.20, 0.80, 0.20, 1.00 },
            ghost_out =     { 0.40, 0.00, 0.80, 0.20 },
            rift_smooth =   { 0.45, 0.05, 0.55, 0.95 },
            rift_enter =    { 0.12, 0.90, 0.25, 1.00 },
            rift_exit =     { 0.55, 0.00, 0.85, 0.15 },
            rift_workspace ={ 0.22, 0.75, 0.25, 1.00 },
            ["rift-workspace"] = { 0.22, 0.75, 0.25, 1.00 },
            rift_focus =    { 0.25, 0.80, 0.25, 1.00 },
            ["rift-planet"] = { 0.35, 0.00, 0.20, 1.00 },
        },

        animation = {
            windows = {
                enabled = false,
            },
            windowsIn = {
                enabled = false,
            },
            windowsOut = {
                enabled = false,
            },
            windowsMove = {
                enabled = false,
            },
            fade = {
                enabled = false,
            },
            fadeIn = {
                enabled = false,
            },
            fadeOut = {
                enabled = false,
            },
            fadeSwitch = {
                enabled = false,
            },
            fadeShadow = {
                enabled = false,
            },
            layers = {
                enabled = false,
            },
            fadeLayers = {
                enabled = false,
            },
            fadePopups = {
                enabled = false,
            },
            workspaces = {
                enabled = false,
            },
            specialWorkspace = {
                enabled = true,
                style = "slidefadevert",
                direction = -50,
            },
        },
    },

    plugin = {
        hyprimate = {
            window = {
                enabled = true,
                during_workspace_switch = false,
                style = "smoke",

                smoke = {
                    strength = 0.85,
                    turbulence = 0.65,
                    trail = 0.65,
                    color = 0x00000000,
                    density = 1.0,
                    variation = 0.5,
                },

                burn = {
                    -- Preserve the burn effect configuration independently
                    -- from the smoke effect.
                },

                open = {
                    enabled = true,
                    effect = "",
                    parameters = "{}",
                    effect_duration = 600,

                    options = {
                        smoke = {
                            duration = 1400,
                            direction = "inside",
                        },
                    },
                },

                close = {
                    enabled = true,
                    effect = "",
                    parameters = "{}",
                    effect_duration = 600,

                    options = {
                        smoke = {
                            duration = 1600,
                            direction = "inside",
                        },
                    },
                },

                move = {
                    enabled = true,
                    effect = "",
                    effect_duration = 350,
                },

                resize = {
                    enabled = true,
                    effect = "",
                    effect_duration = 350,
                },

                movement = {
                    enabled = true,
                    workspace_movement = false,

                    smoke = {
                        drag_follow = 0.12,
                        trail_length = 360,
                        trail_lifetime = 650,
                        trail_thickness = 0.90,
                        reform = 0.55,
                        settle_speed = 1.20,
                        mass = 0.72,
                        roundness = 0.28,
                    },

                    burn = {
                        smoke_density = 0.22,
                    },
                },
            },

            workspace = {
                enabled = true,
                style = "cube",
                effect = "",
                effect_parameters = "{}",
                effect_duration = 1050,

                cube = {
                    variant = "solid",
                    curve = "rift-workspace",
                    duration = 1050,
                    cube_tilt = 8,
                    zoom = 0.18,
                },
            },
        },
    },
}
