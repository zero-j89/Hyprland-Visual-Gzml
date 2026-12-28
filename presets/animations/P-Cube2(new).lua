-- Quantum Rift — Hyprland 0.57.2 + Hyprimate 0.1.0
-- Main animation / decoration configuration.
-- Swarm and Bubble are intentionally not used.
-- Load this after Hyprimate has been loaded and registered its config options.

-- -----------------------------------------------------------------------------
-- Motion curves
-- -----------------------------------------------------------------------------

hl.curve("rift-window", {
    type = "bezier",
    points = { { 0.18, 0.82 }, { 0.22, 1.00 } },
})

hl.curve("rift-enter", {
    type = "bezier",
    points = { { 0.16, 1.00 }, { 0.30, 1.00 } },
})

hl.curve("rift-exit", {
    type = "bezier",
    points = { { 0.70, 0.00 }, { 0.84, 0.00 } },
})

hl.curve("rift-workspace", {
    type = "bezier",
    points = { { 0.20, 0.85 }, { 0.18, 1.00 } },
})

hl.curve("rift-fade", {
    type = "bezier",
    points = { { 0.35, 0.00 }, { 0.20, 1.00 } },
})

-- -----------------------------------------------------------------------------
-- Native Hyprland animations
-- Speed is in deciseconds (1 = 100 ms).
-- windowsMove covers ordinary movement, mouse dragging and resizing.
-- -----------------------------------------------------------------------------

hl.animation({ leaf = "windows", enabled = true, speed = 8, bezier = "rift-window", style = "slide" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 10, bezier = "rift-enter", style = "popin" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 7, bezier = "rift-exit", style = "slide" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 7, bezier = "rift-window" })

hl.animation({ leaf = "layers", enabled = true, speed = 8, bezier = "rift-fade", style = "fade" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 9, bezier = "rift-enter", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 7, bezier = "rift-exit", style = "fade" })

hl.animation({ leaf = "fade", enabled = true, speed = 7, bezier = "rift-fade" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 9, bezier = "rift-enter" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 7, bezier = "rift-exit" })
hl.animation({ leaf = "fadeSwitch", enabled = true, speed = 6, bezier = "rift-fade" })
hl.animation({ leaf = "fadeShadow", enabled = true, speed = 6, bezier = "rift-fade" })
hl.animation({ leaf = "fadeGlow", enabled = true, speed = 7, bezier = "rift-fade" })
hl.animation({ leaf = "fadeDim", enabled = true, speed = 8, bezier = "rift-fade" })
hl.animation({ leaf = "fadeLayers", enabled = true, speed = 8, bezier = "rift-fade" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 9, bezier = "rift-enter" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 7, bezier = "rift-exit" })
hl.animation({ leaf = "fadePopups", enabled = true, speed = 7, bezier = "rift-fade" })
hl.animation({ leaf = "fadePopupsIn", enabled = true, speed = 8, bezier = "rift-enter" })
hl.animation({ leaf = "fadePopupsOut", enabled = true, speed = 6, bezier = "rift-exit" })
hl.animation({ leaf = "fadeDpms", enabled = true, speed = 8, bezier = "rift-fade" })

hl.animation({ leaf = "workspaces", enabled = true, speed = 12, bezier = "rift-workspace", style = "slidefade" })
hl.animation({ leaf = "workspacesIn", enabled = true, speed = 12, bezier = "rift-workspace", style = "slidefade" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 12, bezier = "rift-workspace", style = "slidefade" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 10, bezier = "rift-workspace", style = "slidefade" })
hl.animation({ leaf = "specialWorkspaceIn", enabled = true, speed = 10, bezier = "rift-enter", style = "slidefade" })
hl.animation({ leaf = "specialWorkspaceOut", enabled = true, speed = 8, bezier = "rift-exit", style = "slidefade" })

hl.animation({ leaf = "zoomFactor", enabled = true, speed = 9, bezier = "rift-window" })
hl.animation({ leaf = "border", enabled = true, speed = 8, bezier = "rift-fade" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 8, bezier = "rift-fade", style = "once" })
hl.animation({ leaf = "shadowangle", enabled = true, speed = 8, bezier = "rift-fade", style = "once" })
hl.animation({ leaf = "glowangle", enabled = true, speed = 8, bezier = "rift-fade", style = "once" })
hl.animation({ leaf = "monitorAdded", enabled = true, speed = 10, bezier = "rift-enter" })

-- -----------------------------------------------------------------------------
-- Native Hyprland configuration + Hyprimate
-- -----------------------------------------------------------------------------

hl.config({
    general = {
        border_size = 2,
        gaps_in = 7,
        gaps_out = 14,
        gaps_workspaces = 10,
        resize_on_border = true,
        col = {
            active_border = 0xffb45cff,
            inactive_border = 0xff302746,
        },
    },

    misc = {
        -- These explicitly enable animated manual resizing and mouse dragging.
        animate_manual_resizes = true,
        animate_mouse_windowdragging = true,
    },

    decoration = {
        rounding = 13,
        rounding_power = 3.2,
        active_opacity = 1.0,
        inactive_opacity = 0.96,
        fullscreen_opacity = 1.0,
        dim_inactive = true,
        dim_strength = 0.10,

        -- Prism blur: refractive background glass with controlled softness.
        blur = {
            enabled = true,
            size = 8,
            passes = 3,
            brightness = 1.04,
            contrast = 1.06,
            noise = 0.012,
            vibrancy = 0.22,
            vibrancy_darkness = 0.12,
            ignore_opacity = true,
            new_optimizations = true,
            popups = true,
            special = true,
            variant = "prism",
            glass = {
                refraction = 14.0,
                roughness = 0.28,
                size = 46.0,
            },
        },

        shadow = {
            enabled = true,
            color = 0xc9000000,
            color_inactive = 0x85000000,
            range = 28,
            render_power = 3,
            offset = { 0, 8 },
            scale = 0.96,
            sharp = false,
        },

        glow = {
            enabled = true,
            color = 0x995f24ff,
            color_inactive = 0x333b1d70,
            range = 14,
            render_power = 3,
        },

        motion_blur = {
            enabled = true,
            samples = 8,
        },

        -- Hyprimate replaces native wobble; keep this disabled.
        wobble = {
            enabled = false,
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
                        strength = 0.92,
                        turbulence = 0.78,
                        trail = 0.52,
                        color = 0x805b32ff,
                        density = 1.12,
                        variation = 0.42,
                        direction = "inside",
                    },
                },

                open = {
                    enabled = true,
                    options = {
                        smoke = {
                            duration = 1250,
                            direction = "inside",
                        },
                    },
                },

                close = {
                    enabled = true,
                    options = {
                        smoke = {
                            duration = 1450,
                            direction = "bottom",
                        },
                    },
                },

                move = {
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 420,
                },

                resize = {
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 420,
                },

                movement = {
                    enabled = true,
                    workspace_movement = true,
                    options = {
                        smoke = {
                            drag_follow = 0.72,
                            trail_length = 420,
                            trail_lifetime = 900,
                            trail_thickness = 1.12,
                            reform = 0.58,
                            settle_speed = 1.08,
                            mass = 0.68,
                            roundness = 0.76,
                        },
                    },
                },
            },

            workspace = {
                enabled = true,
                style = "cube",
                effect = "",
                effect_parameters = "{}",
                effect_duration = 600,
                options = {
                    cube = {
    variant = "inside_out",
    duration = 1100,
    curve = "rift-workspace",
    inside_out = {
        cube_tilt = 7,
        zoom = 0.22,
    },
},
                },
            },
        },
    },
})
