--[[
    GZML VISUAL TOOLS
    MOLTEN VEIL
    Hyprimate: Cloth
    Workspace: Lava / Pahoehoe
    Hyprland blur: Aurora
]]

hl.curve("veil_spring", {
    type = "spring",
    mass = 1,
    stiffness = 54,
    damping = 8,
})

hl.curve("veil_decel", {
    type = "bezier",
    points = {
        { 0.20, 1.00 },
        { 0.35, 1.00 },
    },
})

hl.config({
    animations = {
        enabled = true,
    },

    decoration = {
        rounding = 11,
        active_opacity = 1.0,
        inactive_opacity = 0.92,

        wobble = {
            enabled = false,
        },

        blur = {
            enabled = true,
            variant = "aurora",
            size = 10,
            passes = 3,
            noise = 0.025,
            contrast = 1.08,
            brightness = 0.92,
            vibrancy = 0.38,
            ignore_opacity = true,
            new_optimizations = true,
            popups = true,
            special = true,

            aurora = {
                color1 = 0x55f0a0ff,
                intensity = 0.55,
                speed = 1.2,
            },
        },

        shadow = {
            enabled = true,
            range = 25,
            render_power = 3,
            color = 0xcc6b3218,
            color_inactive = 0x55402018,
            offset = { 0, 7 },
            scale = 1.0,
        },

        glow = {
            enabled = true,
            color = 0x66ff7b35,
            color_inactive = 0x222b1520,
            range = 15,
            render_power = 3,
        },

        motion_blur = {
            enabled = true,
            samples = 10,
        },
    },
})

hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 7,
    spring = "veil_spring",
    style = "slide",
})

hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 7,
    spring = "veil_spring",
    style = "slide bottom",
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 6,
    bezier = "veil_decel",
    style = "slide top",
})

hl.animation({
    leaf = "windowsMove",
    enabled = true,
    speed = 6,
    spring = "veil_spring",
})

hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 6,
    spring = "veil_spring",
    style = "slide",
})

hl.animation({
    leaf = "layersIn",
    enabled = true,
    speed = 6,
    spring = "veil_spring",
    style = "slide bottom",
})

hl.animation({
    leaf = "layersOut",
    enabled = true,
    speed = 5,
    bezier = "veil_decel",
    style = "slide top",
})

hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 5,
    bezier = "veil_decel",
})

hl.animation({
    leaf = "fadeSwitch",
    enabled = true,
    speed = 5,
    bezier = "veil_decel",
})

hl.animation({
    leaf = "fadeShadow",
    enabled = true,
    speed = 5,
    bezier = "veil_decel",
})

hl.animation({
    leaf = "fadeGlow",
    enabled = true,
    speed = 5,
    bezier = "veil_decel",
})

hl.animation({
    leaf = "fadeDim",
    enabled = true,
    speed = 5,
    bezier = "veil_decel",
})

hl.animation({
    leaf = "fadePopups",
    enabled = true,
    speed = 5,
    bezier = "veil_decel",
})

hl.animation({
    leaf = "border",
    enabled = true,
    speed = 6,
    bezier = "veil_decel",
})

hl.animation({
    leaf = "borderangle",
    enabled = true,
    speed = 10,
    bezier = "veil_decel",
    style = "once",
})

hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 7,
    spring = "veil_spring",
    style = "fade",
})

hl.animation({
    leaf = "specialWorkspace",
    enabled = true,
    speed = 6,
    bezier = "veil_decel",
    style = "slidefadevert 15%",
})

hl.config({
    plugin = {
        ["hyprimate"] = {
            window = {
                enabled = true,
                during_workspace_switch = false,
                style = "cloth",

                options = {
                    cloth = {
                        strength = 0.85,
                        springiness = 0.65,
                        gravity = 0.8,
                        flutter = 0.72,
                        shading = 0.85,
                        shine = 0.4,
                        variation = 0.4,
                        default_animation_edge = "bottom",
                        edge_bounds = "screen",
                        side = "auto",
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
                style = "lava",
                effect = "",
                effect_parameters = "{}",
                effect_duration = 600,

                options = {
                    lava = {
                        variant = "pahoehoe",
                        window_behavior = "melt_with_workspace",

                        viscosity = 0.72,
                        cooling_rate = 0.55,
                        crust_amount = 0.48,
                        glow_intensity = 0.82,
                        detail_preservation = 0.7,
                        trail_smear = 0.55,
                        edge_drip = 0.3,
                        ash_amount = 0.12,

                        pahoehoe = {
                            rope_strength = 0.85,
                            fold_scale = 0.65,
                            ripple_speed = 0.55,
                            surface_roll = 0.8,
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