--[[
    GZML VISUAL TOOLS
    TIDAL RIFT
    Hyprimate: Liquid
    Workspace: Rotation
    Hyprland blur: Water
]]

hl.curve("tidal_spring", {
    type = "spring",
    mass = 1,
    stiffness = 68,
    damping = 9,
})

hl.curve("tidal_decel", {
    type = "bezier",
    points = {
        { 0.16, 1.00 },
        { 0.30, 1.00 },
    },
})

hl.config({
    animations = {
        enabled = true,
    },

    decoration = {
        rounding = 14,
        active_opacity = 1.0,
        inactive_opacity = 0.94,

        wobble = {
            enabled = false,
        },

        blur = {
            enabled = true,
            variant = "water",
            size = 9,
            passes = 3,
            noise = 0.018,
            contrast = 1.05,
            brightness = 0.95,
            vibrancy = 0.28,
            ignore_opacity = true,
            new_optimizations = true,
            popups = true,
            special = true,

            water = {
                damping = 0.94,
                duration = 8.0,
                radius = 34,
                speed = 0.9,
                strength = 24,
            },
        },

        shadow = {
            enabled = true,
            range = 22,
            render_power = 4,
            color = 0xd9288cff,
            color_inactive = 0x66203050,
            offset = { 0, 5 },
            scale = 1.0,
        },

        glow = {
            enabled = true,
            color = 0x6630bfff,
            color_inactive = 0x22205080,
            range = 12,
            render_power = 3,
        },

        motion_blur = {
            enabled = true,
            samples = 8,
        },
    },
})

hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 6,
    spring = "tidal_spring",
    style = "popin 92%",
})

hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 6,
    spring = "tidal_spring",
    style = "popin 92%",
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 5,
    bezier = "tidal_decel",
    style = "popin 92%",
})

hl.animation({
    leaf = "windowsMove",
    enabled = true,
    speed = 5,
    spring = "tidal_spring",
})

hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 5,
    spring = "tidal_spring",
    style = "fade",
})

hl.animation({
    leaf = "layersIn",
    enabled = true,
    speed = 5,
    spring = "tidal_spring",
    style = "fade",
})

hl.animation({
    leaf = "layersOut",
    enabled = true,
    speed = 4,
    bezier = "tidal_decel",
    style = "fade",
})

hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 5,
    bezier = "tidal_decel",
})

hl.animation({
    leaf = "fadeSwitch",
    enabled = true,
    speed = 4,
    bezier = "tidal_decel",
})

hl.animation({
    leaf = "fadeShadow",
    enabled = true,
    speed = 5,
    bezier = "tidal_decel",
})

hl.animation({
    leaf = "fadeGlow",
    enabled = true,
    speed = 5,
    bezier = "tidal_decel",
})

hl.animation({
    leaf = "fadeDim",
    enabled = true,
    speed = 4,
    bezier = "tidal_decel",
})

hl.animation({
    leaf = "fadePopups",
    enabled = true,
    speed = 4,
    bezier = "tidal_decel",
})

hl.animation({
    leaf = "border",
    enabled = true,
    speed = 5,
    bezier = "tidal_decel",
})

hl.animation({
    leaf = "borderangle",
    enabled = true,
    speed = 8,
    bezier = "tidal_decel",
    style = "once",
})

hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 7,
    bezier = "tidal_decel",
    style = "slidefade 18%",
})

hl.animation({
    leaf = "specialWorkspace",
    enabled = true,
    speed = 5,
    bezier = "tidal_decel",
    style = "slidefade 12%",
})

hl.config({
    plugin = {
        ["hyprimate"] = {
            window = {
                enabled = true,
                during_workspace_switch = false,
                style = "liquid",

                options = {
                    liquid = {
                        strength = 0.9,
                        viscosity = 0.82,
                        elasticity = 0.72,
                        momentum = 0.65,
                        variation = 0.35,
                        color = 0xff000000,
                        default_animation_edge = "bottom",
                        edge_bounds = "screen",
                        emerge_drag = 0.65,
                        side = "auto",
                        splash = true,
                    },
                },

                open = {
                    enabled = true,
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 600,
                },

                close = {
                    enabled = true,
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 600,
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
                    workspace_movement = true,
                },
            },

            workspace = {
                enabled = true,
                style = "rotation",
                effect = "",
                effect_parameters = "{}",
                effect_duration = 600,

                options = {
                    rotation = {
                        duration = 700,
                        curve = "tidal_decel",
                        gap_fill_style = "wallpaper",
                        gap_fill_color = 0xff000000,
                        gap_fill_blur = 12,
                        keep_overlays_static = false,
                    },
                },
            },

            wallpaper = {
                effect = "",
                effect_parameters = "{}",
                effect_duration = 0,
                source_namespace = "",
            },
        },
    },
})