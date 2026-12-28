
-- ============================================================
-- QUANTUM RIFT
-- GZML Visual Tools + Hyprimate
-- Hyprland 0.57+
--
-- Smoke transformations
-- Violet smoke trails
-- Cyan Fluid Jar background distortion
-- Inside Out workspace cube
-- Quantum Rift native animations
-- ============================================================

-- ------------------------------------------------------------
-- BASELINE APPEARANCE
-- ------------------------------------------------------------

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

        -- Hyprimate and native wobble conflict.
        wobble = {
            enabled = false,
        },

        -- Cyan liquid glass background distortion.
        blur = {
            enabled = true,
            variant = "fluid_jar",
            size = 8,
            passes = 2,
            brightness = 1.0,
            contrast = 0.95,
            vibrancy = 0.3,
            noise = 0.0117,
            ignore_opacity = true,
            new_optimizations = true,

            fluid_jar = {
                color = 0xCC00D9FF,
                distortion = 8.0,
                fill_amount = 0.5,
                mass = 1.4,
                precision = 2.0,
                speed = 3.7,
                turbulence = 1.2,
            },
        },
    },

    -- --------------------------------------------------------
    -- HYPRIMATE
    -- --------------------------------------------------------

    plugin = {
        hyprimate = {
            window = {
                enabled = true,
                style = "smoke",
                during_workspace_switch = false,

                -- Shared smoke material.
                options = {
                    smoke = {
                        strength = 1.15,
                        turbulence = 0.92,
                        trail = 0.92,

                        -- Violet smoke tint.
                        color = 0xB58B5CF6,

                        density = 1.35,
                        variation = 0.78,
                    },
                },

                -- WINDOW OPENING
                open = {
                    enabled = true,
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 600,

                    options = {
                        smoke = {
                            duration = 1700,
                            direction = "inside",
                            turbulence = 0.95,
                            density = 1.4,
                        },
                    },
                },

                -- WINDOW CLOSING
                close = {
                    enabled = true,
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 600,

                    options = {
                        smoke = {
                            duration = 1900,
                            direction = "inside",
                            turbulence = 1.0,
                            density = 1.45,
                        },
                    },
                },

                -- WINDOW MOVEMENT
                movement = {
                    enabled = true,
                    workspace_movement = true,

                    options = {
                        smoke = {
                            -- Main smoke core follows the window.
                            drag_follow = 1.0,

                            -- Extended smoke wake.
                            trail_length = 850,
                            trail_lifetime = 1700,
                            trail_thickness = 1.25,

                            -- Slower smoke reformation.
                            reform = 0.72,
                            settle_speed = 0.82,

                            -- Moving window contracts into smoke.
                            mass = 0.48,
                            roundness = 0.82,
                        },
                    },
                },
            },

            -- ------------------------------------------------
            -- WORKSPACE TRANSITIONS
            -- ------------------------------------------------

            workspace = {
                enabled = true,
                style = "cube",

                effect = "",
                effect_parameters = "{}",
                effect_duration = 600,

                options = {
                    cube = {
                        variant = "inside_out",
                        duration = 1650,
                        curve = "rift-workspace",

                        inside_out = {
                            cube_tilt = 3.0,
                            zoom = 0.62,
                        },
                    },
                },
            },
        },
    },
})

-- ------------------------------------------------------------
-- QUANTUM RIFT BEZIER CURVES
-- ------------------------------------------------------------

hl.curve("rift_in", {
    type = "bezier",
    points = {
        {0.04, 1.28},
        {0.18, -0.42},
    },
})

hl.curve("rift_out", {
    type = "bezier",
    points = {
        {0.22, -0.75},
        {0.88, 0.16},
    },
})

hl.curve("ghost_in", {
    type = "bezier",
    points = {
        {0.10, 0.0},
        {0.22, 1.0},
    },
})

hl.curve("ghost_out", {
    type = "bezier",
    points = {
        {0.42, 0.0},
        {0.82, 1.0},
    },
})

-- ------------------------------------------------------------
-- QUANTUM RIFT NATIVE CURVES
-- ------------------------------------------------------------

hl.curve("rift_smooth", {
    type = "bezier",
    points = {
        {0.22, 0.70},
        {0.18, 1.00},
    },
})

hl.curve("rift_enter", {
    type = "bezier",
    points = {
        {0.12, 0.85},
        {0.20, 1.00},
    },
})

hl.curve("rift_exit", {
    type = "bezier",
    points = {
        {0.65, 0.00},
        {0.85, 0.20},
    },
})

hl.curve("rift_workspace", {
    type = "bezier",
    points = {
        {0.45, 0.00},
        {0.20, 1.00},
    },
})

hl.curve("rift-workspace", {
    type = "bezier",
    points = {
        {0.45, 0.00},
        {0.20, 1.00},
    },
})

hl.curve("rift_focus", {
    type = "bezier",
    points = {
        {0.25, 0.80},
        {0.25, 1.00},
    },
})

-- ------------------------------------------------------------
-- QUANTUM SPRING CURVES
-- ------------------------------------------------------------

hl.curve("zero_grav", {
    type = "spring",
    mass = 1.15,
    stiffness = 48,
    dampening = 13,
})

hl.curve("snap_core", {
    type = "spring",
    mass = 0.72,
    stiffness = 105,
    dampening = 8,
})

hl.curve("heavy_drift", {
    type = "spring",
    mass = 1.45,
    stiffness = 42,
    dampening = 17,
})

hl.curve("micro_bounce", {
    type = "spring",
    mass = 0.55,
    stiffness = 135,
    dampening = 9,
})

hl.curve("rift_spring", {
    type = "spring",
    mass = 1.0,
    stiffness = 150,
    dampening = 24,
})

-- ------------------------------------------------------------
-- NATIVE WINDOW ANIMATIONS
-- ------------------------------------------------------------

hl.animation({
    leaf = "global",
    enabled = true,
    speed = 8,
    bezier = "rift_smooth",
})

hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 8,
    bezier = "rift_smooth",
    style = "slide",
})

hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 8,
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
    bezier = "rift_spring",
    style = "slide",
})

-- ------------------------------------------------------------
-- FADES
-- ------------------------------------------------------------

hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 7,
    bezier = "rift_smooth",
})

hl.animation({
    leaf = "fadeIn",
    enabled = true,
    speed = 8,
    bezier = "rift_enter",
})

hl.animation({
    leaf = "fadeOut",
    enabled = true,
    speed = 6,
    bezier = "rift_exit",
})

hl.animation({
    leaf = "fadeSwitch",
    enabled = true,
    speed = 6,
    bezier = "rift_focus",
})

hl.animation({
    leaf = "fadeShadow",
    enabled = true,
    speed = 7,
    bezier = "rift_smooth",
})

-- ------------------------------------------------------------
-- LAYERS AND POPUPS
-- ------------------------------------------------------------

hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 7,
    bezier = "rift_smooth",
    style = "fade",
})

hl.animation({
    leaf = "popups",
    enabled = true,
    speed = 6,
    bezier = "rift_enter",
})

-- ------------------------------------------------------------
-- WORKSPACES
-- ------------------------------------------------------------

hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 13,
    bezier = "rift_workspace",
    style = "fade",
})

hl.animation({
    leaf = "specialWorkspace",
    enabled = true,
    speed = 11,
    bezier = "rift_workspace",
    style = "slidefadevert -50%",
})
