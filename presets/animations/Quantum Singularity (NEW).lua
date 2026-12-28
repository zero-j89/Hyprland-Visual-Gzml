-- =========================================
-- SWARM PROTOCOL
-- Spider swarm window manifestation
-- =========================================

hl.config({
    animations = {
        enabled = true,
    },

    general = {
        gaps_in = 3,
        gaps_out = 6,
        border_size = 0, -- Hide premature outlines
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
                style = "swarm",
                during_workspace_switch = false,

                -- Swarm behavior
                options = {
                    swarm = {
                        sprite = "spider",
                        count = 150,
                        speed = 1250,
                        stagger = 0.28,

                        cohesion = 0.68,
                        separation = 0.38,
                        agility = 0.72,

                        settling = 0.78,
                        wander = 0.08,
                        variation = 0.25,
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
        },
    },
})

-- =========================================
-- NATIVE ANIMATION CURVES
-- =========================================

-- Fast initial acceleration, smooth landing
hl.curve("swarm_gather", {
    type = "bezier",
    points = {
        { 0.16, 1.0 },
        { 0.30, 1.0 },
    },
})

-- Quick disappearance
hl.curve("swarm_scatter", {
    type = "bezier",
    points = {
        { 0.55, 0.0 },
        { 0.90, 0.15 },
    },
})

-- Smooth movement without excessive bounce
hl.curve("swarm_motion", {
    type = "bezier",
    points = {
        { 0.20, 0.75 },
        { 0.25, 1.0 },
    },
})

-- Gentle fade
hl.curve("swarm_fade", {
    type = "bezier",
    points = {
        { 0.25, 0.0 },
        { 0.45, 1.0 },
    },
})

-- =========================================
-- WINDOW ANIMATIONS
-- =========================================

hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 7,
    bezier = "swarm_motion",
    style = "slide",
})

hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 8,
    bezier = "swarm_gather",
    style = "popin 82%",
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 5,
    bezier = "swarm_scatter",
    style = "popin 82%",
})

hl.animation({
    leaf = "windowsMove",
    enabled = true,
    speed = 6,
    bezier = "swarm_motion",
    style = "slide",
})

-- =========================================
-- BORDER ANIMATIONS
-- Borders are hidden by border_size = 0.
-- =========================================

-- =========================================
-- FADING
-- =========================================

hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 5,
    bezier = "swarm_fade",
})

hl.animation({
    leaf = "fadeIn",
    enabled = true,
    speed = 6,
    bezier = "swarm_gather",
})

hl.animation({
    leaf = "fadeOut",
    enabled = true,
    speed = 4,
    bezier = "swarm_scatter",
})

hl.animation({
    leaf = "fadeSwitch",
    enabled = true,
    speed = 5,
    bezier = "swarm_fade",
})

hl.animation({
    leaf = "fadeShadow",
    enabled = true,
    speed = 5,
    bezier = "swarm_fade",
})

hl.animation({
    leaf = "fadeDim",
    enabled = true,
    speed = 5,
    bezier = "swarm_fade",
})

-- =========================================
-- LAYERS
-- =========================================

hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 6,
    bezier = "swarm_motion",
    style = "slide",
})

hl.animation({
    leaf = "layersIn",
    enabled = true,
    speed = 7,
    bezier = "swarm_gather",
    style = "fade",
})

hl.animation({
    leaf = "layersOut",
    enabled = true,
    speed = 4,
    bezier = "swarm_scatter",
    style = "fade",
})

-- =========================================
-- WORKSPACES
-- =========================================

hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 6,
    bezier = "swarm_motion",
    style = "slidefade",
})

hl.animation({
    leaf = "workspacesIn",
    enabled = true,
    speed = 7,
    bezier = "swarm_gather",
    style = "slidefade",
})

hl.animation({
    leaf = "workspacesOut",
    enabled = true,
    speed = 6,
    bezier = "swarm_scatter",
    style = "slidefade",
})

hl.animation({
    leaf = "specialWorkspace",
    enabled = true,
    speed = 7,
    bezier = "swarm_motion",
    style = "slidefadevert",
})
