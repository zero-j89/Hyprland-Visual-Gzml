-- GZML VISUAL TOOLS
-- EMBERWAKE
-- Hyprimate: Burn
-- Workspace: Cube

hl.curve("ember_decel", {
    type = "bezier",
    points = {
        { 0.18, 1.00 },
        { 0.32, 1.00 },
    },
})

hl.config({
    animations = {
        enabled = true,
    },

    decoration = {
        rounding = 12,
        active_opacity = 1.0,
        inactive_opacity = 0.94,

        wobble = {
            enabled = false,
        },

        blur = {
            enabled = true,
            variant = "acrylic",
            size = 8,
            passes = 3,
            noise = 0.012,
            contrast = 1.04,
            brightness = 0.96,
            vibrancy = 0.22,
            ignore_opacity = true,
            new_optimizations = true,
            popups = true,
            special = true,

            acrylic = {
                aberration = 0.035,
                bulb = 42,
                clarity = 0.84,
                refraction = 19,
                tint = 0x18ff8a35,
            },
        },

        shadow = {
            enabled = true,
            range = 20,
            render_power = 4,
            color = 0xccd45b25,
            color_inactive = 0x552b180e,
            offset = { 0, 5 },
            scale = 1.0,
        },

        glow = {
            enabled = true,
            color = 0x99ff7135,
            color_inactive = 0x223d2010,
            range = 10,
            render_power = 3,
        },

        motion_blur = {
            enabled = true,
            samples = 7,
        },
    },
})

-- Window opening
hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 6,
    bezier = "ember_decel",
    style = "popin",
})

hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 6,
    bezier = "ember_decel",
    style = "popin",
})

-- Window closing
hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 5,
    bezier = "ember_decel",
    style = "popin",
})

-- Live movement and resizing
hl.animation({
    leaf = "windowsMove",
    enabled = true,
    speed = 5,
    bezier = "ember_decel",
})

-- Layers
hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 5,
    bezier = "ember_decel",
    style = "fade",
})

hl.animation({
    leaf = "layersIn",
    enabled = true,
    speed = 5,
    bezier = "ember_decel",
    style = "fade",
})

hl.animation({
    leaf = "layersOut",
    enabled = true,
    speed = 4,
    bezier = "ember_decel",
    style = "fade",
})

-- Fades
hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 5,
    bezier = "ember_decel",
})

hl.animation({
    leaf = "fadeIn",
    enabled = true,
    speed = 5,
    bezier = "ember_decel",
})

hl.animation({
    leaf = "fadeOut",
    enabled = true,
    speed = 5,
    bezier = "ember_decel",
})

hl.animation({
    leaf = "fadeSwitch",
    enabled = true,
    speed = 4,
    bezier = "ember_decel",
})

hl.animation({
    leaf = "fadeShadow",
    enabled = true,
    speed = 4,
    bezier = "ember_decel",
})

hl.animation({
    leaf = "fadeGlow",
    enabled = true,
    speed = 4,
    bezier = "ember_decel",
})

hl.animation({
    leaf = "fadeDim",
    enabled = true,
    speed = 4,
    bezier = "ember_decel",
})

hl.animation({
    leaf = "fadePopups",
    enabled = true,
    speed = 4,
    bezier = "ember_decel",
})

-- Borders
hl.animation({
    leaf = "border",
    enabled = true,
    speed = 5,
    bezier = "ember_decel",
})

hl.animation({
    leaf = "borderangle",
    enabled = true,
    speed = 7,
    bezier = "ember_decel",
    style = "once",
})

-- Workspaces
hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 6,
    bezier = "ember_decel",
    style = "slidefade",
})

hl.animation({
    leaf = "specialWorkspace",
    enabled = true,
    speed = 5,
    bezier = "ember_decel",
    style = "slidefade 12%",
})

-- Hyprimate
hl.config({
    plugin = {
        ["hyprimate"] = {
            window = {
                enabled = true,
                during_workspace_switch = false,
                style = "burn",

                options = {
                    burn = {
                        variation = 0.72,
                        fragment_density = 0.52,
                        ember_density = 0.68,
                        wind_direction = 270,
                        wind_strength = 65,
                        gravity_strength = 340,
                        scorch_lifetime = 1.2,
                        healing_duration = 1.6,
                    },
                },

                open = {
                    enabled = true,
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 600,

                    options = {
                        burn = {
                            duration = 1050,
                        },
                    },
                },

                close = {
                    enabled = true,
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 600,

                    options = {
                        burn = {
                            duration = 1350,
                            closing_style = "curl",
                            debris_direction = "natural",
                            curl_intensity = 0.85,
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
                    workspace_movement = true,

                    options = {
                        burn = {
                            smoke_density = 0.16,
                        },
                    },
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
                        curve = "ember_decel",

                        solid = {
                            cube_tilt = 3,
                            zoom = 0.3,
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