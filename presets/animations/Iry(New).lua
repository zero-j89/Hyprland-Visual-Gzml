-- GZML VISUAL TOOLS
-- IRIDESCENT
-- Hyprimate: Bubble
-- Workspace: Planet Hop

hl.curve("iridescent_decel", {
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
        inactive_opacity = 0.95,

        wobble = {
            enabled = false,
        },

        blur = {
            enabled = true,
            variant = "water",
            size = 8,
            passes = 3,
            noise = 0.014,
            contrast = 1.02,
            brightness = 0.97,
            vibrancy = 0.3,
            ignore_opacity = true,
            new_optimizations = true,
            popups = true,
            special = true,

            water = {
                damping = 0.94,
                duration = 8.0,
                radius = 28,
                speed = 0.8,
                strength = 20,
            },
        },

        shadow = {
            enabled = true,
            range = 19,
            render_power = 4,
            color = 0xcc6154c9,
            color_inactive = 0x55302b55,
            offset = { 0, 5 },
            scale = 1.0,
        },

        glow = {
            enabled = true,
            color = 0x886f72ff,
            color_inactive = 0x222f3e77,
            range = 11,
            render_power = 3,
        },

        motion_blur = {
            enabled = true,
            samples = 7,
        },
    },
})

-- Window animations
hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 6,
    bezier = "iridescent_decel",
    style = "popin",
})

hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 6,
    bezier = "iridescent_decel",
    style = "popin",
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 5,
    bezier = "iridescent_decel",
    style = "popin",
})

hl.animation({
    leaf = "windowsMove",
    enabled = true,
    speed = 5,
    bezier = "iridescent_decel",
})

-- Layers
hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 5,
    bezier = "iridescent_decel",
    style = "fade",
})

hl.animation({
    leaf = "layersIn",
    enabled = true,
    speed = 5,
    bezier = "iridescent_decel",
    style = "fade",
})

hl.animation({
    leaf = "layersOut",
    enabled = true,
    speed = 5,
    bezier = "iridescent_decel",
    style = "fade",
})

-- Fades
hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 5,
    bezier = "iridescent_decel",
})

hl.animation({
    leaf = "fadeIn",
    enabled = true,
    speed = 5,
    bezier = "iridescent_decel",
})

hl.animation({
    leaf = "fadeOut",
    enabled = true,
    speed = 5,
    bezier = "iridescent_decel",
})

hl.animation({
    leaf = "fadeSwitch",
    enabled = true,
    speed = 4,
    bezier = "iridescent_decel",
})

hl.animation({
    leaf = "fadeShadow",
    enabled = true,
    speed = 4,
    bezier = "iridescent_decel",
})

hl.animation({
    leaf = "fadeGlow",
    enabled = true,
    speed = 4,
    bezier = "iridescent_decel",
})

hl.animation({
    leaf = "fadeDim",
    enabled = true,
    speed = 4,
    bezier = "iridescent_decel",
})

hl.animation({
    leaf = "fadePopups",
    enabled = true,
    speed = 4,
    bezier = "iridescent_decel",
})

-- Borders
hl.animation({
    leaf = "border",
    enabled = true,
    speed = 5,
    bezier = "iridescent_decel",
})

hl.animation({
    leaf = "borderangle",
    enabled = true,
    speed = 7,
    bezier = "iridescent_decel",
    style = "once",
})

-- Workspace and special workspace
hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 6,
    bezier = "iridescent_decel",
    style = "slidefade",
})

hl.animation({
    leaf = "specialWorkspace",
    enabled = true,
    speed = 5,
    bezier = "iridescent_decel",
    style = "slidefade 10%",
})

-- Hyprimate
hl.config({
    plugin = {
        ["hyprimate"] = {
            window = {
                enabled = true,
                during_workspace_switch = false,
                style = "bubble",

                options = {
                    bubble = {
                        strength = 0.72,
                        microbubbles = 0.38,
                        trail = 0.28,
                        shape = "pillow",
                        roundness = 0.85,
                        shape_speed = 1150,
                        transparency = 0.82,
                    },
                },

                open = {
                    enabled = true,
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 600,

                    options = {
                        bubble = {
                            duration = 1000,
                            count = 125,
                            birth_rate = 0.85,
                            size_variation = 0.65,
                            growth_variation = 0.5,
                            interaction = 0.8,
                            damping = 1,
                            buoyancy = 0.9,
                            linger = 0.4,
                        },
                    },
                },

                close = {
                    enabled = true,
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 600,

                    options = {
                        bubble = {
                            duration = 480,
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
                },
            },

            workspace = {
                enabled = true,
                style = "planet_hop",
                effect = "",
                effect_parameters = "{}",
                effect_duration = 600,

                options = {
                    planet_hop = {
                        window_mode = "surface",
                        overlay_mode = "fade",
                        planet_layout = "focused",

                        duration = 850,
                        curve = "iridescent_decel",

                        live_boundary = 0.22,
                        sampling_quality = 2,

                        planet_size = 1,
                        planet_separation = 4,

                        planet_coverage = 0.72,
                        indirect_brightness = 0.2,

                        elevation = 0.18,
                        fade = 0.18,

                        rotation_enabled = true,
                        rotation_limit = 0.3,

                        stars_enabled = true,
                        star_density = 0.35,
                        star_parallax = 0.8,

                        atmosphere_enabled = true,
                        atmosphere_intensity = 0.35,
                        atmosphere_thickness = 0.035,

                        lighting_enabled = true,
                        light_direction_x = -0.6,
                        light_direction_y = -0.3,
                        light_direction_z = 1,

                        night_brightness = 0.45,

                        clouds_enabled = true,
                        cloud_coverage = 0.38,
                        cloud_opacity = 0.16,
                        cloud_speed = 0.025,

                        depth_enabled = true,
                        depth_strength = 0.018,
                        depth_source = "",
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