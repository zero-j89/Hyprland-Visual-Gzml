-- =========================================
-- PHOENIX PROTOCOL
-- Combustion, ash, embers and regeneration
-- =========================================

hl.config({
    animations = { enabled = true },

    general = {
        gaps_in = 3,
        gaps_out = 7,
        border_size = 0,
        resize_on_border = true,
        allow_tearing = false,
    },

    decoration = {
        rounding = 12,
        active_opacity = 0.98,
        inactive_opacity = 0.90,
        wobble = { enabled = false },
    },

    plugin = {
        hyprimate = {
            window = {
                enabled = true,
                style = "burn",
                during_workspace_switch = false,

                options = {
                    burn = {
                        variation = 0.88,
                        fragment_density = 0.78,
                        ember_density = 0.92,
                        wind_direction = 270,
                        wind_strength = 135,
                        gravity_strength = 390,
                        scorch_lifetime = 1.6,
                        healing_duration = 1.5,
                    },
                },

                open = {
                    enabled = true,
                    options = {
                        burn = {
                            duration = 1150,
                        },
                    },
                },

                close = {
                    enabled = true,
                    options = {
                        burn = {
                            duration = 1050,
                            closing_style = "curl",
                            debris_direction = "rise",
                            curl_intensity = 0.95,
                        },
                    },
                },

                movement = {
                    enabled = true,
                    workspace_movement = true,
                    options = {
                        burn = {
                            smoke_density = 0.32,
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

hl.curve("phoenix_rise", {
    type = "bezier",
    points = {
        { 0.12, 0.85 },
        { 0.18, 1.18 },
    },
})

hl.curve("phoenix_collapse", {
    type = "bezier",
    points = {
        { 0.48, 0.0 },
        { 0.82, 0.12 },
    },
})

hl.curve("phoenix_motion", {
    type = "bezier",
    points = {
        { 0.20, 0.80 },
        { 0.25, 1.0 },
    },
})

hl.curve("phoenix_fade", {
    type = "bezier",
    points = {
        { 0.35, 0.0 },
        { 0.65, 1.0 },
    },
})

-- =========================================
-- WINDOWS
-- =========================================

hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 7,
    bezier = "phoenix_motion",
    style = "slide",
})

hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 9,
    bezier = "phoenix_rise",
    style = "popin 78%",
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 5,
    bezier = "phoenix_collapse",
    style = "popin 90%",
})

hl.animation({
    leaf = "windowsMove",
    enabled = true,
    speed = 6,
    bezier = "phoenix_motion",
    style = "slide",
})

-- =========================================
-- FADING
-- =========================================

hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 6,
    bezier = "phoenix_fade",
})

hl.animation({
    leaf = "fadeIn",
    enabled = true,
    speed = 8,
    bezier = "phoenix_rise",
})

hl.animation({
    leaf = "fadeOut",
    enabled = true,
    speed = 5,
    bezier = "phoenix_collapse",
})

hl.animation({
    leaf = "fadeSwitch",
    enabled = true,
    speed = 6,
    bezier = "phoenix_fade",
})

hl.animation({
    leaf = "fadeShadow",
    enabled = true,
    speed = 6,
    bezier = "phoenix_fade",
})

hl.animation({
    leaf = "fadeDim",
    enabled = true,
    speed = 6,
    bezier = "phoenix_fade",
})

-- =========================================
-- LAYERS
-- =========================================

hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 6,
    bezier = "phoenix_motion",
    style = "slide",
})

hl.animation({
    leaf = "layersIn",
    enabled = true,
    speed = 8,
    bezier = "phoenix_rise",
    style = "fade",
})

hl.animation({
    leaf = "layersOut",
    enabled = true,
    speed = 5,
    bezier = "phoenix_collapse",
    style = "fade",
})

-- =========================================
-- WORKSPACES
-- =========================================

hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 7,
    bezier = "phoenix_motion",
    style = "slidefade",
})

hl.animation({
    leaf = "workspacesIn",
    enabled = true,
    speed = 8,
    bezier = "phoenix_rise",
    style = "slidefade",
})

hl.animation({
    leaf = "workspacesOut",
    enabled = true,
    speed = 6,
    bezier = "phoenix_collapse",
    style = "slidefade",
})

hl.animation({
    leaf = "specialWorkspace",
    enabled = true,
    speed = 7,
    bezier = "phoenix_motion",
    style = "slidefadevert",
})