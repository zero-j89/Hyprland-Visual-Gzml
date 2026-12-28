-- ============================================================================
-- DMT · PRISMATIC QUANTUM RIFT — REBUILT UNIFIED RICE
-- Hyprland Lua Config + scrolloverview + hyprimate (0.1.0)
--
-- Combines:
--   * fluid_jar blur for liquid motion in windows + inner glow & prism borders
--   * smoke window animations that clear cleanly without lingering trails
--   * bounded 3D planet_hop workspace transitions with smooth settle
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 1. CUSTOM CURVES (BEZIER & SPRING)
-- ----------------------------------------------------------------------------

hl.curve("rift_smooth", {
    type = "bezier",
    points = {
        { 0.22, 0.82 },
        { 0.24, 1.00 },
    },
})

hl.curve("rift_settle", {
    type = "bezier",
    points = {
        { 0.14, 0.94 },
        { 0.25, 1.00 },
    },
})

hl.curve("rift_fade", {
    type = "bezier",
    points = {
        { 0.36, 0.00 },
        { 0.20, 1.00 },
    },
})

hl.curve("rift_spring", {
    type = "spring",
    mass = 1,
    stiffness = 140,
    damping = 22,
})

-- ----------------------------------------------------------------------------
-- 2. CORE DECORATIONS, FLUID_JAR BLUR, GLOW & BORDERS
-- ----------------------------------------------------------------------------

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
        rounding         = 16,
        rounding_power   = 3.2,
        active_opacity   = 1.0,
        inactive_opacity = 0.94,
        fullscreen_opacity = 1.0,

        dim_inactive = true,
        dim_strength = 0.16,
        dim_special  = 0.22,

        -- Hyprimate handles window/workspace effects; disable native wobble.
        wobble = {
            enabled = false,
        },

        -- Liquid motion inside window blur via fluid_jar
        blur = {
            enabled           = true,
            variant           = "fluid_jar",
            size              = 8,
            passes            = 2,
            brightness        = 1.02,
            contrast          = 1.06,
            noise             = 0.012,
            vibrancy          = 0.42,
            vibrancy_darkness = 0.20,

            ignore_opacity    = true,
            new_optimizations = true,
            xray              = false,
            special           = false,
            popups            = true,
            popups_ignorealpha = 0.2,

            fluid_jar = {
                color       = 0x994B25B8,
                distortion  = 7.5,
                fill_amount = 0.50,
                mass        = 1.6,
                precision   = 2.0,
                speed       = 2.8,
                turbulence  = 1.15,
            },
        },

        -- Layered shadow
        shadow = {
            enabled        = true,
            color          = 0x882E1065,
            color_inactive = 0x44190A3A,
            offset         = { 0, 5 },
            range          = 24,
            render_power   = 3,
            scale          = 0.98,
            sharp          = false,
        },

        -- Inner edge glow (paired with fadeGlow below)
        glow = {
            enabled        = true,
            color          = 0x776D4AFF,
            color_inactive = 0x223B2666,
            range          = 16,
            render_power   = 3,
        },

        -- Keep motion blur light so liquid & smoke stay crisp
        motion_blur = {
            enabled = true,
            samples = 4,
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

    -- ------------------------------------------------------------------------
    -- 3. HYPRIMATE (0.1.0): CLEAN SMOKE + BOUNDED 3D PLANET_HOP
    -- Caps enforced:
    --   star_density <= 1.0 | star_parallax <= 2.0 | solar_vertical_spread <= 2.0
    --   rotation_limit <= 3.14 | live_boundary <= 0.3
    -- ------------------------------------------------------------------------
    plugin = {
        ["hyprimate"] = {

            window = {
                enabled                 = true,
                during_workspace_switch = false,
                style                   = "smoke",

                options = {
                    smoke = {
                        strength   = 1.05,
                        turbulence = 0.78,
                        trail      = 0.35,
                        color      = 0x00000000,
                        density    = 0.95,
                        variation  = 0.50,
                    },
                },

                open = {
                    enabled           = true,
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 360,

                    options = {
                        smoke = {
                            duration   = 500,
                            direction  = "inside",
                            turbulence = 0.65,
                        },
                    },
                },

                close = {
                    enabled           = true,
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 360,

                    options = {
                        smoke = {
                            duration   = 500,
                            direction  = "bottom",
                            turbulence = 0.72,
                        },
                    },
                },

                move = {
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 220,
                },

                resize = {
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 220,
                },

                movement = {
                    enabled            = true,
                    workspace_movement = false,

                    options = {
                        smoke = {
                            drag_follow     = 0.22,
                            trail_length    = 140,
                            trail_lifetime  = 260,
                            trail_thickness = 1.00,
                            reform          = 0.72,
                            settle_speed    = 1.90,
                            mass            = 0.45,
                            roundness       = 0.70,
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

                        duration         = 950,
                        live_boundary    = 0.3,
                        sampling_quality = 2,

                        planet_size            = 0.95,
                        planet_separation      = 4.6,
                        solar_vertical_spread  = 2.0,
                        solar_background_scale = 0.86,
                        planet_coverage        = 0.82,

                        indirect_brightness = 0.48,
                        elevation           = 0.78,
                        fade                = 0.05,

                        rotation_enabled = true,
                        rotation_limit   = 3.14,

                        stars_enabled = true,
                        star_density  = 1.0,
                        star_parallax = 2.0,

                        atmosphere_enabled   = true,
                        atmosphere_intensity = 0.90,
                        atmosphere_thickness = 0.12,

                        lighting_enabled  = true,
                        light_direction_x = -0.85,
                        light_direction_y = 0.35,
                        light_direction_z = 0.65,
                        night_brightness  = 0.20,

                        clouds_enabled = true,
                        cloud_coverage = 0.78,
                        cloud_opacity  = 0.45,
                        cloud_speed    = 0.10,

                        depth_enabled  = true,
                        depth_strength = 0.25,
                        depth_source   = "",
                    },
                },
            },
        },
    },
})

-- ----------------------------------------------------------------------------
-- 4. NATIVE HYPRLAND ANIMATIONS
-- ----------------------------------------------------------------------------

-- Windows
hl.animation({ leaf = "windows",     enabled = true, speed = 8, spring = "rift_spring", style = "popin 95%" })
hl.animation({ leaf = "windowsIn",   enabled = true, speed = 7, bezier = "rift_settle", style = "popin 92%" })
hl.animation({ leaf = "windowsOut",  enabled = true, speed = 7, bezier = "rift_fade",   style = "popin 95%" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 6, bezier = "rift_settle", style = "slide" })

-- Workspaces & special workspaces
hl.animation({ leaf = "workspaces",          enabled = true, speed = 11, bezier = "rift_settle", style = "slidefade" })
hl.animation({ leaf = "workspacesIn",        enabled = true, speed = 11, bezier = "rift_settle", style = "slidefade" })
hl.animation({ leaf = "workspacesOut",       enabled = true, speed = 10, bezier = "rift_fade",   style = "slidefade" })
hl.animation({ leaf = "specialWorkspace",    enabled = true, speed = 10, bezier = "rift_settle", style = "slidefadevert -25%" })
hl.animation({ leaf = "specialWorkspaceIn",  enabled = true, speed = 10, bezier = "rift_settle", style = "slidefadevert -25%" })
hl.animation({ leaf = "specialWorkspaceOut", enabled = true, speed = 9,  bezier = "rift_fade",   style = "slidefadevert 25%" })

-- Layers
hl.animation({ leaf = "layers",    enabled = true, speed = 7, bezier = "rift_fade",   style = "fade" })
hl.animation({ leaf = "layersIn",  enabled = true, speed = 7, bezier = "rift_settle", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 6, bezier = "rift_fade",   style = "fade" })

-- Fade tree
hl.animation({ leaf = "fade",          enabled = true, speed = 6, bezier = "rift_fade" })
hl.animation({ leaf = "fadeIn",        enabled = true, speed = 7, bezier = "rift_settle" })
hl.animation({ leaf = "fadeOut",       enabled = true, speed = 6, bezier = "rift_fade" })
hl.animation({ leaf = "fadeSwitch",    enabled = true, speed = 6, bezier = "rift_smooth" })
hl.animation({ leaf = "fadeShadow",    enabled = true, speed = 7, bezier = "rift_settle" })
hl.animation({ leaf = "fadeGlow",      enabled = true, speed = 8, bezier = "rift_settle" })
hl.animation({ leaf = "fadeDim",       enabled = true, speed = 7, bezier = "rift_fade" })
hl.animation({ leaf = "fadeLayers",    enabled = true, speed = 7, bezier = "rift_fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true, speed = 7, bezier = "rift_settle" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 6, bezier = "rift_fade" })
hl.animation({ leaf = "fadePopups",    enabled = true, speed = 6, bezier = "rift_fade" })
hl.animation({ leaf = "fadePopupsIn",  enabled = true, speed = 6, bezier = "rift_settle" })
hl.animation({ leaf = "fadePopupsOut", enabled = true, speed = 5, bezier = "rift_fade" })
hl.animation({ leaf = "fadeDpms",      enabled = true, speed = 7, bezier = "rift_smooth" })

-- Borders & angular transitions
hl.animation({ leaf = "border",      enabled = true, speed = 8,  bezier = "rift_settle" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 12, bezier = "rift_settle", style = "once" })
hl.animation({ leaf = "shadowangle", enabled = true, speed = 11, bezier = "rift_settle", style = "once" })
hl.animation({ leaf = "glowangle",   enabled = true, speed = 11, bezier = "rift_settle", style = "once" })

-- Zoom & monitor hotplug
hl.animation({ leaf = "zoomFactor",   enabled = true, speed = 9,  bezier = "rift_settle" })
hl.animation({ leaf = "monitorAdded", enabled = true, speed = 10, bezier = "rift_settle" })

-- ----------------------------------------------------------------------------
-- 5. FLOATING PORTAL & FILE DIALOG RULES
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
        name   = "prismatic-rift-dialog-" .. i,
        match  = m,
        float  = true,
        center = true,
        pin    = true,
    })
end