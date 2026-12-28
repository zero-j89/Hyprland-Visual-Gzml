-- ============================================================================
-- AETHER · PRISMATIC RIFT — FULL RICE (DECORATIONS + ANIMATIONS + HYPRIMATE)
-- Hyprland Lua Config + scrolloverview + hyprimate (0.1.0)
-- ============================================================================

-- ----------------------------------------------------------------------------
-- CURVES (BEZIER & CRITICALLY DAMPED SPRING)
-- Defined before hl.animation() calls so every leaf resolves cleanly.
-- ----------------------------------------------------------------------------
hl.curve("rift_glide", {
    type = "bezier",
    points = {
        { 0.16, 1.00 },
        { 0.30, 1.00 },
    },
})

hl.curve("rift_arc", {
    type = "bezier",
    points = {
        { 0.25, 0.85 },
        { 0.20, 1.00 },
    },
})

hl.curve("rift_veil", {
    type = "bezier",
    points = {
        { 0.35, 0.00 },
        { 0.20, 1.00 },
    },
})


-- ----------------------------------------------------------------------------
-- CORE CONFIG: GAPS, BORDERS, PRISMATIC GLASS, GLOW, SHADOW & MISC
-- ----------------------------------------------------------------------------
hl.config({

    general = {
        gaps_in     = 4,
        gaps_out    = 8,
        border_size = 2,

        col = {
            active_border = {
                colors = {
                    "rgba(67E8F9FF)",
                    "rgba(A78BFAFF)",
                    "rgba(F472B6FF)",
                    "rgba(67E8F9FF)",
                },
                angle = 125,
            },

            inactive_border = {
                colors = {
                    "rgba(4C1D9588)",
                    "rgba(1E1B4B66)",
                },
                angle = 125,
            },
        },
    },

    decoration = {
        rounding         = 16,
        rounding_power   = 3.2,
        active_opacity   = 1.0,
        inactive_opacity = 0.89,
        dim_inactive     = true,
        dim_strength     = 0.18,

        wobble = {
            enabled = false,
        },

        -- Prismatic glass refraction for fluid-feeling depth over live motion
        blur = {
            enabled           = true,
            size              = 8,
            passes            = 2,
            brightness        = 0.97,
            contrast          = 1.08,
            noise             = 0.012,
            vibrancy          = 0.56,
            vibrancy_darkness = 0.24,
            ignore_opacity    = true,
            new_optimizations = true,
            special           = false,
            popups            = true,
            xray              = false,
            variant           = "prism",

            glass = {
                refraction = 14.0,
                roughness  = 0.38,
                size       = 190,
            },
        },

        -- Layered violet/indigo drop shadow
        shadow = {
            enabled        = true,
            range          = 26,
            render_power   = 3,
            sharp          = false,
            scale          = 0.99,
            offset         = "0 4",
            color          = 0x775B21B6,
            color_inactive = 0x332E1065,
        },

        -- Inner edge glow (paired with fadeGlow below)
        glow = {
            enabled        = true,
            color          = 0x887C3AED,
            color_inactive = 0x223B0764,
            range          = 18,
            render_power   = 3,
        },

        motion_blur = {
            enabled = false,
        },
    },

    misc = {
        focus_on_activate          = true,
        on_focus_under_fullscreen  = 2,
        initial_workspace_tracking = 1,
        new_float_force_onscreen   = 2,
        float_force_onscreen       = 2,
    },

    -- ------------------------------------------------------------------------
    -- HYPRIMATE PLUGIN (0.1.0): SMOKE + BOUNDED PLANET_HOP
    -- Respects caps: star_density <= 1.0, star_parallax <= 2.0,
    -- solar_vertical_spread <= 2.0, rotation_limit <= 3.14, live_boundary <= 0.3
    -- ------------------------------------------------------------------------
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
                        trail      = 0.36,
                        color      = 0x666D28D9,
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
                            duration  = 500,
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
                            duration  = 500,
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
                            trail_length    = 155,
                            trail_lifetime  = 270,
                            trail_thickness = 1.05,
                            reform          = 0.78,
                            settle_speed    = 2.00,
                            mass            = 0.42,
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

                        duration         = 720,
                        curve            = "ease_in_out",
                        live_boundary    = 0.3,
                        sampling_quality = 2,

                        planet_size            = 0.98,
                        planet_separation      = 4.2,
                        solar_vertical_spread  = 2.0,
                        solar_background_scale = 0.88,
                        planet_coverage        = 0.85,

                        indirect_brightness = 0.52,
                        elevation           = 0.76,
                        fade                = 0.05,

                        rotation_enabled = true,
                        rotation_limit   = 3.14,

                        stars_enabled = true,
                        star_density  = 1.0,
                        star_parallax = 2.0,

                        atmosphere_enabled   = true,
                        atmosphere_intensity = 0.95,
                        atmosphere_thickness = 0.14,

                        lighting_enabled  = true,
                        light_direction_x = -0.85,
                        light_direction_y = 0.35,
                        light_direction_z = 0.65,
                        night_brightness  = 0.18,

                        clouds_enabled = true,
                        cloud_coverage = 0.82,
                        cloud_opacity  = 0.50,
                        cloud_speed    = 0.10,

                        depth_enabled  = true,
                        depth_strength = 0.24,
                        depth_source   = "",
                    },
                },
            },
        },
    },
})

-- ----------------------------------------------------------------------------
-- NATIVE HYPRLAND ANIMATIONS (SPEEDS IN DECISECONDS: 1 = 100MS)
-- ----------------------------------------------------------------------------

-- Windows
hl.animation({ leaf = "windows",     enabled = true, speed = 8,  bezier = "rift_glide", style = "slide" })
hl.animation({ leaf = "windowsIn",   enabled = true, speed = 8,  bezier = "rift_arc",   style = "popin 90%" })
hl.animation({ leaf = "windowsOut",  enabled = true, speed = 7,  bezier = "rift_veil",  style = "gnomed" })


-- Workspaces & special workspaces
hl.animation({ leaf = "workspaces",          enabled = true, speed = 9,  bezier = "rift_glide", style = "slidefade 15%" })
hl.animation({ leaf = "workspacesIn",        enabled = true, speed = 9,  bezier = "rift_arc",   style = "slidefade 15%" })
hl.animation({ leaf = "workspacesOut",       enabled = true, speed = 8,  bezier = "rift_veil",  style = "slidefade 15%" })
hl.animation({ leaf = "specialWorkspace",    enabled = true, speed = 9,  bezier = "rift_glide", style = "slidefadevert -35%" })
hl.animation({ leaf = "specialWorkspaceIn",  enabled = true, speed = 9,  bezier = "rift_arc",   style = "slidefadevert -35%" })
hl.animation({ leaf = "specialWorkspaceOut", enabled = true, speed = 8,  bezier = "rift_veil",  style = "slidefadevert 35%" })

-- Layers
hl.animation({ leaf = "layers",    enabled = true, speed = 7,  bezier = "rift_veil", style = "fade" })
hl.animation({ leaf = "layersIn",  enabled = true, speed = 7,  bezier = "rift_arc",  style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 6,  bezier = "rift_veil", style = "fade" })

-- Fade & glow tree
hl.animation({ leaf = "fade",       enabled = true, speed = 7,  bezier = "rift_veil" })
hl.animation({ leaf = "fadeIn",     enabled = true, speed = 7,  bezier = "rift_arc" })
hl.animation({ leaf = "fadeOut",    enabled = true, speed = 6,  bezier = "rift_veil" })
hl.animation({ leaf = "fadeSwitch", enabled = true, speed = 7,  bezier = "rift_veil" })
hl.animation({ leaf = "fadeShadow", enabled = true, speed = 8,  bezier = "rift_glide" })
hl.animation({ leaf = "fadeGlow",   enabled = true, speed = 9,  bezier = "rift_glide" })
hl.animation({ leaf = "fadeDim",    enabled = true, speed = 8,  bezier = "rift_veil" })
hl.animation({ leaf = "fadeLayers", enabled = true, speed = 7,  bezier = "rift_veil" })
hl.animation({ leaf = "fadePopups", enabled = true, speed = 6,  bezier = "rift_veil" })

-- Borders & angular transitions
hl.animation({ leaf = "border",      enabled = true, speed = 9,  bezier = "rift_glide" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 14, bezier = "rift_glide", style = "once" })
hl.animation({ leaf = "shadowangle", enabled = true, speed = 12, bezier = "rift_glide", style = "once" })
hl.animation({ leaf = "glowangle",   enabled = true, speed = 12, bezier = "rift_glide", style = "once" })

-- Zoom & monitor hotplug
hl.animation({ leaf = "zoomFactor",   enabled = true, speed = 9,  bezier = "rift_glide" })
hl.animation({ leaf = "monitorAdded", enabled = true, speed = 11, bezier = "rift_arc" })

-- ----------------------------------------------------------------------------
-- FLOATING PORTAL & FILE DIALOG RULES
-- ----------------------------------------------------------------------------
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
        name   = "aether-rift-dialog-" .. i,
        match  = m,
        float  = true,
        center = true,
        pin    = true,
    })
end