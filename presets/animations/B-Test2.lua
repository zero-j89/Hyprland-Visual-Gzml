-- ============================================================
-- DMT · PRISMATIC QUANTUM RIFT — MULTI-HOP + SPIN + DIRECTION
-- Hyprland Lua Config + scrolloverview + hyprimate (0.1.0)
-- ============================================================

hl.curve("prism_smooth", {
    type = "bezier",
    points = {
        { 0.22, 1.00 },
        { 0.36, 1.00 },
    },
})

hl.curve("prism_decel", {
    type = "bezier",
    points = {
        { 0.12, 0.82 },
        { 0.22, 1.00 },
    },
})

hl.curve("prism_fade", {
    type = "bezier",
    points = {
        { 0.40, 0.00 },
        { 0.20, 1.00 },
    },
})

hl.config({

    decoration = {
        rounding         = 16,
        rounding_power   = 3.2,
        active_opacity   = 1.0,
        inactive_opacity = 0.90,
        dim_inactive     = true,
        dim_strength     = 0.16,

        wobble = {
            enabled = false,
        },

        blur = {
            enabled           = true,
            size              = 8,
            passes            = 2,
            brightness        = 0.98,
            contrast          = 1.08,
            noise             = 0.012,
            vibrancy          = 0.55,
            vibrancy_darkness = 0.25,
            ignore_opacity    = true,
            new_optimizations = true,
            special           = false,
            popups            = false,
            xray              = false,
            variant           = "prism",

            glass = {
                refraction = 13.0,
                roughness  = 0.42,
                size       = 180,
            },
        },

        shadow = {
            enabled        = true,
            range          = 26,
            render_power   = 3,
            sharp          = false,
            scale          = 1.0,
            offset         = { 0, 4 },
            color          = 0x664B25A8,
            color_inactive = 0x33231A48,
        },

        glow = {
            enabled        = true,
            color          = 0x775DCCFF,
            color_inactive = 0x223F3677,
            range          = 14,
            render_power   = 3,
        },

        motion_blur = {
            enabled = true,
        },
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
                angle = 40,
            },

            inactive_border = {
                colors = {
                    "rgba(494267FF)",
                    "rgba(29243EFF)",
                },
                angle = 40,
            },
        },
    },

    misc = {
        focus_on_activate          = true,
        on_focus_under_fullscreen  = 2,
        initial_workspace_tracking = 1,
        new_float_force_onscreen   = 2,
        float_force_onscreen       = 2,
    },

    plugin = {
        hyprimate = {
            window = {
                enabled                 = true,
                during_workspace_switch = false,
                style                   = "smoke",

                options = {
                    smoke = {
                        strength   = 1.15,
                        turbulence = 0.85,
                        trail      = 0.42,
                        color      = 0x664B1A9C,
                        density    = 1.00,
                        variation  = 0.65,
                    },
                },

                open = {
                    enabled           = true,
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 320,

                    options = {
                        smoke = {
                            duration  = 520,
                            direction = "inside",
                        },
                    },
                },

                close = {
                    enabled           = true,
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 320,

                    options = {
                        smoke = {
                            duration  = 520,
                            direction = "bottom",
                        },
                    },
                },

                move = {
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 180,
                },

                resize = {
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 180,
                },

                movement = {
                    enabled            = true,
                    workspace_movement = false,

                    options = {
                        smoke = {
                            drag_follow     = 0.22,
                            trail_length    = 165,
                            trail_lifetime  = 290,
                            trail_thickness = 1.05,
                            reform          = 0.75,
                            settle_speed    = 1.95,
                            mass            = 0.40,
                            roundness       = 0.65,
                        },
                    },
                },
            },

            workspace = {
                enabled           = true,
                style             = "planet_hop",
                effect            = "",
                effect_parameters = "{}",
                effect_duration   = 0,

                options = {
                    planet_hop = {
                        window_mode   = "surface",
                        overlay_mode  = "world",
                        planet_layout = "solar_system",

                        duration         = 850,
                        curve            = "ease_in_out",
                        live_boundary    = 0.2,
                        sampling_quality = 2,

                        planet_size            = 0.92,
                        planet_separation      = 2.6,
                        solar_vertical_spread  = 2.0,
                        solar_background_scale = 0.94,
                        planet_coverage        = 0.90,

                        indirect_brightness = 0.65,
                        elevation           = 0.92,
                        fade                = 0.01,

                        rotation_enabled = true,
                        rotation_limit   = 3.10,

                        stars_enabled = true,
                        star_density  = 1.0,
                        star_parallax = 2.0,

                        atmosphere_enabled   = true,
                        atmosphere_intensity = 0.75,
                        atmosphere_thickness = 0.24,

                        lighting_enabled  = true,
                        light_direction_x = -0.55,
                        light_direction_y = 0.65,
                        light_direction_z = 0.80,
                        night_brightness  = 0.24,

                        clouds_enabled = true,
                        cloud_coverage = 0.82,
                        cloud_opacity  = 0.50,
                        cloud_speed    = 0.1,

                        depth_enabled  = true,
                        depth_strength = 0.32,
                        depth_source   = "",
                    },
                },
            },
        },
    },
})

-- Windows
hl.animation({ leaf = "windows",     enabled = true, speed = 8, bezier = "prism_smooth", style = "slide" })
hl.animation({ leaf = "windowsIn",   enabled = true, speed = 7, bezier = "prism_decel",  style = "popin" })
hl.animation({ leaf = "windowsOut",  enabled = true, speed = 7, bezier = "prism_smooth", style = "gnomed" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 7, bezier = "prism_smooth", style = "slide" })

-- Workspaces (varied directional styles)
hl.animation({ leaf = "workspaces",          enabled = true, speed = 9, bezier = "prism_smooth", style = "slidefade" })
hl.animation({ leaf = "workspacesIn",        enabled = true, speed = 9, bezier = "prism_decel",  style = "slidevert" })
hl.animation({ leaf = "workspacesOut",       enabled = true, speed = 9, bezier = "prism_fade",   style = "slidefade" })
hl.animation({ leaf = "specialWorkspace",    enabled = true, speed = 9, bezier = "prism_smooth", style = "slidefadevert -35%" })
hl.animation({ leaf = "specialWorkspaceIn",  enabled = true, speed = 9, bezier = "prism_decel",  style = "slidefadevert -35%" })
hl.animation({ leaf = "specialWorkspaceOut", enabled = true, speed = 8, bezier = "prism_fade",   style = "slidefadevert 35%" })

-- Layers
hl.animation({ leaf = "layers",    enabled = true, speed = 8, bezier = "prism_fade",   style = "fade" })
hl.animation({ leaf = "layersIn",  enabled = true, speed = 8, bezier = "prism_decel",  style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 7, bezier = "prism_smooth", style = "fade" })

-- Fades
hl.animation({ leaf = "fade",       enabled = true, speed = 7, bezier = "prism_fade" })
hl.animation({ leaf = "fadeIn",     enabled = true, speed = 8, bezier = "prism_decel" })
hl.animation({ leaf = "fadeOut",    enabled = true, speed = 7, bezier = "prism_smooth" })
hl.animation({ leaf = "fadeSwitch", enabled = true, speed = 8, bezier = "prism_fade" })
hl.animation({ leaf = "fadeShadow", enabled = true, speed = 8, bezier = "prism_smooth" })
hl.animation({ leaf = "fadeGlow",   enabled = true, speed = 9, bezier = "prism_smooth" })
hl.animation({ leaf = "fadeDim",    enabled = true, speed = 8, bezier = "prism_fade" })
hl.animation({ leaf = "fadeLayers", enabled = true, speed = 8, bezier = "prism_fade" })
hl.animation({ leaf = "fadePopups", enabled = true, speed = 7, bezier = "prism_fade" })

-- Borders & glow angle
hl.animation({ leaf = "border",      enabled = true, speed = 9,  bezier = "prism_smooth" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 14, bezier = "prism_smooth", style = "once" })
hl.animation({ leaf = "shadowangle", enabled = true, speed = 12, bezier = "prism_smooth", style = "once" })
hl.animation({ leaf = "glowangle",   enabled = true, speed = 12, bezier = "prism_smooth", style = "once" })

-- Zoom & monitors
hl.animation({ leaf = "zoomFactor",   enabled = true, speed = 10, bezier = "prism_smooth" })
hl.animation({ leaf = "monitorAdded", enabled = true, speed = 12, bezier = "prism_decel" })

-- Portal & file dialogs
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