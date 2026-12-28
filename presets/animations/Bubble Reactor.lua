-- =========================================
-- BUBBLE REACTOR
-- Microbubble formation and soap-film motion
-- =========================================

hl.config({
    animations = { enabled = true },

    general = {
        gaps_in = 4,
        gaps_out = 8,
        border_size = 0,
        resize_on_border = true,
        allow_tearing = false,
    },

    decoration = {
        rounding = 20,
        active_opacity = 0.98,
        inactive_opacity = 0.88,
        wobble = { enabled = false },
    },

    plugin = {
        hyprimate = {
            window = {
                enabled = true,
                style = "bubble",
                during_workspace_switch = false,

                options = {
                    bubble = {
                        strength = 0.88,
                        microbubbles = 0.85,
                        trail = 0.82,
                        shape = "pillow",
                        roundness = 0.92,
                        shape_speed = 850,
                        transparency = 0.78,
                    },
                },

                open = {
                    enabled = true,
                    options = {
                        bubble = {
                            duration = 1250,
                            count = 160,
                            birth_rate = 1.15,
                            size_variation = 0.78,
                            growth_variation = 0.72,
                            interaction = 1.0,
                            damping = 0.92,
                            buoyancy = 1.15,
                            linger = 0.68,
                        },
                    },
                },

                close = {
                    enabled = true,
                    options = {
                        bubble = {
                            duration = 520,
                        },
                    },
                },

                movement = {
                    enabled = true,
                    workspace_movement = true,
                },
            },
        },
    },
})

-- =========================================
-- NATIVE CURVES
-- =========================================

hl.curve("bubble_inflate", {
    type = "bezier",
    points = {
        { 0.16, 1.10 },
        { 0.28, 1.0 },
    },
})

hl.curve("bubble_pop", {
    type = "bezier",
    points = {
        { 0.60, 0.0 },
        { 0.95, 0.15 },
    },
})

hl.curve("bubble_float", {
    type = "bezier",
    points = {
        { 0.30, 0.0 },
        { 0.20, 1.0 },
    },
})

hl.curve("bubble_settle", {
    type = "bezier",
    points = {
        { 0.20, 0.85 },
        { 0.25, 1.0 },
    },
})

hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 8,
    bezier = "bubble_float",
    style = "slide",
})

hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 9,
    bezier = "bubble_inflate",
    style = "popin 72%",
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 5,
    bezier = "bubble_pop",
    style = "popin 90%",
})

hl.animation({
    leaf = "windowsMove",
    enabled = true,
    speed = 8,
    bezier = "bubble_settle",
    style = "slide",
})
hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 7,
    bezier = "bubble_settle",
})

hl.animation({
    leaf = "fadeIn",
    enabled = true,
    speed = 8,
    bezier = "bubble_inflate",
})

hl.animation({
    leaf = "fadeOut",
    enabled = true,
    speed = 5,
    bezier = "bubble_pop",
})

hl.animation({
    leaf = "fadeSwitch",
    enabled = true,
    speed = 7,
    bezier = "bubble_float",
})

hl.animation({
    leaf = "fadeShadow",
    enabled = true,
    speed = 7,
    bezier = "bubble_settle",
})

hl.animation({
    leaf = "fadeDim",
    enabled = true,
    speed = 7,
    bezier = "bubble_settle",
})

-- =========================================
-- LAYERS
-- =========================================

hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 7,
    bezier = "bubble_float",
    style = "slide",
})

hl.animation({
    leaf = "layersIn",
    enabled = true,
    speed = 8,
    bezier = "bubble_inflate",
    style = "fade",
})

hl.animation({
    leaf = "layersOut",
    enabled = true,
    speed = 5,
    bezier = "bubble_pop",
    style = "fade",
})

-- =========================================
-- WORKSPACES
-- =========================================

hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 8,
    bezier = "bubble_float",
    style = "slidefade",
})

hl.animation({
    leaf = "workspacesIn",
    enabled = true,
    speed = 9,
    bezier = "bubble_inflate",
    style = "slidefade",
})

hl.animation({
    leaf = "workspacesOut",
    enabled = true,
    speed = 7,
    bezier = "bubble_pop",
    style = "slidefade",
})

hl.animation({
    leaf = "specialWorkspace",
    enabled = true,
    speed = 8,
    bezier = "bubble_settle",
    style = "slidefadevert",
})
