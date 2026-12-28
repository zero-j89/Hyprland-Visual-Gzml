
-- ============================================================
-- QUANTUM RIFT
-- GZML Visual Tools + Hyprimate
-- Hyprland 0.57+
--
-- Violet smoke movement
-- Lightweight cyan fluid-glass distortion
-- Planet Hop workspace transitions
-- Faster smoke recovery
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

        wobble = {
            enabled = false,
        },

        -- Reduced Fluid Jar distortion.
        blur = {
            enabled = true,
            variant = "fluid_jar",
            size = 6,
            passes = 1,
            brightness = 1.0,
            contrast = 0.95,
            vibrancy = 0.3,
            noise = 0.008,
            ignore_opacity = true,
            new_optimizations = true,

            fluid_jar = {
                color = 0xCC00D9FF,
                distortion = 2.8,
                fill_amount = 0.5,
                mass = 0.85,
                precision = 1.5,
                speed = 1.8,
                turbulence = 0.4,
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

                -- Shared violet smoke material.
                options = {
                    smoke = {
                        strength = 0.55,
                        turbulence = 0.4,
                        trail = 0.35,
                        color = 0xB58B5CF6,
                        variation = 0.4,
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
                            duration = 1200,
                            direction = "inside",
                            turbulence = 0.55,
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
                            duration = 1300,
                            direction = "inside",
                            turbulence = 0.55,
                        },
                    },
                },

                -- WINDOW MOVEMENT
                movement = {
                    enabled = true,
                    workspace_movement = true,

                    options = {
                        smoke = {
                            drag_follow = 0.95,

                            -- Short, lightweight wake.
                            trail_length = 250,
                            trail_lifetime = 350,
                            trail_thickness = 0.7,

                            -- Rapid recovery.
                            reform = 0.2,
                            settle_speed = 2.0,

                            -- Preserve window proportions.
                            mass = 0.7,
                            roundness = 0.45,
                        },
                    },
                },
            },

            -- ------------------------------------------------
            -- WORKSPACE TRANSITIONS
            -- ------------------------------------------------

            workspace = {
                enabled = true,
                style = "planet_hop",

                effect = "",
                effect_parameters = "{}",

                -- Zero selects the built-in transition.
                effect_duration = 0,

                options = {
                    planet_hop = {
                        window_mode = "surface",
                        overlay_mode = "fade",
                        planet_layout = "focused",

                        duration = 850,
                        curve = "linear",

                        live_boundary = 0.22,
                        sampling_quality = 2,

                        -- Controlled 3D depth.
                        planet_size = 1,
                        planet_separation = 4,
                        planet_coverage = 0.7,
                        elevation = 0.2,
                        fade = 0.2,

                        -- Quantum Rift atmosphere.
                        rotation_enabled = true,
                        rotation_limit = 0.35,

                        stars_enabled = true,
                        star_density = 0.35,
                        star_parallax = 0.8,

                        atmosphere_enabled = true,
                        atmosphere_intensity = 0.22,
                        atmosphere_thickness = 0.025,

                        lighting_enabled = true,
                        light_direction_x = -0.6,
                        light_direction_y = -0.3,
                        light_direction_z = 1,

                        night_brightness = 0.45,

                        -- Keep the transition visually clean.
                        clouds_enabled = false,

                        depth_enabled = true,
                        depth_strength = 0.018,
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
    damping = 13,
})

hl.curve("snap_core", {
    type = "spring",
    mass = 0.72,
    stiffness = 105,
    damping = 8,
})

hl.curve("heavy_drift", {
    type = "spring",
    mass = 1.45,
    stiffness = 42,
    damping = 17,
})

hl.curve("micro_bounce", {
    type = "spring",
    mass = 0.55,
    stiffness = 135,
    damping = 9,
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
    bezier = "rift_smooth",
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
-- LAYERS
-- ------------------------------------------------------------

hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 7,
    bezier = "rift_smooth",
    style = "fade",
})

-- Correct Hyprland animation tree name.
hl.animation({
    leaf = "fadePopups",
    enabled = true,
    speed = 6,
    bezier = "rift_enter",
})

-- ------------------------------------------------------------
-- NATIVE WORKSPACE ANIMATIONS
-- Hyprimate Planet Hop handles workspace switching.
-- ------------------------------------------------------------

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
