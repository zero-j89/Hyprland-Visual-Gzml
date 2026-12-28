--[[
    GZML VISUAL TOOLS
    SINGULARITY
    Hyprimate: Swarm
    Workspace: Cube
    Hyprland blur: Drops
]]

hl.curve("singularity_spring", {
    type = "spring",
    mass = 1,
    stiffness = 72,
    damping = 11,
})

hl.curve("singularity_decel", {
    type = "bezier",
    points = {
        { 0.12, 1.00 },
        { 0.25, 1.00 },
    },
})

hl.config({
    animations = {
        enabled = true,
    },

    decoration = {
        rounding = 13,
        active_opacity = 1.0,
        inactive_opacity = 0.95,

        wobble = {
            enabled = false,
        },

        blur = {
            enabled = true,
            variant = "drops",
            size = 8,
            passes = 3,
            noise = 0.02,
            contrast = 1.1,
            brightness = 0.95,
            vibrancy = 0.3,
            ignore_opacity = true,
            new_optimizations = true,
            popups = true,
            special = true,

            drops = {
                speed = 2.2,
            },

            glass = {
                refraction = 12,
                roughness = 0.7,
                size = 52,
            },
        },

        shadow = {
            enabled = true,
            range = 24,
            render_power = 4,
            color = 0xd94b38ff,
            color_inactive = 0x55302060,
            offset = { 0, 6 },
            scale = 1.0,
        },

        glow = {
            enabled = true,
            color = 0x775d45ff,
            color_inactive = 0x222b2055,
            range = 16,
            render_power = 4,
        },

        motion_blur = {
            enabled = true,
            samples = 12,
        },
    },
})

hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 6,
    spring = "singularity_spring",
    style = "popin 88%",
})

hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 7,
    spring = "singularity_spring",
    style = "popin 88%",
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 6,
    bezier = "singularity_decel",
    style = "popin 88%",
})

hl.animation({
    leaf = "windowsMove",
    enabled = true,
    speed = 5,
    spring = "singularity_spring",
})

hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 5,
    spring = "singularity_spring",
    style = "popin",
})

hl.animation({
    leaf = "layersIn",
    enabled = true,
    speed = 5,
    spring = "singularity_spring",
    style = "popin",
})

hl.animation({
    leaf = "layersOut",
    enabled = true,
    speed = 5,
    bezier = "singularity_decel",
    style = "fade",
})

hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 5,
    bezier = "singularity_decel",
})

hl.animation({
    leaf = "fadeSwitch",
    enabled = true,
    speed = 4,
    bezier = "singularity_decel",
})

hl.animation({
    leaf = "fadeShadow",
    enabled = true,
    speed = 5,
    bezier = "singularity_decel",
})

hl.animation({
    leaf = "fadeGlow",
    enabled = true,
    speed = 5,
    bezier = "singularity_decel",
})

hl.animation({
    leaf = "fadeDim",
    enabled = true,
    speed = 4,
    bezier = "singularity_decel",
})

hl.animation({
    leaf = "fadePopups",
    enabled = true,
    speed = 4,
    bezier = "singularity_decel",
})

hl.animation({
    leaf = "border",
    enabled = true,
    speed = 5,
    bezier = "singularity_decel",
})

hl.animation({
    leaf = "borderangle",
    enabled = true,
    speed = 9,
    bezier = "singularity_decel",
    style = "once",
})

hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 7,
    spring = "singularity_spring",
    style = "slidefade",
})

hl.animation({
    leaf = "specialWorkspace",
    enabled = true,
    speed = 5,
    bezier = "singularity_decel",
    style = "slidefade 15%",
})

hl.config({
    plugin = {
        ["hyprimate"] = {
            window = {
                enabled = true,
                during_workspace_switch = false,
                style = "swarm",

                options = {
                    swarm = {
                        lone_window_sides = "all",
                        sprite = "spider",
                        count = 300,
                        speed = 1700,
                        stagger = 0.8,
                        cohesion = 0.68,
                        separation = 0.62,
                        agility = 0.72,
                        settling = 0.55,
                        wander = 0.35,
                        variation = 0.55,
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
                style = "cube",
                effect = "",
                effect_parameters = "{}",
                effect_duration = 600,

                options = {
                    cube = {
                        variant = "solid",
                        duration = 700,
                        curve = "singularity_decel",

                        solid = {
                            cube_tilt = 8,
                            zoom = 0.35,
                        },

                        inside_out = {
                            cube_tilt = 0,
                            zoom = 0.45,
                        },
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