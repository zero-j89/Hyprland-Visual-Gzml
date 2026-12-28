-- ============================================================================
-- DMT · PRISMATIC QUANTUM RIFT — REWORKED ENTRY & SETTLE + LIQUID GLASS
-- Hyprland Lua Config + scrolloverview + hyprimate (0.1.0)
-- ============================================================================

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

hl.curve("prism_settle", {
    type = "bezier",
    points = {
        { 0.14, 0.96 },
        { 0.24, 1.00 },
    },
})

hl.config({

    decoration = {
        rounding         = 16,
        rounding_power   = 3.2,
        active_opacity   = 1.0,
        inactive_opacity = 0.89,
        dim_inactive     = true,
        dim_strength     = 0.16,

        wobble = {
            enabled = false,
        },

        blur = {
            enabled           = true,
            size              = 9,
            passes            = 2,
            brightness        = 0.97,
            contrast          = 1.10,
            noise             = 0.012,
            vibrancy          = 0.60,
            vibrancy_darkness = 0.25,
            ignore_opacity    = true,
            new_optimizations = true,
            special           = false,
            popups            = true,
            xray              = false,
            variant           = "prism",

            glass = {
                refraction = 14.5,
                roughness  = 0.36,
                size       = 200,
            },
        },

        shadow = {
            enabled        = true,
            range          = 28,
            render_power   = 3,
            sharp          = false,
            scale          = 1.0,
            offset         = "0 5",
            color          = 0x664B25A8,
            color_inactive = 0x33231A48,
        },

        glow = {
            enabled        = true,
            color          = 0x775DCCFF,
            color_inactive = 0x223F3677,
            range          = 18,
            render_power   = 3,
        },

        motion_blur = {
            enabled = false,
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
                        trail      = 0.34,
                        color      = 0x664B1A9C,
                        density    = 1.00,
                        variation  = 0.65,
                    },
                },

                open = {
                    enabled           = true,
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 340,

                    options = {
                        smoke = {
                            duration  = 490,
                            direction = "inside",
                        },
                    },
                },

                close = {
                    enabled           = true,
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 340,

                    options = {
                        smoke = {
                            duration  = 490,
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
                            drag_follow     = 0.20,
                            trail_length    = 145,
                            trail_lifetime  = 240,
                            trail_thickness = 1.05,
                            reform          = 0.78,
                            settle_speed    = 2.00,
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

                        duration         = 1050,
                        curve            = "ease_out",
                        live_boundary    = 0.3,
                        sampling_quality = 2,

                        planet_size            = 0.90,
                        planet_separation      = 6.4,
                        solar_vertical_spread  = 2.0,
                        solar_background_scale = 0.78,
                        planet_coverage        = 0.72,

                        indirect_brightness = 0.52,
                        elevation           = 0.85,
                        fade                = 0.04,

                        rotation_enabled = true,
                        rotation_limit   = 3.14,

                        stars_enabled = true,
                        star_density  = 1.0,
                        star_parallax = 2.0,

                        atmosphere_enabled   = true,
                        atmosphere_intensity = 0.95,
                        atmosphere_thickness = 0.14,

                        lighting_enabled  = true,
                        light_direction_x = -0.88,
                        light_direction_y = 0.40,
                        light_direction_z = 0.70,
                        night_brightness  = 0.20,

                        clouds_enabled = true,
                        cloud_coverage = 0.82,
                        cloud_opacity  = 0.50,
                        cloud_speed    = 0.10,

                        depth_enabled  = true,
                        depth_strength = 0.26,
                        depth_source   = "",
                    },
                },
            },
        },
    },
})

-- Windows
hl.animation({ leaf = "windows",     enabled = true, speed = 9, bezier = "prism_settle", style = "slide" })
hl.animation({ leaf = "windowsIn",   enabled = true, speed = 8, bezier = "prism_settle", style = "popin" })
hl.animation({ leaf = "windowsOut",  enabled = true, speed = 8, bezier = "prism_fade",   style = "gnomed" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 8, bezier = "prism_settle", style = "slide" })

-- Workspaces (immediate entry, controlled settle)
hl.animation({ leaf = "workspaces",          enabled = true, speed = 13, bezier = "prism_settle", style = "slidefade" })
hl.animation({ leaf = "workspacesIn",        enabled = true, speed = 13, bezier = "prism_settle", style = "slidefade" })
hl.animation({ leaf = "workspacesOut",       enabled = true, speed = 12, bezier = "prism_fade",   style = "slidefade" })
hl.animation({ leaf = "specialWorkspace",    enabled = true, speed = 13, bezier = "prism_settle", style = "slidefadevert -35%" })
hl.animation({ leaf = "specialWorkspaceIn",  enabled = true, speed = 13, bezier = "prism_settle", style = "slidefadevert -35%" })
hl.animation({ leaf = "specialWorkspaceOut", enabled = true, speed = 12, bezier = "prism_fade",   style = "slidefadevert 35%" })

-- Layers
hl.animation({ leaf = "layers",    enabled = true, speed = 9, bezier = "prism_fade",   style = "fade" })
hl.animation({ leaf = "layersIn",  enabled = true, speed = 9, bezier = "prism_settle", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 8, bezier = "prism_fade",   style = "fade" })

-- Fades
hl.animation({ leaf = "fade",       enabled = true, speed = 8,  bezier = "prism_fade" })
hl.animation({ leaf = "fadeIn",     enabled = true, speed = 8,  bezier = "prism_settle" })
hl.animation({ leaf = "fadeOut",    enabled = true, speed = 8,  bezier = "prism_fade" })
hl.animation({ leaf = "fadeSwitch", enabled = true, speed = 8,  bezier = "prism_fade" })
hl.animation({ leaf = "fadeShadow", enabled = true, speed = 9,  bezier = "prism_settle" })
hl.animation({ leaf = "fadeGlow",   enabled = true, speed = 10, bezier = "prism_settle" })
hl.animation({ leaf = "fadeDim",    enabled = true, speed = 8,  bezier = "prism_fade" })
hl.animation({ leaf = "fadeLayers", enabled = true, speed = 8,  bezier = "prism_fade" })
hl.animation({ leaf = "fadePopups", enabled = true, speed = 7,  bezier = "prism_fade" })

-- Borders & glow angle
hl.animation({ leaf = "border",      enabled = true, speed = 10, bezier = "prism_settle" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 15, bezier = "prism_settle", style = "once" })
hl.animation({ leaf = "shadowangle", enabled = true, speed = 13, bezier = "prism_settle", style = "once" })
hl.animation({ leaf = "glowangle",   enabled = true, speed = 13, bezier = "prism_settle", style = "once" })

-- Zoom & monitors
hl.animation({ leaf = "zoomFactor",   enabled = true, speed = 11, bezier = "prism_settle" })
hl.animation({ leaf = "monitorAdded", enabled = true, speed = 12, bezier = "prism_settle" })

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