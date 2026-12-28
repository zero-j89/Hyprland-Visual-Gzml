
-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║                         DMT — FRACTAL DREAM                        ║
-- ║                                                                      ║
-- ║  Hyprland 0.57.2  |  Hyprimate 0.1.0                               ║
-- ║  Liquid windows / Planet Hop workspaces / Fluid Jar glass            ║
-- ╚══════════════════════════════════════════════════════════════════════╝

-- ──────────────────────────────────────────────────────────────────────
-- 01. PALETTE
-- ──────────────────────────────────────────────────────────────────────

local violet       = "rgba(9b45ffff)"
local magenta      = "rgba(ff36d9ff)"
local cyan         = "rgba(24dfffff)"
local deep_violet  = "rgba(35105fff)"
local inactive     = "rgba(49375f99)"

-- ──────────────────────────────────────────────────────────────────────
-- 02. DECORATION + HYPRIMATE
-- ──────────────────────────────────────────────────────────────────────

hl.config({
    general = {
        border_size = 2,

        col = {
            active_border = {
                colors = {
                    violet,
                    magenta,
                    cyan,
                },
                angle = 45,
            },

            inactive_border = inactive,
        },
    },

    decoration = {
        rounding = 15,
        rounding_power = 3.2,

        active_opacity = 1.0,
        inactive_opacity = 1.0,

        -- Hyprimate supplies the window deformation.
        -- Native wobble must remain disabled.
        wobble = {
            enabled = false,
        },

        -- Fluid glass background.
        blur = {
            enabled = true,
            variant = "fluid_jar",

            size = 8,
            passes = 2,

            brightness = 1.04,
            contrast = 1.06,
            noise = 0.012,

            vibrancy = 0.38,
            vibrancy_darkness = 0.24,

            ignore_opacity = true,
            new_optimizations = true,

            input_methods = false,
            input_methods_ignorealpha = 0.2,

            popups = true,
            popups_ignorealpha = 0.2,

            proportional = false,
            special = false,
            xray = false,

            fluid_jar = {
                color = 0xB03A1CFF,
                distortion = 7.6,
                fill_amount = 0.48,
                mass = 1.8,
                precision = 2.0,
                speed = 2.8,
                turbulence = 1.35,
            },
        },

        -- Deep dimensional shadows.
        shadow = {
            enabled = true,
            color = 0xB0000000,
            color_inactive = 0x65000000,

            range = 22,
            render_power = 3,
            scale = 0.96,
            offset = { 0, 6 },

            sharp = false,
        },

        -- Inner spectral lighting.
        glow = {
            enabled = true,
            color = 0xA02B9CFF,
            color_inactive = 0x301B0C44,

            range = 18,
            render_power = 2,
        },

        -- Restrained blur on actual window movement.
        motion_blur = {
            enabled = true,
            samples = 4,
        },
    },

    plugin = {
        hyprimate = {
            window = {
                enabled = true,
                style = "liquid",

                during_workspace_switch = false,

                -- Shared liquid simulation.
                options = {
                    liquid = {
                        strength = 0.92,
                        viscosity = 0.86,
                        elasticity = 0.40,
                        momentum = 0.12,
                        variation = 0.08,

                        color = 0xA03A16FF,

                        default_animation_edge = "bottom",
                        edge_bounds = "screen",
                        emerge_drag = 0.55,
                        side = "auto",
                        splash = true,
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

                    -- Keep workspace transitions separate from
                    -- the window's liquid movement simulation.
                    workspace_movement = false,
                },
            },

            -- Cosmic workspace transitions.
            workspace = {
                enabled = true,
                style = "planet_hop",

                options = {
                    planet_hop = {
                        window_mode = "surface",
                        overlay_mode = "fade",
                        planet_layout = "focused",

                        duration = 1000,
                        curve = "linear",

                        live_boundary = 0.22,
                        sampling_quality = 2,

                        planet_size = 1.0,
                        planet_separation = 4.0,

                        solar_vertical_spread = 0.65,
                        solar_background_scale = 0.75,
                        planet_coverage = 0.70,

                        indirect_brightness = 0.18,
                        elevation = 0.20,
                        fade = 0.20,

                        rotation_enabled = true,
                        rotation_limit = 0.35,

                        stars_enabled = true,
                        star_density = 0.58,
                        star_parallax = 1.0,

                        atmosphere_enabled = true,
                        atmosphere_intensity = 0.38,
                        atmosphere_thickness = 0.035,

                        lighting_enabled = true,
                        light_direction_x = -0.6,
                        light_direction_y = -0.3,
                        light_direction_z = 1.0,
                        night_brightness = 0.45,

                        clouds_enabled = true,
                        cloud_coverage = 0.45,
                        cloud_opacity = 0.18,
                        cloud_speed = 0.025,

                        depth_enabled = true,
                        depth_strength = 0.018,
                        depth_source = "",
                    },
                },
            },
        },
    },
})

-- ──────────────────────────────────────────────────────────────────────
-- 03. MOTION CURVES
-- ──────────────────────────────────────────────────────────────────────

-- Smooth, controlled settling.
hl.curve("dmt_settle", {
    type = "bezier",
    points = {
        { 0.18, 1.0 },
        { 0.32, 1.0 },
    },
})

-- Deliberate acceleration and deceleration.
hl.curve("dmt_orbit", {
    type = "bezier",
    points = {
        { 0.40, 0.0 },
        { 0.20, 1.0 },
    },
})

-- Fast response without spring overshoot.
hl.curve("dmt_soft", {
    type = "bezier",
    points = {
        { 0.25, 0.1 },
        { 0.25, 1.0 },
    },
})

-- ──────────────────────────────────────────────────────────────────────
-- 04. GLOBAL ANIMATION
-- ──────────────────────────────────────────────────────────────────────

hl.config({
    animations = {
        enabled = true,
    },
})

hl.animation({
    leaf = "global",
    enabled = true,
    speed = 8,
    bezier = "dmt_orbit",
})

-- ──────────────────────────────────────────────────────────────────────
-- 05. WINDOWS
-- ──────────────────────────────────────────────────────────────────────

hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 7,
    bezier = "dmt_settle",
    style = "popin 94%",
})

hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 7,
    bezier = "dmt_settle",
    style = "popin 92%",
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 6,
    bezier = "dmt_soft",
    style = "popin 92%",
})

-- Hyprimate handles the organic deformation during movement.
-- Avoid stacking another movement animation on top of it.
hl.animation({
    leaf = "windowsMove",
    enabled = false,
})

-- ──────────────────────────────────────────────────────────────────────
-- 06. LAYERS / SHELL / OVERLAYS
-- ──────────────────────────────────────────────────────────────────────

hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 7,
    bezier = "dmt_settle",
    style = "fade",
})

hl.animation({
    leaf = "layersIn",
    enabled = true,
    speed = 7,
    bezier = "dmt_soft",
    style = "fade",
})

hl.animation({
    leaf = "layersOut",
    enabled = true,
    speed = 6,
    bezier = "dmt_soft",
    style = "fade",
})

-- ──────────────────────────────────────────────────────────────────────
-- 07. FADES
-- ──────────────────────────────────────────────────────────────────────

hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 6,
    bezier = "dmt_soft",
})

hl.animation({
    leaf = "fadeIn",
    enabled = true,
    speed = 6,
    bezier = "dmt_settle",
})

hl.animation({
    leaf = "fadeOut",
    enabled = true,
    speed = 5,
    bezier = "dmt_soft",
})

hl.animation({
    leaf = "fadeSwitch",
    enabled = true,
    speed = 5,
    bezier = "dmt_soft",
})

hl.animation({
    leaf = "fadeShadow",
    enabled = true,
    speed = 5,
    bezier = "dmt_soft",
})

hl.animation({
    leaf = "fadeGlow",
    enabled = true,
    speed = 6,
    bezier = "dmt_soft",
})

hl.animation({
    leaf = "fadeDim",
    enabled = true,
    speed = 6,
    bezier = "dmt_soft",
})

-- ──────────────────────────────────────────────────────────────────────
-- 08. LAYER FADES AND POPUPS
-- ──────────────────────────────────────────────────────────────────────

hl.animation({
    leaf = "fadeLayers",
    enabled = true,
    speed = 6,
    bezier = "dmt_soft",
})

hl.animation({
    leaf = "fadeLayersIn",
    enabled = true,
    speed = 6,
    bezier = "dmt_settle",
})

hl.animation({
    leaf = "fadeLayersOut",
    enabled = true,
    speed = 5,
    bezier = "dmt_soft",
})

hl.animation({
    leaf = "fadePopups",
    enabled = true,
    speed = 5,
    bezier = "dmt_soft",
})

hl.animation({
    leaf = "fadePopupsIn",
    enabled = true,
    speed = 5,
    bezier = "dmt_settle",
})

hl.animation({
    leaf = "fadePopupsOut",
    enabled = true,
    speed = 4,
    bezier = "dmt_soft",
})

-- ──────────────────────────────────────────────────────────────────────
-- 09. WORKSPACES
-- ──────────────────────────────────────────────────────────────────────

-- Hyprimate supplies the Planet Hop transition.
-- Native fade complements it without adding a second slide.
hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 9,
    bezier = "dmt_orbit",
    style = "fade",
})

hl.animation({
    leaf = "workspacesIn",
    enabled = true,
    speed = 9,
    bezier = "dmt_settle",
    style = "fade",
})

hl.animation({
    leaf = "workspacesOut",
    enabled = true,
    speed = 8,
    bezier = "dmt_soft",
    style = "fade",
})

-- Special workspaces / scratchpads.
hl.animation({
    leaf = "specialWorkspace",
    enabled = true,
    speed = 8,
    bezier = "dmt_orbit",
    style = "slidefade 10%",
})

hl.animation({
    leaf = "specialWorkspaceIn",
    enabled = true,
    speed = 8,
    bezier = "dmt_settle",
    style = "slidefade 10%",
})

hl.animation({
    leaf = "specialWorkspaceOut",
    enabled = true,
    speed = 7,
    bezier = "dmt_soft",
    style = "slidefade 10%",
})

-- ──────────────────────────────────────────────────────────────────────
-- 10. SPECTRAL BORDER ANIMATION
-- ──────────────────────────────────────────────────────────────────────

hl.animation({
    leaf = "border",
    enabled = true,
    speed = 4,
    bezier = "dmt_soft",
})

-- One-shot gradient rotation on focus changes.
-- Deliberately not using a perpetual loop.
hl.animation({
    leaf = "borderangle",
    enabled = true,
    speed = 8,
    bezier = "dmt_settle",
    style = "once",
})

-- ──────────────────────────────────────────────────────────────────────
-- 11. SCREEN ZOOM
-- ──────────────────────────────────────────────────────────────────────

hl.animation({
    leaf = "zoomFactor",
    enabled = true,
    speed = 7,
    bezier = "dmt_orbit",
})

-- ══════════════════════════════════════════════════════════════════════
-- END: DMT — FRACTAL DREAM
-- ══════════════════════════════════════════════════════════════════════
