
-- ============================================================
-- QUANTUM RIFT
-- Hyprland 0.57+ / GZML Visual Tools / Hyprimate
-- SMOKE WINDOWS + EXTREME SOLAR SYSTEM PLANET HOP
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
                style = "smoke",
                during_workspace_switch = false,

                options = {
                    smoke = {
                        strength = 1.15,
                        turbulence = 0.92,
                        trail = 0.92,
                        color = 0xB58B5CF6,
                    },
                },

                open = {
                    enabled = true,
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 600,

                    options = {
                        smoke = {
                            duration = 1700,
                            direction = "inside",
                            turbulence = 0.92,
                        },
                    },
                },

                close = {
                    enabled = true,
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 600,

                    options = {
                        smoke = {
                            duration = 1900,
                            direction = "inside",
                            turbulence = 0.92,
                        },
                    },
                },

                movement = {
                    enabled = true,
                    workspace_movement = false,

                    options = {
                        smoke = {
                            drag_follow = 1.0,
                            trail_length = 850,
                            trail_lifetime = 1700,
                            trail_thickness = 1.25,

                            reform = 0.18,
                            settle_speed = 2.0,

                            mass = 0.48,
                            roundness = 0.82,
                        },
                    },
                },
            },

            workspace = {
                enabled = true,
                style = "planet_hop",

                effect = "",
                effect_parameters = "{}",
                effect_duration = 0,

                options = {
                    planet_hop = {
                        -- Every monitor's workspaces in a spatial
                        -- solar-system arrangement.
                        planet_layout = "solar_system",

                        -- Windows remain attached to each planet.
                        window_mode = "surface",

                        -- Keep overlays presented as a HUD.
                        overlay_mode = "hud",

                        -- Long cinematic transition.
                        duration = 4200,
                        curve = "rift-planet",

                        -- Keep live imagery near both endpoints.
                        live_boundary = 0.30,
                        sampling_quality = 2,

                        -- Large planetary bodies.
                        planet_size = 1.6,
                        planet_separation = 12.0,
                        solar_vertical_spread = 2.0,
                        solar_background_scale = 1.0,
                        planet_coverage = 1.0,

                        -- Stronger planetary depth and lighting.
                        indirect_brightness = 0.35,
                        elevation = 0.35,
                        fade = 0.12,

                        -- Full planetary rotation.
                        rotation_enabled = true,
                        rotation_limit = 3.14,

                        -- Deep-space starfield.
                        stars_enabled = true,
                        star_density = 1.0,
                        star_parallax = 2.0,

                        -- Pronounced violet atmosphere.
                        atmosphere_enabled = true,
                        atmosphere_intensity = 1.0,
                        atmosphere_thickness = 0.085,

                        -- Three-dimensional light direction.
                        lighting_enabled = true,
                        light_direction_x = -0.75,
                        light_direction_y = -0.45,
                        light_direction_z = 1.0,
                        night_brightness = 0.32,

                        -- Visible drifting cloud layer.
                        clouds_enabled = true,
                        cloud_coverage = 0.75,
                        cloud_opacity = 0.38,
                        cloud_speed = 0.075,

                        -- Surface relief.
                        depth_enabled = true,
                        depth_strength = 0.08,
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

-- Slower start and finish for the planetary journey.
hl.curve("rift-planet", {
    type = "bezier",
    points = {
        { 0.42, 0.0 },
        { 0.58, 1.0 },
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
-- Hyprimate Planet Hop owns the workspace transition.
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
