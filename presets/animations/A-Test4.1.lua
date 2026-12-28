
-- ============================================================
-- QUANTUM RIFT
-- Hyprland 0.57+ / GZML Visual Tools / Hyprimate
-- BURN WINDOWS + EXTREME SOLAR SYSTEM PLANET HOP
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
                style = "burn",
                during_workspace_switch = false,

                options = {
                    burn = {
                        variation = 0.82,
                        fragment_density = 0.72,
                        ember_density = 0.78,

                        -- Diagonal airflow across the screen.
                        wind_direction = 315,
                        wind_strength = 165,
                        gravity_strength = 420,

                        -- Burnt wallpaper recovers relatively quickly.
                        scorch_lifetime = 1.25,
                        healing_duration = 1.5,
                    },
                },

                open = {
                    enabled = true,
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 600,

                    options = {
                        burn = {
                            duration = 900,
                        },
                    },
                },

                close = {
                    enabled = true,
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 600,

                    options = {
                        burn = {
                            duration = 1250,
                            closing_style = "curl",
                            debris_direction = "natural",
                            curl_intensity = 0.9,
                        },
                    },
                },

                movement = {
                    enabled = true,
                    workspace_movement = false,

                    options = {
                        burn = {
                            -- Subtle smoke behind the burning edge.
                            smoke_density = 0.16,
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

                        -- Faster cinematic travel.
                        duration = 2600,
                        curve = "rift-planet",

                        live_boundary = 0.3,
                        sampling_quality = 2,

                        -- Oversized planetary bodies.
                        planet_size = 1.7,
                        planet_separation = 18.0,
                        solar_vertical_spread = 2.0,
                        solar_background_scale = 0.95,
                        planet_coverage = 0.95,

                        -- Stronger spatial depth.
                        indirect_brightness = 0.32,
                        elevation = 0.38,
                        fade = 0.10,

                        -- Maximum supported planetary rotation.
                        rotation_enabled = true,
                        rotation_limit = 3.14,

                        -- Deep-space environment.
                        stars_enabled = true,
                        star_density = 1.0,
                        star_parallax = 2.0,

                        -- Atmospheric edge lighting.
                        atmosphere_enabled = true,
                        atmosphere_intensity = 0.85,
                        atmosphere_thickness = 0.075,

                        -- Three-dimensional directional lighting.
                        lighting_enabled = true,
                        light_direction_x = -0.85,
                        light_direction_y = -0.65,
                        light_direction_z = 0.85,
                        night_brightness = 0.30,

                        -- Moving planetary cloud layers.
                        clouds_enabled = true,
                        cloud_coverage = 0.75,
                        cloud_opacity = 0.38,
                        cloud_speed = 0.09,

                        -- More pronounced surface relief.
                        depth_enabled = true,
                        depth_strength = 0.12,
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

-- Accelerated planetary departure and landing.
hl.curve("rift-planet", {
    type = "bezier",
    points = {
        { 0.32, 0.0 },
        { 0.68, 1.0 },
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
