-- ============================================================================
-- CLEAN HYPRLAND + HYPRIMATE CONFIG (LOW GPU/RAM, SNAPPY TRANSITIONS)
-- ============================================================================

hl.curve("crisp_out", {
    type = "bezier",
    points = {
        { 0.16, 1.00 },
        { 0.28, 1.00 },
    },
})

hl.curve("crisp_fade", {
    type = "bezier",
    points = {
        { 0.35, 0.00 },
        { 0.20, 1.00 },
    },
})

hl.curve("crisp_spring", {
    type = "spring",
    mass = 1,
    stiffness = 220,
    damping = 26,
})

hl.config({
    animations = {
        enabled = true,
        workspace_wraparound = true,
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

        -- 1-pass blur + low fill_amount so it doesn't take half the window or spin GPU hard
        blur = {
            enabled           = true,
            variant           = "fluid_jar",
            size              = 6,
            passes            = 1,
            brightness        = 1.00,
            contrast          = 1.04,
            noise             = 0.010,
            vibrancy          = 0.30,
            vibrancy_darkness = 0.15,
            ignore_opacity    = false,
            new_optimizations = true,
            xray              = false,
            special           = false,
            popups            = false,

            fluid_jar = {
                color       = 0x995328D6,
                distortion  = 6.0,
                fill_amount = 0.22,
                mass        = 1.4,
                precision   = 2.0,
                speed       = 2.2,
                turbulence  = 0.90,
            },
        },

        -- Outer aura via shadow (extends outside window frame)
        shadow = {
            enabled        = true,
            color          = 0x886D28D9,
            color_inactive = 0x332E1065,
            offset         = { 0, 0 },
            range          = 18,
            render_power   = 2,
            scale          = 1.01,
            sharp          = false,
        },

        -- Inner edge glow
        glow = {
            enabled        = true,
            color          = 0x7767E8F9,
            color_inactive = 0x223B2666,
            range          = 12,
            render_power   = 3,
        },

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
                        strength   = 0.85,
                        turbulence = 0.60,
                        trail      = 0.20,
                        color      = 0x667C3AED,
                        density    = 0.75,
                        variation  = 0.40,
                    },
                },
                open = {
                    enabled           = true,
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 220,
                    options = {
                        smoke = {
                            duration   = 280,
                            direction  = "inside",
                            turbulence = 0.55,
                        },
                    },
                },
                close = {
                    enabled           = true,
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 200,
                    options = {
                        smoke = {
                            duration   = 260,
                            direction  = "bottom",
                            turbulence = 0.55,
                        },
                    },
                },
                move = {
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 120,
                },
                resize = {
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 120,
                },
                movement = {
                    enabled            = true,
                    workspace_movement = false,
                    options = {
                        smoke = {
                            drag_follow     = 0.15,
                            trail_length    = 75,
                            trail_lifetime  = 130,
                            trail_thickness = 0.90,
                            reform          = 0.88,
                            settle_speed    = 2.00,
                            mass            = 0.28,
                            roundness       = 0.65,
                        },
                    },
                },
            },
            workspace = {
                enabled           = true,
                style             = "cube",
                effect            = "",
                effect_parameters = "{}",
                effect_duration   = 200,
                options = {
                    cube = {
                        variant  = "inside_out",
                        duration = 360,
                        curve    = "crisp_out",
                        inside_out = {
                            cube_tilt = 5,
                            zoom      = 0.55,
                        },
                    },
                },
            },
        },
    },
})

hl.animation({ leaf = "windows",     enabled = true, speed = 5, spring = "crisp_spring", style = "popin 94%" })
hl.animation({ leaf = "windowsIn",   enabled = true, speed = 5, bezier = "crisp_out",    style = "popin 90%" })
hl.animation({ leaf = "windowsOut",  enabled = true, speed = 4, bezier = "crisp_fade",   style = "popin 94%" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 4, spring = "crisp_spring", style = "slide" })

hl.animation({ leaf = "workspaces",          enabled = true, speed = 6, bezier = "crisp_out",  style = "slidefade 15%" })
hl.animation({ leaf = "workspacesIn",        enabled = true, speed = 6, bezier = "crisp_out",  style = "slidefade 15%" })
hl.animation({ leaf = "workspacesOut",       enabled = true, speed = 5, bezier = "crisp_fade", style = "slidefade 15%" })
hl.animation({ leaf = "specialWorkspace",    enabled = true, speed = 5, bezier = "crisp_out",  style = "slidefadevert -25%" })
hl.animation({ leaf = "specialWorkspaceIn",  enabled = true, speed = 5, bezier = "crisp_out",  style = "slidefadevert -25%" })
hl.animation({ leaf = "specialWorkspaceOut", enabled = true, speed = 5, bezier = "crisp_fade", style = "slidefadevert 25%" })

hl.animation({ leaf = "layers",    enabled = true, speed = 4, bezier = "crisp_fade", style = "fade" })
hl.animation({ leaf = "layersIn",  enabled = true, speed = 4, bezier = "crisp_out",  style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 4, bezier = "crisp_fade", style = "fade" })

hl.animation({ leaf = "fade",       enabled = true, speed = 4, bezier = "crisp_fade" })
hl.animation({ leaf = "fadeIn",     enabled = true, speed = 4, bezier = "crisp_out" })
hl.animation({ leaf = "fadeOut",    enabled = true, speed = 4, bezier = "crisp_fade" })
hl.animation({ leaf = "fadeSwitch", enabled = true, speed = 4, bezier = "crisp_fade" })
hl.animation({ leaf = "fadeShadow", enabled = true, speed = 4, bezier = "crisp_out" })
hl.animation({ leaf = "fadeGlow",   enabled = true, speed = 5, bezier = "crisp_out" })
hl.animation({ leaf = "fadeDim",    enabled = true, speed = 4, bezier = "crisp_fade" })
hl.animation({ leaf = "fadeLayers", enabled = true, speed = 4, bezier = "crisp_fade" })
hl.animation({ leaf = "fadePopups", enabled = true, speed = 4, bezier = "crisp_fade" })
hl.animation({ leaf = "fadeDpms",   enabled = true, speed = 4, bezier = "crisp_fade" })

hl.animation({ leaf = "border",      enabled = true, speed = 5, bezier = "crisp_out" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 6, bezier = "crisp_out", style = "once" })
hl.animation({ leaf = "shadowangle", enabled = true, speed = 6, bezier = "crisp_out", style = "once" })
hl.animation({ leaf = "glowangle",   enabled = true, speed = 6, bezier = "crisp_out", style = "once" })

hl.animation({ leaf = "zoomFactor",   enabled = true, speed = 5, bezier = "crisp_out" })
hl.animation({ leaf = "monitorAdded", enabled = true, speed = 6, bezier = "crisp_out" })