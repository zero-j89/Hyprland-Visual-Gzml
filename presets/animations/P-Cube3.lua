-- Quantum Rift — Hyprland 0.57.2 + Hyprimate 0.1.0
-- Main animation / decoration configuration.
-- Swarm and Bubble are intentionally excluded.
-- Load after Hyprimate has registered its configuration options.

-- The visual combination is deliberate:
--   * Hyprimate Smoke handles window open/close/move/resize.
--   * Smoke's movement core is pulled tightly toward the dragged window.
--   * Hyprland's Fluid Jar blur adds a separate 2D liquid simulation
--     inside translucent/background-blurred window regions.
-- Hyprimate exposes one built-in window.style at a time; Smoke and Liquid
-- cannot be stacked as two simultaneous built-in window materials.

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
-- Speed is in deciseconds: 10 = 1000 ms.
-- windowsMove covers moving, mouse dragging and resizing.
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

-- Native workspace motion remains enabled beneath the Hyprimate cube transition.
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
            active_border = {
                colors = { 0xffb45cff, 0xff35eaff },
                angle = 35,
            },
            inactive_border = 0xff302746,
        },
    },

    misc = {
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

        -- Real Hyprland 2D fluid simulation behind blurred window regions.
        -- This is the liquid layer; Hyprimate Smoke remains the window material.
        blur = {
            enabled = true,
            size = 9,
            passes = 3,
            brightness = 1.03,
            contrast = 1.08,
            noise = 0.012,
            vibrancy = 0.28,
            vibrancy_darkness = 0.14,
            ignore_opacity = true,
            new_optimizations = true,
            popups = true,
            popups_ignorealpha = 0.15,
            special = true,
            variant = "fluid_jar",
            fluid_jar = {
                color = 0xAA20D8FF,
                distortion = 9.2,
                fill_amount = 0.46,
                mass = 2.0,
                precision = 2.5,
                speed = 4.4,
                turbulence = 2.35,
            },
        },

        shadow = {
            enabled = true,
            color = 0xD0000000,
            color_inactive = 0x85000000,
            range = 30,
            render_power = 3,
            offset = { 0, 9 },
            scale = 0.96,
            sharp = false,
        },

        glow = {
            enabled = true,
            color = 0x995F2DFF,
            color_inactive = 0x333B1D70,
            range = 16,
            render_power = 3,
        },

        motion_blur = {
            enabled = true,
            samples = 8,
        },

        -- Hyprimate replaces native wobble. Do not enable both.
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
                        -- Stronger, more layered smoke; variation keeps it organic.
                        strength = 1.35,
                        turbulence = 0.96,
                        trail = 0.88,
                        color = 0xAA7628FF,
                        density = 1.65,
                        variation = 0.92,
                    },
                },

                open = {
                    enabled = true,
                    options = {
                        smoke = {
                            duration = 1750,
                            direction = "inside",
                        },
                    },
                },

                close = {
                    enabled = true,
                    options = {
                        smoke = {
                            duration = 1950,
                            direction = "inside",
                        },
                    },
                },

                -- Empty effect paths deliberately use the selected built-in style.
                move = {
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 350,
                },

                resize = {
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 350,
                },

                movement = {
                    enabled = true,
                    workspace_movement = true,
                    options = {
                        smoke = {
                            -- Maximum follow: keep the smoke mass attached to the
                            -- dragged window instead of letting it lag far behind.
                            drag_follow = 1.0,
                            trail_length = 1100,
                            trail_lifetime = 1700,
                            trail_thickness = 1.65,
                            reform = 0.82,
                            settle_speed = 0.82,
                            mass = 0.48,
                            roundness = 0.88,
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
                            zoom = 0.62,
                        },
                    },
                },
            },
        },
    },
})
