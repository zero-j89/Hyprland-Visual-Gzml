
-- ============================================================
-- QUANTUM RIFT
-- Hyprland 0.57+ / GZML Visual Tools / Hyprimate
-- ============================================================

hl.config({
    general = {
        gaps_in = 2,
        gaps_out = 4,
        border_size = 2,
    },

    animations = {
        enabled = true,
    },

    decoration = {
        rounding = 12,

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

    plugin = {
        hyprimate = {
            window = {
                enabled = true,
                style = "cloth",
                during_workspace_switch = false,

                options = {
                    cloth = {
                        duration = 1000,
                        shading = 0.85,
                        shine = 0.35,
                        variation = 0.65,
                        default_animation_edge = "bottom",
                        edge_bounds = "screen",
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
                    options = {
                        cloth = {
                            duration = 1100,
                            side = "auto",
                        },
                    },
                },

                movement = {
                    enabled = true,
                    workspace_movement = false,

                    options = {
                        cloth = {
                            shading = 0.85,
                            shine = 0.35,
                            variation = 0.65,
                        },
                    },
                },
            },

            workspace = {
                enabled = true,
                style = "rotation",

                effect = "",
                effect_parameters = "{}",
                effect_duration = 0,

                options = {
                    rotation = {
                        duration = 1300,
                        curve = "rift-workspace",

                        gap_fill_style = "morph",
                        gap_fill_color = 0xFF080B18,
                        gap_fill_blur = 0,

                        keep_overlays_static = true,
                    },
                },
            },
        },
    },
})

-- ============================================================
-- QUANTUM RIFT CURVES
-- ============================================================

hl.curve("rift_in", {
    type = "bezier",
    points = {
        { 0.16, 1.0 },
        { 0.30, 1.0 },
    },
})

hl.curve("rift_out", {
    type = "bezier",
    points = {
        { 0.55, 0.0 },
        { 0.85, 0.35 },
    },
})

hl.curve("ghost_in", {
    type = "bezier",
    points = {
        { 0.12, 0.85 },
        { 0.20, 1.0 },
    },
})

hl.curve("ghost_out", {
    type = "bezier",
    points = {
        { 0.40, 0.0 },
        { 0.80, 0.20 },
    },
})

hl.curve("rift_smooth", {
    type = "bezier",
    points = {
        { 0.22, 1.0 },
        { 0.36, 1.0 },
    },
})

hl.curve("rift_enter", {
    type = "bezier",
    points = {
        { 0.10, 0.90 },
        { 0.20, 1.0 },
    },
})

hl.curve("rift_exit", {
    type = "bezier",
    points = {
        { 0.50, 0.0 },
        { 0.90, 0.20 },
    },
})

hl.curve("rift_workspace", {
    type = "bezier",
    points = {
        { 0.18, 0.90 },
        { 0.25, 1.0 },
    },
})

hl.curve("rift-workspace", {
    type = "bezier",
    points = {
        { 0.18, 0.90 },
        { 0.25, 1.0 },
    },
})

hl.curve("rift_focus", {
    type = "bezier",
    points = {
        { 0.20, 0.0 },
        { 0.25, 1.0 },
    },
})

-- ============================================================
-- NATIVE WINDOW ANIMATIONS
-- ============================================================

hl.animation({
    leaf = "global",
    enabled = true,
    speed = 7,
    bezier = "rift_smooth",
})

hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 7,
    bezier = "rift_smooth",
    style = "slide",
})

hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 7,
    bezier = "rift_enter",
    style = "popin 88%",
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 7,
    bezier = "rift_exit",
    style = "gnomed",
})

hl.animation({
    leaf = "windowsMove",
    enabled = true,
    speed = 7,
    bezier = "rift_smooth",
    style = "slide",
})

-- ============================================================
-- FADES
-- ============================================================

hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 7,
    bezier = "rift_smooth",
})

hl.animation({
    leaf = "fadeIn",
    enabled = true,
    speed = 7,
    bezier = "rift_enter",
})

hl.animation({
    leaf = "fadeOut",
    enabled = true,
    speed = 7,
    bezier = "rift_exit",
})

hl.animation({
    leaf = "fadeSwitch",
    enabled = true,
    speed = 7,
    bezier = "rift_smooth",
})

hl.animation({
    leaf = "fadeShadow",
    enabled = true,
    speed = 7,
    bezier = "rift_smooth",
})

-- ============================================================
-- LAYERS / POPUPS
-- ============================================================

hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 7,
    bezier = "rift_smooth",
    style = "fade",
})

hl.animation({
    leaf = "fadePopups",
    enabled = true,
    speed = 7,
    bezier = "rift_smooth",
})

-- ============================================================
-- WORKSPACES
-- Hyprimate Rotation owns the workspace transition.
-- ============================================================

hl.animation({
    leaf = "workspaces",
    enabled = false,
})

hl.animation({
    leaf = "specialWorkspace",
    enabled = true,
    speed = 11,
    bezier = "rift_workspace",
    style = "slidefadevert -50%",
})
