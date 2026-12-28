-- ============================================================
-- GZML · QUANTUM RIFT — DECORATIONS & ANIMATIONS (LUA)
-- Native Hyprland + Hyprimate (smoke + planet_hop)
-- ============================================================

hl.config({

    -- --------------------------------------------------------
    -- GAPS & BORDERS
    -- --------------------------------------------------------
    general = {
        gaps_in     = 2,
        gaps_out    = 4,
        border_size = 2,

        col = {
            active_border = {
                colors = { "rgba(B06AFFee)", "rgba(5A1A9Ccc)" },
                angle  = 135,
            },
            inactive_border = "rgba(4A1A8C66)",
        },
    },

    -- --------------------------------------------------------
    -- ROUNDING, INNER GLOW, SHADOW & BLUR
    -- --------------------------------------------------------
    decoration = {
        rounding         = 12,
        active_opacity   = 1.0,
        inactive_opacity = 0.92,
        dim_inactive     = true,
        dim_strength     = 0.24,

        wobble = {
            enabled = false,
        },

        -- Explicit inner glow (disabled by default in Hyprland)
        glow = {
            enabled        = true,
            range          = 14,
            color          = 0xAA9D4EDD,
            color_inactive = 0x333C1666,
        },

        shadow = {
            enabled        = true,
            color          = 0x885A1A9C,
            color_inactive = 0x44361266,
            range          = 18,
            render_power   = 3,
            offset         = { 0, 0 },
            scale          = 0.98,
        },

        blur = {
            enabled           = true,
            variant           = "prism",
            size              = 4,
            passes            = 2,
            brightness        = 0.98,
            contrast          = 0.94,
            vibrancy          = 0.22,
            noise             = 0.008,
            ignore_opacity    = true,
            new_optimizations = true,
            xray              = false,
            special           = false,
            popups            = false,

            glass = {
                size       = 68,
                refraction = 8,
                roughness  = 0.80,
            },
        },
    },

    -- --------------------------------------------------------
    -- FOCUS & WINDOW PLACEMENT
    -- --------------------------------------------------------
    misc = {
        focus_on_activate          = true,
        on_focus_under_fullscreen  = 2,
        initial_workspace_tracking = 0,
        new_float_force_onscreen   = 2,
        float_force_onscreen       = 2,
    },

    -- --------------------------------------------------------
    -- NATIVE HYPRLAND ANIMATIONS
    -- --------------------------------------------------------
    animations = {
        enabled = true,

        bezier = {
            { "rift_snap",      0.20, 1.00, 0.25, 1.00 },
            { "rift_smooth",    0.22, 1.00, 0.36, 1.00 },
            { "rift_enter",     0.10, 0.90, 0.20, 1.00 },
            { "rift_exit",      0.50, 0.00, 0.90, 0.20 },
            { "rift_workspace", 0.16, 1.00, 0.25, 1.00 },
        },

        animation = {
            { "windows",        true, 5, "rift_smooth",    "slide" },
            { "windowsIn",      true, 5, "rift_enter",     "popin 92%" },
            { "windowsOut",     true, 5, "rift_exit",      "gnomed" },
            { "windowsMove",    true, 4, "rift_snap",      "slide" },

            { "fade",           true, 4, "rift_smooth" },
            { "fadeIn",         true, 4, "rift_enter" },
            { "fadeOut",        true, 4, "rift_exit" },
            { "fadeSwitch",     true, 4, "rift_smooth" },
            { "fadeShadow",     true, 4, "rift_smooth" },

            { "layers",         true, 3, "rift_snap",      "fade" },
            { "fadeLayers",     true, 3, "rift_smooth" },
            { "fadePopups",     true, 3, "rift_smooth" },

            { "workspaces",     true, 4, "rift_workspace", "slide" },
            { "workspacesIn",   true, 4, "rift_workspace", "slide" },
            { "workspacesOut",  true, 4, "rift_workspace", "slide" },
            { "specialWorkspace", true, 6, "rift_workspace", "slidefadevert -35%" },
        },
    },

    -- --------------------------------------------------------
    -- HYPRIMATE PLUGIN (SMOKE WINDOWS + SNAPPY PLANET_HOP)
    -- --------------------------------------------------------
    plugin = {
        hyprimate = {
            window = {
                enabled                 = true,
                during_workspace_switch = false,
                style                   = "smoke",

                options = {
                    smoke = {
                        strength   = 1.35,
                        turbulence = 0.95,
                        trail      = 0.92,
                        color      = 0x776A24C8,
                        density    = 1.65,
                        variation  = 0.75,
                    },
                },

                open = {
                    enabled           = true,
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 450,

                    options = {
                        smoke = {
                            duration  = 850,
                            direction = "inside",
                        },
                    },
                },

                close = {
                    enabled           = true,
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 450,

                    options = {
                        smoke = {
                            duration  = 900,
                            direction = "bottom",
                        },
                    },
                },

                move = {
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 250,
                },

                resize = {
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 250,
                },

                movement = {
                    enabled            = true,
                    workspace_movement = false,

                    options = {
                        smoke = {
                            drag_follow     = 0.30,
                            trail_length    = 460,
                            trail_lifetime  = 750,
                            trail_thickness = 1.30,
                            reform          = 0.60,
                            settle_speed    = 1.25,
                            mass            = 0.50,
                            roundness       = 0.60,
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

                        -- Snappy duration + ease_out prevents post-overview lag
                        duration         = 600,
                        curve            = "ease_out",
                        live_boundary    = 0.20,
                        sampling_quality = 2,

                        planet_size            = 1.05,
                        planet_separation      = 5.8,
                        solar_vertical_spread  = 2.0,
                        solar_background_scale = 0.78,
                        planet_coverage        = 0.78,

                        indirect_brightness = 0.32,
                        elevation           = 0.62,
                        fade                = 0.06,

                        rotation_enabled = true,
                        rotation_limit   = 2.60,

                        stars_enabled = true,
                        star_density  = 1.0,
                        star_parallax = 2.0,

                        atmosphere_enabled   = true,
                        atmosphere_intensity = 0.95,
                        atmosphere_thickness = 0.14,

                        lighting_enabled  = true,
                        light_direction_x = -0.85,
                        light_direction_y = -0.35,
                        light_direction_z = 0.55,
                        night_brightness  = 0.14,

                        clouds_enabled = true,
                        cloud_coverage = 0.82,
                        cloud_opacity  = 0.50,
                        cloud_speed    = 0.10,

                        depth_enabled  = true,
                        depth_strength = 0.18,
                        depth_source   = "",
                    },
                },
            },
        },
    },
})

-- ============================================================
-- FLOATING PORTAL & FILE DIALOG RULES
-- ============================================================

local function dialog_rule(name, match)
    hl.window_rule({
        name   = name,
        match  = match,
        float  = true,
        center = true,
        pin    = true,
    })
end

dialog_rule("portal-gtk",      { class = [[xdg-desktop-portal-gtk]] })
dialog_rule("portal-kde",      { class = [[xdg-desktop-portal-kde]] })
dialog_rule("portal-gnome",    { class = [[xdg-desktop-portal-gnome]] })
dialog_rule("portal-impl-gtk", { class = [[org.freedesktop.impl.portal.desktop.gtk]] })
dialog_rule("portal-impl-kde", { class = [[org.freedesktop.impl.portal.desktop.kde]] })

dialog_rule("dialog-open-file",   { title = [[^Open File.*]] })
dialog_rule("dialog-save-as",     { title = [[^Save As.*]] })
dialog_rule("dialog-save-file",   { title = [[^Save File.*]] })
dialog_rule("dialog-save",        { title = [[^Save.*]] })
dialog_rule("dialog-open",        { title = [[^Open.*]] })
dialog_rule("dialog-file-upload", { title = [[^File Upload.*]] })
dialog_rule("dialog-choose",      { title = [[^Choose.*]] })
dialog_rule("dialog-select",      { title = [[^Select.*]] })
dialog_rule("dialog-import",      { title = [[^Import.*]] })
dialog_rule("dialog-export",      { title = [[^Export.*]] })