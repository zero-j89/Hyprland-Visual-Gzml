-- =========================================
-- SMOKE SIGNAL
-- Smoke-first workspace manifestation
-- =========================================

hl.config({
    animations = { enabled = true },

    general = {
        gaps_in = 4,
        gaps_out = 8,
        border_size = 2,
        resize_on_border = true,
        allow_tearing = false,
    },

    decoration = {
        rounding = 16,
        active_opacity = 0.97,
        inactive_opacity = 0.86,
        wobble = { enabled = false },
    },

    plugin = {
        hyprimate = {
            window = {
                enabled = true,
                style = "smoke",

                -- CRITICAL FIX:
                -- Run smoke effects during workspace switches.
                during_workspace_switch = true,

                options = {
                    smoke = {
                        strength = 0.95,
                        turbulence = 0.78,
                        trail = 0.70,
                        density = 1.0,
                        variation = 0.55,
                    },
                },

                open = {
                    enabled = true,

                    options = {
                        smoke = {
                            duration = 1400,
                            direction = "inside",
                        },
                    },
                },

                close = {
                    enabled = true,

                    options = {
                        smoke = {
                            duration = 1600,
                            direction = "bottom",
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
-- CURVES
-- =========================================

hl.curve("smoke_birth", {
    type = "bezier",
    points = {
        { 0.15, 0.0 },
        { 0.25, 1.0 },
    },
})

hl.curve("smoke_decay", {
    type = "bezier",
    points = {
        { 0.55, 0.0 },
        { 0.85, 0.1 },
    },
})

hl.curve("smoke_drift", {
    type = "spring",
    mass = 1.3,
    stiffness = 55,
    dampening = 18,
})

-- =========================================
-- WINDOWS
-- =========================================

hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 7,
    spring = "smoke_drift",
    style = "slide",
})

hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 10,
    bezier = "smoke_birth",
    style = "popin 75%",
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 9,
    bezier = "smoke_decay",
    style = "popin 75%",
})

hl.animation({
    leaf = "windowsMove",
    enabled = true,
    speed = 8,
    spring = "smoke_drift",
    style = "slide",
})

-- =========================================
-- BORDERS
-- =========================================

hl.animation({
    leaf = "border",
    enabled = true,
    speed = 8,
    spring = "smoke_drift",
})

hl.animation({
    leaf = "borderangle",
    enabled = true,
    speed = 8,
    spring = "smoke_drift",
})

-- =========================================
-- FADING
-- =========================================

hl.animation({leaf="fade", enabled=true, speed=8, bezier="smoke_birth"})
hl.animation({leaf="fadeIn", enabled=true, speed=9, bezier="smoke_birth"})
hl.animation({leaf="fadeOut", enabled=true, speed=8, bezier="smoke_decay"})
hl.animation({leaf="fadeSwitch", enabled=true, speed=7, bezier="smoke_birth"})
hl.animation({leaf="fadeShadow", enabled=true, speed=7, bezier="smoke_birth"})
hl.animation({leaf="fadeDim", enabled=true, speed=7, bezier="smoke_birth"})

-- =========================================
-- LAYERS
-- =========================================

hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 7,
    spring = "smoke_drift",
    style = "fade",
})

hl.animation({
    leaf = "layersIn",
    enabled = true,
    speed = 8,
    bezier = "smoke_birth",
    style = "fade",
})

hl.animation({
    leaf = "layersOut",
    enabled = true,
    speed = 8,
    bezier = "smoke_decay",
    style = "fade",
})

-- =========================================
-- WORKSPACES
-- =========================================

hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 8,
    spring = "smoke_drift",
    style = "slidefadevert",
})

hl.animation({
    leaf = "workspacesIn",
    enabled = true,
    speed = 8,
    bezier = "smoke_birth",
    style = "slidefadevert",
})

hl.animation({
    leaf = "workspacesOut",
    enabled = true,
    speed = 8,
    bezier = "smoke_decay",
    style = "slidefadevert",
})

hl.animation({
    leaf = "specialWorkspace",
    enabled = true,
    speed = 8,
    spring = "smoke_drift",
    style = "slidefade",
})