
-- ============================================================
-- QUANTUM RIFT
-- Hyprland 0.57+ / GZML Visual Tools / Hyprimate
-- SMOKE WINDOWS + DEEP SPACE PLANET HOP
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
                        -- Softer smoke body and less purple tint.
                        strength = 0.90,
                        turbulence = 0.70,
                        trail = 0.62,
                        color = 0x705C3B9A,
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
                            turbulence = 0.70,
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
                            turbulence = 0.70,
                        },
                    },
                },

                movement = {
                    enabled = true,
                    workspace_movement = false,

                    options = {
                        smoke = {
                            -- Shorter, softer trails reduce edge artifacts.
                            drag_follow = 0.85,
                            trail_length = 550,
                            trail_lifetime = 1000,
                            trail_thickness = 1.0,

                            reform = 0.22,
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
                        window_mode = "surface",
                        overlay_mode = "hud",
                        planet_layout = "solar_system",

                        -- Faster, but still cinematic.
                        duration = 3000,
                        curve = "rift-planet",

                        -- Keep the planetary scene detailed.
                        live_boundary = 0.32,
                        sampling_quality = 2,

                        -- More separation and vertical travel.
                        planet_size = 1.55,
                        planet_separation = 15.0,
                        solar_vertical_spread = 1.85,
                        solar_background_scale = 0.90,
                        planet_coverage = 0.92,

                        -- Stronger depth and surface perspective.
                        indirect_brightness = 0.30,
                        elevation = 0.32,
                        fade = 0.12,

                        -- Large planetary rotation.
                        rotation_enabled = true,
                        rotation_limit = 2.80,

                        -- Deep-space parallax.
                        stars_enabled = true,
                        star_density = 0.90,
                        star_parallax = 1.80,

                        -- More restrained atmospheric glow.
                        atmosphere_enabled = true,
                        atmosphere_intensity = 0.78,
                        atmosphere_thickness = 0.065,

                        -- Directional 3D lighting.
                        lighting_enabled = true,
                        light_direction_x = -0.85,
                        light_direction_y = -0.55,
                        light_direction_z = 1.0,
                        night_brightness = 0.34,

                        -- Moving cloud layers.
                        clouds_enabled = true,
                        cloud_coverage = 0.68,
                        cloud_opacity = 0.32,
                        cloud_speed = 0.065,

                        -- Planet surface relief.
                        depth_enabled = true,
                        depth_strength = 0.065,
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

-- Planetary travel: deliberate acceleration and deceleration.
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
