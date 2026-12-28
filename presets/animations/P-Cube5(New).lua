--[[
    QUANTUM RIFT
    Hyprland 0.57.x + Hyprimate
    Animation and decoration configuration.

    Load this after Hyprimate has registered its plugin settings.
    This file intentionally does not touch keybinds, monitors, workspaces,
    scrolloverview, shell configuration, or wallpaper services.
]]

-- ============================================================================
-- MOTION CURVES
-- ============================================================================

-- A controlled ease-in/ease-out curve: no spring overshoot or abrupt stop.
hl.curve("qr_smooth", {
    type = "bezier",
    points = {
        { 0.45, 0.05 },
        { 0.55, 0.95 },
    },
})

-- Slightly quicker settle for window motion, while retaining a soft landing.
hl.curve("qr_window", {
    type = "bezier",
    points = {
        { 0.22, 0.68 },
        { 0.00, 1.00 },
    },
})

-- ============================================================================
-- NATIVE HYPRLAND ANIMATIONS
-- ============================================================================

hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 6,
    bezier = "qr_window",
    style = "slide",
})

hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 6,
    bezier = "qr_smooth",
    style = "slide",
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 5,
    bezier = "qr_smooth",
    style = "slide",
})

hl.animation({
    leaf = "windowsMove",
    enabled = true,
    speed = 5,
    bezier = "qr_window",
    style = "slide",
})

hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 5,
    bezier = "qr_smooth",
})

hl.animation({
    leaf = "border",
    enabled = true,
    speed = 3,
    bezier = "qr_smooth",
})

-- Keep the native workspace clock and easing aligned with the Hyprimate cube.
hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 9,
    bezier = "qr_smooth",
})

-- ============================================================================
-- DECORATION
-- ============================================================================

hl.config({
    decoration = {
        rounding = 14,
        rounding_power = 3,

        active_opacity = 1.0,
        inactive_opacity = 0.96,
        fullscreen_opacity = 1.0,

        -- Hyprimate owns window deformation; native wobble must stay off.
        wobble = {
            enabled = false,
        },

        blur = {
            enabled = true,
            size = 8,
            passes = 2,
            ignore_opacity = true,
            new_optimizations = true,
            xray = false,
            noise = 0.018,
            contrast = 1.08,
            brightness = 0.94,
            vibrancy = 0.34,
            vibrancy_darkness = 0.18,
            special = true,
            popups = true,
            popups_ignorealpha = 0.18,
            variant = "fluid_jar",
        },

        -- Fluid-jar is a native Hyprland 0.57 blur variant.
        -- Keep its simulation restrained so it complements, not competes with,
        -- the window and workspace transitions.
        shadow = {
            enabled = true,
            color = "0xB80A0618",
            color_inactive = "0x70070612",
            offset = { 0, 5 },
            range = 22,
            render_power = 3,
            scale = 1.0,
            sharp = false,
        },

        glow = {
            enabled = true,
            color = "0xA84D22FF",
            color_inactive = "0x503A18A8",
            range = 8,
            render_power = 3,
        },

        motion_blur = {
            enabled = true,
            samples = 6,
        },
    },

    plugin = {
        ["hyprimate"] = {
            window = {
                enabled = true,
                style = "smoke",
                during_workspace_switch = false,

                options = {
                    smoke = {
                        strength = 0.78,
                        turbulence = 0.48,
                        color = 0x00000000,
                        density = 0.88,
                        variation = 0.38,
                    },
                },

                open = {
                    enabled = true,
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 0,
                    options = {
                        smoke = {
                            duration = 1050,
                            direction = "inside",
                            turbulence = 0.52,
                        },
                    },
                },

                close = {
                    enabled = true,
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 0,
                    options = {
                        smoke = {
                            duration = 900,
                            direction = "inside",
                            turbulence = 0.56,
                        },
                    },
                },

                move = {
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 0,
                },

                resize = {
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 0,
                },

                movement = {
                    enabled = true,
                    workspace_movement = true,
                    options = {
                        smoke = {
                            -- Keep the main body attached to the grabbed window,
                            -- but shorten and thin the wake so it clears quickly.
                            drag_follow = 1.0,
                            trail_length = 520,
                            trail_lifetime = 420,
                            trail_thickness = 0.78,

                            -- Faster condensation after the pointer stops.
                            reform = 0.32,
                            settle_speed = 1.55,

                            -- Preserve visible material deformation without
                            -- letting the window dissolve into an oversized cloud.
                            mass = 0.62,
                            roundness = 0.58,
                        },
                    },
                },
            },

            workspace = {
                enabled = true,
                style = "cube",
                effect = "",
                effect_parameters = "{}",
                effect_duration = 0,

                options = {
                    cube = {
                        variant = "inside_out",
                        duration = 900,
                        curve = "qr_smooth",

                        solid = {
                            cube_tilt = 0,
                            zoom = 0.25,
                        },

                        inside_out = {
                            -- Less tilt and retreat than the previous setup:
                            -- the cube remains dimensional without feeling
                            -- like a fast camera lurch.
                            cube_tilt = 4.0,
                            zoom = 0.34,
                        },
                    },
                },
            },
        },
    },
})
