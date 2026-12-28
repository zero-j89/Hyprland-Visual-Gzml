-- ============================================================================
-- SLIDE/SLIDEFADE WINDOWS + FLUID_JAR LIQUID + GLOW + FAST SMOKE + CUBE
-- Hyprland Lua Config + hyprimate (0.1.0) — Low GPU & RAM Profile
-- ============================================================================

hl.curve("fast_settle", {
    type = "bezier",
    points = {
        { 0.16, 1.00 },
        { 0.28, 1.00 },
    },
})

hl.curve("fast_fade", {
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
                colors = {
                    "rgba(5DE8E5FF)",
                    "rgba(8D78FFFF)",
                    "rgba(E76CEFFF)",
                    "rgba(5DE8E5FF)",
                },
                angle = 45,
            },

            inactive_border = {
                colors = {
                    "rgba(494267CC)",
                    "rgba(29243EAA)",
                },
                angle = 45,
            },
        },
    },

    decoration = {
        rounding         = 14,
        rounding_power   = 3.0,
        active_opacity   = 1.0,
        inactive_opacity = 0.92,
        dim_inactive     = false,

        wobble = {
            enabled = false,
        },

        -- Liquid motion in windows via fluid_jar (1 pass for low GPU/RAM overhead)
        blur = {
            enabled            = true,
            variant            = "fluid_jar",
            size               = 6,
            passes             = 1,
            brightness         = 1.02,
            contrast           = 1.06,
            noise              = 0.010,
            vibrancy           = 0.38,
            vibrancy_darkness  = 0.18,
            ignore_opacity     = true,
            new_optimizations  = true,
            xray               = false,
            special            = false,
            popups             = false,

            fluid_jar = {
                color       = 0x994B25B8,
                distortion  = 7.2,
                fill_amount = 0.50,
                mass        = 1.5,
                precision   = 2.0,
                speed       = 2.6,
                turbulence  = 1.10,
            },
        },

        -- Window shadow
        shadow = {
            enabled        = true,
            color          = 0x772E1065,
            color_inactive = 0x33190A3A,
            offset         = { 0, 4 },
            range          = 16,
            render_power   = 2,
            scale          = 0.98,
            sharp          = false,
        },

        -- Inner window glow
        glow = {
            enabled        = true,
            color          = 0x776D4AFF,
            color_inactive = 0x223B2666,
            range          = 14,
            render_power   = 3,
        },

        -- Disabled to keep GPU sample cost low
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
                        trail      = 0.22,
                        color      = 0x00000000,
                        density    = 0.75,
                        variation  = 0.40,
                    },
                },

                open = {
                    enabled           = true,
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 240,

                    options = {
                        smoke = {
                            duration   = 300,
                            direction  = "inside",
                            turbulence = 0.55,
                        },
                    },
                },

                close = {
                    enabled           = true,
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 220,

                    options = {
                        smoke = {
                            duration   = 280,
                            direction  = "bottom",
                            turbulence = 0.60,
                        },
                    },
                },

                move = {
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 140,
                },

                resize = {
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 140,
                },

                movement = {
                    enabled            = true,
                    workspace_movement = false,

                    options = {
                        smoke = {
                            drag_follow     = 0.15,
                            trail_length    = 80,
                            trail_lifetime  = 140,
                            trail_thickness = 0.90,
                            reform          = 0.88,
                            settle_speed    = 2.00,
                            mass            = 0.30,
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
                effect_duration   = 240,

                options = {
                    cube = {
                        variant  = "inside_out",
                        duration = 420,
                        curve    = "fast_settle",

                        inside_out = {
                            cube_tilt = 5,
                            zoom      = 0.52,
                        },
                    },
                },
            },
        },
    },
})

-- Window animations using slide / slidefade instead of popin
hl.animation({ leaf = "windows",     enabled = true, speed = 5, bezier = "fast_settle", style = "slide" })
hl.animation({ leaf = "windowsIn",   enabled = true, speed = 5, bezier = "fast_settle", style = "slidefade" })
hl.animation({ leaf = "windowsOut",  enabled = true, speed = 4, bezier = "fast_fade",   style = "slidefade" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 4, bezier = "fast_settle", style = "slide" })

hl.animation({ leaf = "workspaces",          enabled = true, speed = 6, bezier = "fast_settle", style = "slidefade" })
hl.animation({ leaf = "workspacesIn",        enabled = true, speed = 6, bezier = "fast_settle", style = "slidefade" })
hl.animation({ leaf = "workspacesOut",       enabled = true, speed = 5, bezier = "fast_fade",   style = "slidefade" })
hl.animation({ leaf = "specialWorkspace",    enabled = true, speed = 5, bezier = "fast_settle", style = "slidefadevert -25%" })
hl.animation({ leaf = "specialWorkspaceIn",  enabled = true, speed = 5, bezier = "fast_settle", style = "slidefadevert -25%" })
hl.animation({ leaf = "specialWorkspaceOut", enabled = true, speed = 5, bezier = "fast_fade",   style = "slidefadevert 25%" })

hl.animation({ leaf = "layers",    enabled = true, speed = 5, bezier = "fast_fade",   style = "fade" })
hl.animation({ leaf = "layersIn",  enabled = true, speed = 5, bezier = "fast_settle", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 4, bezier = "fast_fade",   style = "fade" })

hl.animation({ leaf = "fade",          enabled = true, speed = 4, bezier = "fast_fade" })
hl.animation({ leaf = "fadeIn",        enabled = true, speed = 4, bezier = "fast_settle" })
hl.animation({ leaf = "fadeOut",       enabled = true, speed = 4, bezier = "fast_fade" })
hl.animation({ leaf = "fadeSwitch",    enabled = true, speed = 4, bezier = "fast_fade" })
hl.animation({ leaf = "fadeShadow",    enabled = true, speed = 4, bezier = "fast_settle" })
hl.animation({ leaf = "fadeGlow",      enabled = true, speed = 5, bezier = "fast_settle" })
hl.animation({ leaf = "fadeDim",       enabled = true, speed = 4, bezier = "fast_fade" })
hl.animation({ leaf = "fadeLayers",    enabled = true, speed = 4, bezier = "fast_fade" })
hl.animation({ leaf = "fadePopups",    enabled = true, speed = 4, bezier = "fast_fade" })
hl.animation({ leaf = "fadeDpms",      enabled = true, speed = 4, bezier = "fast_fade" })

hl.animation({ leaf = "border",      enabled = true, speed = 5, bezier = "fast_settle" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 6, bezier = "fast_settle", style = "once" })
hl.animation({ leaf = "shadowangle", enabled = true, speed = 6, bezier = "fast_settle", style = "once" })
hl.animation({ leaf = "glowangle",   enabled = true, speed = 6, bezier = "fast_settle", style = "once" })

hl.animation({ leaf = "zoomFactor",   enabled = true, speed = 5, bezier = "fast_settle" })
hl.animation({ leaf = "monitorAdded", enabled = true, speed = 6, bezier = "fast_settle" })

local dialog_matches = {
    { class = [[xdg-desktop-portal-gtk]] },
    { class = [[xdg-desktop-portal-kde]] },
    { class = [[xdg-desktop-portal-gnome]] },
    { class = [[org.freedesktop.impl.portal.desktop.gtk]] },
    { class = [[org.freedesktop.impl.portal.desktop.kde]] },
    { title = [[^Open File.*]] },
    { title = [[^Save As.*]] },
    { title = [[^Save File.*]] },
    { title = [[^Save.*]] },
    { title = [[^Open.*]] },
    { title = [[^File Upload.*]] },
    { title = [[^Choose.*]] },
    { title = [[^Select.*]] },
    { title = [[^Import.*]] },
    { title = [[^Export.*]] },
}

for i, m in ipairs(dialog_matches) do
    hl.window_rule({
        name   = "prismatic-rift-dialog-" .. i,
        match  = m,
        float  = true,
        center = true,
        pin    = true,
    })
end