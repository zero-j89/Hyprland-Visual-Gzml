-- ============================================================
-- GZML VISUAL TOOLS — QUANTUM RIFT
-- Hyprland 0.57+ / Hyprimate
-- Smoke windows (cinematic) · 3D cube workspaces · fixed dialogs
-- ============================================================

hl.config({

    -- --------------------------------------------------------
    -- GENERAL
    -- --------------------------------------------------------
    general = {
        gaps_in     = 2,
        gaps_out    = 4,
        border_size = 2,
    },

    -- --------------------------------------------------------
    -- DECORATION
    -- --------------------------------------------------------
    decoration = {
        rounding = 12,

        wobble = {
            enabled = false,   -- required with Hyprimate
        },

        shadow = {
            enabled        = true,
            color          = 0x883B168C,
            color_inactive = 0x443B168C,
            range          = 18,
            render_power   = 2,
            offset         = { 0, 0 },
            scale          = 1.0,
        },

        blur = {
            enabled           = true,
            variant           = "prism",
            size              = 2,
            passes            = 1,
            brightness        = 1.0,
            contrast          = 0.95,
            vibrancy          = 0.12,
            noise             = 0.006,
            ignore_opacity    = true,
            new_optimizations = true,
            xray              = false,
            special           = false,
            popups            = false,
            glass = {
                size       = 52,
                refraction = 4,
                roughness  = 0.92,
            },
        },
    },

    -- --------------------------------------------------------
    -- MISC (helps dialogs land correctly)
    -- --------------------------------------------------------
    misc = {
        focus_on_activate                = true,
        initial_workspace_tracking       = 1,
    },

    -- --------------------------------------------------------
    -- NATIVE ANIMATIONS
    -- --------------------------------------------------------
    animations = {
        enabled = true,

        bezier = {
            { "rift_in",     0.16, 1.00, 0.30, 1.00 },
            { "rift_out",    0.55, 0.00, 0.85, 0.35 },
            { "rift_smooth", 0.22, 1.00, 0.36, 1.00 },
            { "rift_enter",  0.10, 0.90, 0.20, 1.00 },
            { "rift_exit",   0.50, 0.00, 0.90, 0.20 },
            { "rift_focus",  0.20, 0.00, 0.25, 1.00 },
        },

        animation = {
            { "windows",     true,  7, "rift_smooth", "slide" },
            { "windowsIn",   true,  7, "rift_enter",  "popin 88%" },
            { "windowsOut",  true,  7, "rift_exit",   "gnomed" },
            { "windowsMove", false },   -- smoke owns movement

            { "fade",        true,  6, "rift_smooth" },
            { "fadeIn",      true,  6, "rift_enter" },
            { "fadeOut",     true,  6, "rift_exit" },
            { "fadeSwitch",  true,  6, "rift_smooth" },
            { "fadeShadow",  true,  6, "rift_smooth" },

            -- calm layers so dialogs aren't flung
            { "layers",      true,  4, "rift_smooth", "fade" },
            { "fadeLayers",  true,  4, "rift_smooth" },
            { "fadePopups",  true,  3, "rift_smooth" },

            { "workspaces",  false },   -- cube handles this

            { "specialWorkspace", true, 10, "rift_smooth", "slidefadevert -40%" },
        },
    },

    -- --------------------------------------------------------
    -- HYPRIMATE
    -- --------------------------------------------------------
    plugin = {
        hyprimate = {

            -- ================================================
            -- WINDOWS — cinematic smoke
            -- ================================================
            window = {
                enabled = true,
                during_workspace_switch = false,
                style   = "smoke",

                options = {
                    smoke = {
                        strength   = 1.25,      -- unravel hard on move
                        turbulence = 0.92,      -- heavy curling folds
                        trail      = 0.95,      -- thick content-coloured wake
                        color      = 0x553B168C, -- slight purple tint     -- denser layered body
                        variation  = 0.78,      -- more random per window
                    },
                },

                -- OPEN: form from a point inside, then condense
                open = {
                    enabled          = true,
                    effect           = "",
                    effect_parameters = "{}",
                    effect_duration  = 600,

                    options = {
                        smoke = {
                            duration   = 1650,
                            direction  = "inside",
                            turbulence = 0.95,
                        },
                    },
                },

                -- CLOSE: collapse to a mass, stream off bottom
                close = {
                    enabled          = true,
                    effect           = "",
                    effect_parameters = "{}",
                    effect_duration  = 600,

                    options = {
                        smoke = {
                            duration   = 1800,
                            direction  = "bottom",
                            turbulence = 0.98,
                        },
                    },
                },

                move = {
                    effect           = "",
                    effect_parameters = "{}",
                    effect_duration  = 400,
                },

                resize = {
                    effect           = "",
                    effect_parameters = "{}",
                    effect_duration  = 400,
                },

                -- DRAG: long wake, dense body, slow reform
                movement = {
                    enabled            = true,
                    workspace_movement = false,

                    options = {
                        smoke = {
                            drag_follow     = 0.22,
                            trail_length    = 720,
                            trail_lifetime  = 1400,
                            trail_thickness = 1.45,
                            reform          = 0.95,
                            settle_speed    = 0.72,
                            mass            = 0.55,
                            roundness       = 0.62,
                        },
                    },
                },
            },

            -- ================================================
            -- WORKSPACE — 3D cube turns
            -- ================================================
            workspace = {
                enabled          = true,
                style            = "cube",
                effect           = "",
                effect_parameters = "{}",
                effect_duration  = 0,

                options = {
                    cube = {
                        variant  = "solid",
                        duration = 720,
                        curve    = "default",   -- native curve only

                        solid = {
                            cube_tilt = 12,
                            zoom      = 0.38,
                        },

                        inside_out = {
                            cube_tilt = 10,
                            zoom      = 0.55,
                        },
                    },
                },
            },
        },
    },
})

-- ============================================================
-- WINDOW RULES (Lua)
-- Float + center portals / save / open dialogs
-- ============================================================

hl.window_rule({
    name   = "portal-gtk",
    match  = { class = [[xdg-desktop-portal-gtk]] },
    float  = true,
    center = true,
})

hl.window_rule({
    name   = "portal-kde",
    match  = { class = [[xdg-desktop-portal-kde]] },
    float  = true,
    center = true,
})

hl.window_rule({
    name   = "portal-gnome",
    match  = { class = [[xdg-desktop-portal-gnome]] },
    float  = true,
    center = true,
})

hl.window_rule({
    name   = "portal-impl-gtk",
    match  = { class = [[org.freedesktop.impl.portal.desktop.gtk]] },
    float  = true,
    center = true,
})

hl.window_rule({
    name   = "portal-impl-kde",
    match  = { class = [[org.freedesktop.impl.portal.desktop.kde]] },
    float  = true,
    center = true,
})

hl.window_rule({
    name   = "dialog-open-file",
    match  = { title = [[^Open File.*]] },
    float  = true,
    center = true,
})

hl.window_rule({
    name   = "dialog-save-as",
    match  = { title = [[^Save As.*]] },
    float  = true,
    center = true,
})

hl.window_rule({
    name   = "dialog-save-file",
    match  = { title = [[^Save File.*]] },
    float  = true,
    center = true,
})

hl.window_rule({
    name   = "dialog-save",
    match  = { title = [[^Save.*]] },
    float  = true,
    center = true,
})

hl.window_rule({
    name   = "dialog-open",
    match  = { title = [[^Open.*]] },
    float  = true,
    center = true,
})

hl.window_rule({
    name   = "dialog-file-upload",
    match  = { title = [[^File Upload.*]] },
    float  = true,
    center = true,
})

hl.window_rule({
    name   = "dialog-choose",
    match  = { title = [[^Choose.*]] },
    float  = true,
    center = true,
})