-- =========================================
-- TESSERACT
-- Dimensional Window Construction
-- =========================================

hl.config({
    animations = {
        enabled = true,
    },

    general = {
        gaps_in = 3,
        gaps_out = 7,
        border_size = 2,
        resize_on_border = true,
        allow_tearing = false,
    },

    decoration = {
        rounding = 14,
        active_opacity = 0.98,
        inactive_opacity = 0.90,

        wobble = {
            enabled = false,
        },
    },

    plugin = {
        hyprimate = {
            window = {
                enabled = true,
                style = "construction",
                during_workspace_switch = false,

                options = {
                    construction = {
                        duration = 760,
                        worker_size = 1.25,
                    },
                },

                open = {
                    enabled = true,
                },

                close = {
                    enabled = true,
                },

                movement = {
                    enabled = true,
                    workspace_movement = true,
                },
            },

            workspace = {
                enabled = true,
                style = "cube",

                options = {
                    cube = {
                        variant = "inside_out",
                        duration = 760,
                        curve = "tesseract_cube",

                        inside_out = {
                            cube_tilt = 8,
                            zoom = 0.48,
                        },
                    },
                },
            },
        },
    },
})

-- =========================================
-- NATIVE CURVES
-- =========================================

hl.curve("tesseract_in", {
    type = "bezier",
    points = {
        { 0.16, 1.0 },
        { 0.30, 1.0 },
    },
})

hl.curve("tesseract_out", {
    type = "bezier",
    points = {
        { 0.60, 0.0 },
        { 0.85, 0.15 },
    },
})

hl.curve("tesseract_motion", {
    type = "bezier",
    points = {
        { 0.18, 0.85 },
        { 0.25, 1.0 },
    },
})

hl.curve("tesseract_settle", {
    type = "spring",
    mass = 1.0,
    stiffness = 100,
    dampening = 18,
})

hl.curve("tesseract_cube", {
    type = "bezier",
    points = {
        { 0.22, 0.0 },
        { 0.25, 1.0 },
    },
})

-- =========================================
-- WINDOWS
-- =========================================

hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 6,
    spring = "tesseract_settle",
    style = "slide",
})

hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 8,
    bezier = "tesseract_in",
    style = "popin 65%",
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 7,
    bezier = "tesseract_out",
    style = "popin 65%",
})

hl.animation({
    leaf = "windowsMove",
    enabled = true,
    speed = 7,
    bezier = "tesseract_motion",
    style = "slide",
})

-- =========================================
-- BORDERS
-- =========================================

hl.animation({
    leaf = "border",
    enabled = true,
    speed = 7,
    spring = "tesseract_settle",
})

hl.animation({
    leaf = "borderangle",
    enabled = true,
    speed = 7,
    spring = "tesseract_settle",
})

-- =========================================
-- FADING
-- =========================================

hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 6,
    bezier = "tesseract_motion",
})

hl.animation({
    leaf = "fadeIn",
    enabled = true,
    speed = 7,
    bezier = "tesseract_in",
})

hl.animation({
    leaf = "fadeOut",
    enabled = true,
    speed = 6,
    bezier = "tesseract_out",
})

hl.animation({
    leaf = "fadeSwitch",
    enabled = true,
    speed = 6,
    bezier = "tesseract_motion",
})

hl.animation({
    leaf = "fadeShadow",
    enabled = true,
    speed = 6,
    bezier = "tesseract_motion",
})

hl.animation({
    leaf = "fadeDim",
    enabled = true,
    speed = 6,
    bezier = "tesseract_motion",
})

-- =========================================
-- LAYERS
-- =========================================

hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 6,
    spring = "tesseract_settle",
    style = "slide",
})

hl.animation({
    leaf = "layersIn",
    enabled = true,
    speed = 7,
    bezier = "tesseract_in",
    style = "popin",
})

hl.animation({
    leaf = "layersOut",
    enabled = true,
    speed = 6,
    bezier = "tesseract_out",
    style = "fade",
})

-- =========================================
-- WORKSPACES
-- The Hyprimate cube handles the transition.
-- =========================================

hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 8,
    bezier = "tesseract_cube",
    style = "slidefade",
})

hl.animation({
    leaf = "workspacesIn",
    enabled = true,
    speed = 8,
    bezier = "tesseract_cube",
    style = "slidefade",
})

hl.animation({
    leaf = "workspacesOut",
    enabled = true,
    speed = 8,
    bezier = "tesseract_cube",
    style = "slidefade",
})

hl.animation({
    leaf = "specialWorkspace",
    enabled = true,
    speed = 7,
    spring = "tesseract_settle",
    style = "slidefadevert",
})
