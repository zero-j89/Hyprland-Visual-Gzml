--[[
    GZML VISUAL TOOLS
    DMT — FRACTAL BLOOM

    Hyprimate:
      Window style: Smoke
      Opening: Smoke materialization
      Closing: Smoke disintegration
      Movement: Smoke deformation and reformation

    Workspace:
      Planet Hop / Solar System

    Native Hyprland:
      Fluid Jar blur
      Animated gradient borders
      Inner glow
      Shadows
      Motion blur
      Window, layer, popup and workspace animations

    Target: Hyprland 0.57.x + current Hyprimate
]]

-- ============================================================
-- 1. ANIMATION CURVES
-- ============================================================

hl.curve("dmt_decel", {
    type = "bezier",
    points = {
        { 0.16, 1.00 },
        { 0.30, 1.00 },
    },
})

hl.curve("dmt_smooth", {
    type = "bezier",
    points = {
        { 0.40, 0.00 },
        { 0.20, 1.00 },
    },
})

hl.curve("dmt_workspace", {
    type = "bezier",
    points = {
        { 0.22, 1.00 },
        { 0.36, 1.00 },
    },
})


-- ============================================================
-- 2. NATIVE HYPRLAND APPEARANCE
-- ============================================================

hl.config({
    general = {
        border_size = 2,

        col = {
            active_border = {
                colors = {
                    "rgba(55ddffff)",
                    "rgba(9c65ffff)",
                    "rgba(f36bceff)",
                    "rgba(55ddffff)",
                },
                angle = 45,
            },

            inactive_border = {
                colors = {
                    "rgba(35405fbb)",
                    "rgba(55506fbb)",
                },
                angle = 45,
            },
        },
    },

    animations = {
        enabled = true,
    },

    misc = {
        animate_mouse_windowdragging = true,
        animate_manual_resizes = true,
        always_follow_on_dnd = true,
    },

    decoration = {
        rounding = 14,
        rounding_power = 3.2,

        active_opacity = 1.0,
        inactive_opacity = 0.94,
        fullscreen_opacity = 1.0,

        dim_inactive = true,
        dim_strength = 0.12,
        dim_special = 0.28,

        -- Hyprimate requires native wobble to be disabled.
        wobble = {
            enabled = false,
        },

        -- ----------------------------------------------------
        -- FLUID JAR BACKGROUND BLUR
        -- ----------------------------------------------------

        blur = {
            enabled = true,
            variant = "fluid_jar",

            size = 8,
            passes = 2,

            noise = 0.014,
            contrast = 1.08,
            brightness = 0.96,
            vibrancy = 0.42,
            vibrancy_darkness = 0.12,

            ignore_opacity = true,
            new_optimizations = true,
            xray = false,

            popups = true,
            popups_ignorealpha = 0.18,
            special = true,

            fluid_jar = {
                color = 0xAA8A50FF,
                distortion = 6.5,
                fill_amount = 0.42,
                mass = 1.4,
                precision = 2.0,
                speed = 2.8,
                turbulence = 1.7,
            },
        },

        -- ----------------------------------------------------
        -- WINDOW SHADOW
        -- ----------------------------------------------------

        shadow = {
            enabled = true,

            range = 22,
            render_power = 4,

            color = 0xBB765BFF,
            color_inactive = 0x44342B66,

            offset = { 0, 5 },
            scale = 1.0,
            sharp = false,
        },

        -- ----------------------------------------------------
        -- INNER WINDOW GLOW
        -- ----------------------------------------------------

        glow = {
            enabled = true,

            color = 0x996F9BFF,
            color_inactive = 0x222E3C88,

            range = 13,
            render_power = 3,
        },

        -- ----------------------------------------------------
        -- MOTION BLUR
        -- ----------------------------------------------------

        motion_blur = {
            enabled = true,
            samples = 8,
        },
    },
})


-- ============================================================
-- 3. WINDOW ANIMATIONS
-- ============================================================

-- Main window animation family.
hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 6,
    bezier = "dmt_decel",
    style = "popin",
})

-- Window appearance.
hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 7,
    bezier = "dmt_smooth",
    style = "popin",
})

-- Window disappearance.
hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 6,
    bezier = "dmt_decel",
    style = "popin",
})

-- Movement, dragging and resizing.
hl.animation({
    leaf = "windowsMove",
    enabled = true,
    speed = 5,
    bezier = "dmt_workspace",
})


-- ============================================================
-- 4. LAYER AND POPUP ANIMATIONS
-- ============================================================

hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 5,
    bezier = "dmt_decel",
    style = "fade",
})

hl.animation({
    leaf = "layersIn",
    enabled = true,
    speed = 5,
    bezier = "dmt_smooth",
    style = "fade",
})

hl.animation({
    leaf = "layersOut",
    enabled = true,
    speed = 4,
    bezier = "dmt_decel",
    style = "fade",
})

hl.animation({
    leaf = "fadeLayers",
    enabled = true,
    speed = 5,
    bezier = "dmt_decel",
})

hl.animation({
    leaf = "fadeLayersIn",
    enabled = true,
    speed = 5,
    bezier = "dmt_smooth",
})

hl.animation({
    leaf = "fadeLayersOut",
    enabled = true,
    speed = 4,
    bezier = "dmt_decel",
})

hl.animation({
    leaf = "fadePopups",
    enabled = true,
    speed = 4,
    bezier = "dmt_decel",
})

hl.animation({
    leaf = "fadePopupsIn",
    enabled = true,
    speed = 4,
    bezier = "dmt_smooth",
})

hl.animation({
    leaf = "fadePopupsOut",
    enabled = true,
    speed = 4,
    bezier = "dmt_decel",
})


-- ============================================================
-- 5. WINDOW FADES
-- ============================================================

hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 5,
    bezier = "dmt_decel",
})

hl.animation({
    leaf = "fadeIn",
    enabled = true,
    speed = 6,
    bezier = "dmt_smooth",
})

hl.animation({
    leaf = "fadeOut",
    enabled = true,
    speed = 5,
    bezier = "dmt_decel",
})

hl.animation({
    leaf = "fadeSwitch",
    enabled = true,
    speed = 4,
    bezier = "dmt_decel",
})

hl.animation({
    leaf = "fadeShadow",
    enabled = true,
    speed = 5,
    bezier = "dmt_decel",
})

hl.animation({
    leaf = "fadeGlow",
    enabled = true,
    speed = 5,
    bezier = "dmt_decel",
})

hl.animation({
    leaf = "fadeDim",
    enabled = true,
    speed = 5,
    bezier = "dmt_decel",
})

hl.animation({
    leaf = "fadeDpms",
    enabled = true,
    speed = 5,
    bezier = "dmt_decel",
})


-- ============================================================
-- 6. BORDER AND SHADOW ANIMATIONS
-- ============================================================

hl.animation({
    leaf = "border",
    enabled = true,
    speed = 5,
    bezier = "dmt_decel",
})

-- Loop animates the active gradient continuously.
-- This is intentionally the most GPU-intensive decorative part.
hl.animation({
    leaf = "borderangle",
    enabled = true,
    speed = 12,
    bezier = "dmt_smooth",
    style = "loop",
})

hl.animation({
    leaf = "shadowangle",
    enabled = true,
    speed = 8,
    bezier = "dmt_decel",
    style = "once",
})


-- ============================================================
-- 7. WORKSPACE ANIMATIONS
-- ============================================================

hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 7,
    bezier = "dmt_workspace",
    style = "slidefade",
})

hl.animation({
    leaf = "workspacesIn",
    enabled = true,
    speed = 7,
    bezier = "dmt_workspace",
    style = "slidefade",
})

hl.animation({
    leaf = "workspacesOut",
    enabled = true,
    speed = 7,
    bezier = "dmt_workspace",
    style = "slidefade",
})

hl.animation({
    leaf = "specialWorkspace",
    enabled = true,
    speed = 6,
    bezier = "dmt_decel",
    style = "slidefadevert",
})

hl.animation({
    leaf = "specialWorkspaceIn",
    enabled = true,
    speed = 6,
    bezier = "dmt_decel",
    style = "slidefadevert",
})

hl.animation({
    leaf = "specialWorkspaceOut",
    enabled = true,
    speed = 6,
    bezier = "dmt_decel",
    style = "slidefadevert",
})

hl.animation({
    leaf = "zoomFactor",
    enabled = true,
    speed = 5,
    bezier = "dmt_decel",
})

hl.animation({
    leaf = "monitorAdded",
    enabled = true,
    speed = 6,
    bezier = "dmt_smooth",
})


-- ============================================================
-- 8. HYPRIMATE — FRACTAL SMOKE
-- ============================================================

hl.config({
    plugin = {
        ["hyprimate"] = {

            -- =================================================
            -- WINDOW SYSTEM
            -- =================================================

            window = {
                enabled = true,
                during_workspace_switch = false,
                style = "smoke",

                -- ---------------------------------------------
                -- SHARED SMOKE MATERIAL
                -- ---------------------------------------------

                -- ---------------------------------------------
                -- WINDOW OPENING
                -- ---------------------------------------------

                open = {
                    enabled = true,

                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 600,

                },

                -- ---------------------------------------------
                -- WINDOW CLOSING
                -- ---------------------------------------------

                close = {
                    enabled = true,
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 600,

                    },

                -- ---------------------------------------------
                -- WINDOW MOVE
                -- ---------------------------------------------

                move = {
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 350,
                },

                -- ---------------------------------------------
                -- WINDOW RESIZE
                -- ---------------------------------------------

                resize = {
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 350,
                },

                -- ---------------------------------------------
                -- LIVE MOVEMENT / DRAGGING
                -- ---------------------------------------------

                movement = {
                    enabled = true,
                    workspace_movement = true,

                    options = {
                        smoke = {
                            -- Partial attachment to the pointer.
                            drag_follow = 0.18,

                            -- Short wake instead of a long smoke ribbon.
                            trail_length = 260,
                            trail_lifetime = 480,
                            trail_thickness = 0.65,

                            -- Reformation after releasing the window.
                            reform = 0.58,
                            settle_speed = 1.05,

                            -- Smaller, rounder smoke body while moving.
                            mass = 0.42,
                            roundness = 0.78,
                        },
                    },
                },
            },


            -- =================================================
            -- PLANET HOP — SOLAR SYSTEM
            -- =================================================

            workspace = {
                enabled = true,
                style = "planet_hop",

                effect = "",
                effect_parameters = "{}",
                effect_duration = 600,

                options = {
                    planet_hop = {
                        window_mode = "surface",
                        overlay_mode = "world",
                        planet_layout = "solar_system",

                        duration = 1050,
                        curve = "dmt_workspace",

                        live_boundary = 0.22,
                        sampling_quality = 2,

                        planet_size = 1.05,
                        planet_separation = 4.5,

                        solar_vertical_spread = 0.82,
                        solar_background_scale = 0.68,

                        planet_coverage = 0.72,
                        indirect_brightness = 0.22,

                        elevation = 0.24,
                        fade = 0.2,

                        rotation_enabled = true,
                        rotation_limit = 0.55,

                        stars_enabled = true,
                        star_density = 0.78,
                        star_parallax = 1.35,

                        atmosphere_enabled = true,
                        atmosphere_intensity = 0.58,
                        atmosphere_thickness = 0.055,

                        lighting_enabled = true,
                        light_direction_x = -0.55,
                        light_direction_y = -0.25,
                        light_direction_z = 0.9,

                        night_brightness = 0.28,

                        clouds_enabled = true,
                        cloud_coverage = 0.62,
                        cloud_opacity = 0.22,
                        cloud_speed = 0.035,

                        depth_enabled = true,
                        depth_strength = 0.024,
                        depth_source = "",
                    },
                },
            },


            -- =================================================
            -- WALLPAPER TRANSITION
            -- =================================================

            wallpaper = {
                effect = "",
                effect_parameters = "{}",
                effect_duration = 0,
                source_namespace = "",
            },
        },
    },
})