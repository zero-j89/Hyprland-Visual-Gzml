-- ============================================================================
-- REWORKED LOW-GPU HYPRLAND + HYPRIMATE CONFIG
-- ============================================================================

hl.curve("rework_snap", {
    type = "bezier",
    points = {
        { 0.15, 1.00 },
        { 0.25, 1.00 },
    },
})

hl.curve("rework_fade", {
    type = "bezier",
    points = {
        { 0.35, 0.00 },
        { 0.20, 1.00 },
    },
})

hl.config({
    animations = {
        enabled = true,
        workspace_wraparound = false,
    },

    general = {
        gaps_in     = 3,
        gaps_out    = 6,
        border_size = 2,
        col = {
            active_border = {
                colors = { "rgba(5DE8E5FF)", "rgba(8D78FFFF)", "rgba(E76CEFFF)" },
                angle  = 45,
            },
            inactive_border = "rgba(494267CC)",
        },
    },

    decoration = {
        rounding         = 14,
        rounding_power   = 3.0,
        active_opacity   = 1.0,
        inactive_opacity = 0.94,
        dim_inactive     = false,

        wobble = {
            enabled = false,
        },

        -- Turned way down: 1 pass, small size, low fluid_jar activity/distortion/fill
        blur = {
            enabled           = true,
            variant           = "fluid_jar",
            size              = 4,
            passes            = 1,
            brightness        = 1.00,
            contrast          = 1.02,
            noise             = 0.008,
            vibrancy          = 0.18,
            vibrancy_darkness = 0.10,
            ignore_opacity    = false,
            new_optimizations = true,
            xray              = false,
            special           = false,
            popups            = false,

            fluid_jar = {
                color       = 0x664B25B8,
                distortion  = 2.0,
                fill_amount = 0.12,
                mass        = 2.5,
                precision   = 1.0,
                speed       = 0.8,
                turbulence  = 0.35,
            },
        },

        -- Outer aura via shadow (extends outside window bounds)
        shadow = {
            enabled        = true,
            color          = 0x776D28D9,
            color_inactive = 0x222E1065,
            offset         = { 0, 0 },
            range          = 16,
            render_power   = 2,
            scale          = 1.01,
            sharp          = false,
        },

        -- Inner edge glow
        glow = {
            enabled        = true,
            color          = 0x6667E8F9,
            color_inactive = 0x183B2666,
            range          = 10,
            render_power   = 2,
        },

        -- Off so spawning multiple windows does not trigger extra motion-blur passes
        motion_blur = {
            enabled = false,
        },
    },

    misc = {
        focus_on_activate            = true,
        on_focus_under_fullscreen    = 2,
        initial_workspace_tracking   = 1,
        new_float_force_onscreen     = 2,
        float_force_onscreen         = 2,
        animate_mouse_windowdragging = true,
        animate_manual_resizes       = true,
        always_follow_on_dnd         = true,
    },

    plugin = {
        ["hyprimate"] = {
            window = {
                enabled                 = true,
                during_workspace_switch = false,
                style                   = "smoke",
                options = {
                    smoke = {
                        strength   = 0.70,
                        turbulence = 0.45,
                        trail      = 0.15,
                        color      = 0x557C3AED,
                        density    = 0.65,
                        variation  = 0.30,
                    },
                },
                open = {
                    enabled           = true,
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 180,
                    options = {
                        smoke = {
                            duration   = 220,
                            direction  = "inside",
                            turbulence = 0.40,
                        },
                    },
                },
                close = {
                    enabled           = true,
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 160,
                    options = {
                        smoke = {
                            duration   = 200,
                            direction  = "bottom",
                            turbulence = 0.45,
                        },
                    },
                },
                move = {
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 100,
                },
                resize = {
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 100,
                },
                movement = {
                    enabled            = true,
                    workspace_movement = false,
                    options = {
                        smoke = {
                            drag_follow     = 0.12,
                            trail_length    = 60,
                            trail_lifetime  = 100,
                            trail_thickness = 0.85,
                            reform          = 0.90,
                            settle_speed    = 2.00,
                            mass            = 0.25,
                            roundness       = 0.60,
                        },
                    },
                },
            },
            workspace = {
                enabled           = true,
                style             = "cube",
                effect            = "",
                effect_parameters = "{}",
                effect_duration   = 180,
                options = {
                    cube = {
                        variant  = "inside_out",
                        duration = 320,
                        curve    = "rework_snap",
                        inside_out = {
                            cube_tilt = 4,
                            zoom      = 0.60,
                        },
                    },
                },
            },
        },
    },
})

-- Reworked window animations (crisp, non-overlapping speeds)
hl.animation({ leaf = "windows",     enabled = true, speed = 4, bezier = "rework_snap", style = "slide" })
hl.animation({ leaf = "windowsIn",   enabled = true, speed = 4, bezier = "rework_snap", style = "slide" })
hl.animation({ leaf = "windowsOut",  enabled = true, speed = 3, bezier = "rework_fade", style = "slide" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 3, bezier = "rework_snap", style = "slide" })

-- Workspaces & special workspaces
hl.animation({ leaf = "workspaces",          enabled = true, speed = 5, bezier = "rework_snap", style = "slidefade 15%" })
hl.animation({ leaf = "workspacesIn",        enabled = true, speed = 5, bezier = "rework_snap", style = "slidefade 15%" })
hl.animation({ leaf = "workspacesOut",       enabled = true, speed = 4, bezier = "rework_fade", style = "slidefade 15%" })
hl.animation({ leaf = "specialWorkspace",    enabled = true, speed = 4, bezier = "rework_snap", style = "slidefadevert -25%" })
hl.animation({ leaf = "specialWorkspaceIn",  enabled = true, speed = 4, bezier = "rework_snap", style = "slidefadevert -25%" })
hl.animation({ leaf = "specialWorkspaceOut", enabled = true, speed = 4, bezier = "rework_fade", style = "slidefadevert 25%" })

-- Layers
hl.animation({ leaf = "layers",    enabled = true, speed = 4, bezier = "rework_fade", style = "fade" })
hl.animation({ leaf = "layersIn",  enabled = true, speed = 4, bezier = "rework_snap", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 3, bezier = "rework_fade", style = "fade" })

-- Fades & edge lighting
hl.animation({ leaf = "fade",       enabled = true, speed = 3, bezier = "rework_fade" })
hl.animation({ leaf = "fadeIn",     enabled = true, speed = 3, bezier = "rework_snap" })
hl.animation({ leaf = "fadeOut",    enabled = true, speed = 3, bezier = "rework_fade" })
hl.animation({ leaf = "fadeSwitch", enabled = true, speed = 3, bezier = "rework_fade" })
hl.animation({ leaf = "fadeShadow", enabled = true, speed = 3, bezier = "rework_snap" })
hl.animation({ leaf = "fadeGlow",   enabled = true, speed = 4, bezier = "rework_snap" })
hl.animation({ leaf = "fadeDim",    enabled = true, speed = 3, bezier = "rework_fade" })
hl.animation({ leaf = "fadeLayers", enabled = true, speed = 3, bezier = "rework_fade" })
hl.animation({ leaf = "fadePopups", enabled = true, speed = 3, bezier = "rework_fade" })
hl.animation({ leaf = "fadeDpms",   enabled = true, speed = 3, bezier = "rework_fade" })

-- Borders & angles
hl.animation({ leaf = "border",      enabled = true, speed = 4, bezier = "rework_snap" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 5, bezier = "rework_snap", style = "once" })
hl.animation({ leaf = "shadowangle", enabled = true, speed = 5, bezier = "rework_snap", style = "once" })
hl.animation({ leaf = "glowangle",   enabled = true, speed = 5, bezier = "rework_snap", style = "once" })

-- Zoom & monitors
hl.animation({ leaf = "zoomFactor",   enabled = true, speed = 4, bezier = "rework_snap" })
hl.animation({ leaf = "monitorAdded", enabled = true, speed = 5, bezier = "rework_snap" })