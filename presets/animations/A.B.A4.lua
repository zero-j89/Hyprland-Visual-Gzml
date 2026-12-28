-- ============================================================
-- GZML · QUANTUM RIFT — ORBIT 3D · SMOKE
-- Hyprland 0.57+ / Hyprimate
-- Original look · deeper planet_hop · smoke windows
-- ============================================================

-- Curves (defined first, so planet_hop can use rift_glide)
hl.curve("rift_in", { type = "bezier", points = { { 0.16, 1.00 }, { 0.30, 1.00 } } })
hl.curve("rift_out", { type = "bezier", points = { { 0.55, 0.00 }, { 0.85, 0.35 } } })
hl.curve("rift_smooth", { type = "bezier", points = { { 0.22, 1.00 }, { 0.36, 1.00 } } })
hl.curve("rift_enter", { type = "bezier", points = { { 0.10, 0.90 }, { 0.20, 1.00 } } })
hl.curve("rift_exit", { type = "bezier", points = { { 0.50, 0.00 }, { 0.90, 0.20 } } })
hl.curve("rift_workspace", { type = "bezier", points = { { 0.18, 0.90 }, { 0.25, 1.00 } } })
hl.curve("rift_glide", { type = "bezier", points = { { 0.45, 0.05 }, { 0.55, 0.95 } } })

hl.config({

    general = {
        gaps_in     = 1,
        gaps_out    = 4,
        border_size = 1,

        col = {
            active_border = {
                colors = { "rgba(B06AFFee)", "rgba(5A1A9Ccc)" },
                angle  = 135,
            },
            inactive_border = "rgba(4A1A8C66)",
        },
    },

    decoration = {
        rounding = 12,

        wobble = {
            enabled = false,
        },

        active_opacity   = 1.0,
        inactive_opacity = 0.92,
        dim_inactive     = true,
        dim_strength     = 0.28,

        -- Balanced outer purple glow
        shadow = {
            enabled        = true,
            color          = 0x889D4EDD,
            color_inactive = 0x385A1A9C,
            range          = 22,
            render_power   = 2,
            offset         = { 0, 0 },
            scale          = 0.99,
        },

        -- Subtle inner edge glow
        glow = {
            enabled        = true,
            color          = 0x55B06AFF,
            color_inactive = 0x205A1A9C,
            range          = 6,
            render_power   = 2,
        },

        blur = {
            enabled           = true,
            variant           = "prism",
            size              = 4,
            passes            = 2,
            brightness        = 0.98,
            contrast          = 0.92,
            vibrancy          = 0.20,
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

    misc = {
        focus_on_activate          = true,
        on_focus_under_fullscreen  = 2,
        initial_workspace_tracking = 0,
        new_float_force_onscreen   = 2,
        float_force_onscreen       = 2,
    },

    animations = {
        enabled = true,
    },

    plugin = {
        hyprimate = {

            window = {
                enabled = true,
                -- Keep window effects out of workspace transitions; Planet Hop owns that transition.
                during_workspace_switch = true,
                style   = "smoke",   -- "cloth" or "liquid" also work here

                options = {
                    cloth = {
                        strength   = 0.75,
                        springiness = 0.25,
                        gravity    = 1.0,
                        flutter    = 0.55,
                        shading    = 0.85,
                        shine      = 0.25,
                        variation  = 0.40,
                    },

                    liquid = {
                        strength   = 0.70,
                        viscosity  = 0.70,
                        elasticity = 0.55,
                        momentum   = 0.50,
                        color      = 0x996A2BC2,
                    },

                    smoke = {
                        strength   = 1.30,
                        turbulence = 0.60,
                        trail      = 0.95,
                        color      = 0x774B1A9C,
                        density    = 1.75,
                        variation  = 0.70,
                    },
                },

                open = {
                    enabled           = true,
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 450,

                    options = {
                        burn = {
                            duration = 900,
                        },

                        burn = {
                            duration  = 1100,
                           -- direction = "top",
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
                            duration = 800,
                        },

                        smoke = {
                            -- Longer close transition: the close animation needs its own duration.
                            duration  = 1900,
                            direction = "bottom",
                        },
                    },
                },

                move = {
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 270,
                },

                resize = {
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 270,
                },

                movement = {
                    enabled            = true,
                    -- Prevent Smoke from competing with the Planet Hop workspace transition.
                    workspace_movement = false,

                    options = {
                        smoke = {
                            drag_follow     = 0.38,
                            trail_length    = 620,
                            trail_lifetime  = 800,
                            trail_thickness = 1.55,
                            reform          = 0.58,
                            settle_speed    = 1.35,
                            mass            = 0.86,
                            roundness       = 0.25,
                        },
                    },
                },
            },

            -- Hyprimate is the sole owner of the workspace transition.
            -- Native workspaces/workspacesIn/workspacesOut animations remain disabled below.
            workspace = {
                enabled           = true,
                style             = "planet_hop",
                effect            = "cloth",
                effect_parameters = "{}",
                effect_duration   = 0,

                options = {
                    planet_hop = {
                        window_mode   = "floating",   -- calm orbit: "surface"
                        overlay_mode  = "hud",
                        planet_layout = "solar_system",

                        duration         = 2200,   -- was: 1650
                        curve            = "rift_glide",   -- was: "linear"
                        live_boundary    = 0.15,   -- was: 0.20
                        sampling_quality = 2,   -- high quality

                        planet_size            = 1.10,
                        planet_separation      = 1.45,
                        solar_vertical_spread  = 0.40,
                        solar_background_scale = 0.82,
                        planet_coverage        = 0.88,

                        indirect_brightness = 0.30,
                        elevation           = 0.46,
                        fade                = 0.18,

                        rotation_enabled = true,   -- calm orbit: false
                        rotation_limit   = 3.14,

                        stars_enabled = true,
                        star_density  = 0.68,
                        star_parallax = 0.90,

                        atmosphere_enabled   = true,
                        atmosphere_intensity = 0.82,
                        atmosphere_thickness = 0.105,

                        lighting_enabled  = true,
                        light_direction_x = -0.85,
                        light_direction_y = -0.35,
                        light_direction_z = 0.55,
                        night_brightness  = 0.10,

                        clouds_enabled = true,
                        cloud_coverage = 0.85,
                        cloud_opacity  = 0.75,
                        cloud_speed    = 0.035,

                        depth_enabled  = true,
                        depth_strength = 0.50,
                        depth_source   = "liquid",
                    },
                },
            },
        },
    },
})

-- Window, fade, layer and workspace animations
hl.animation({ leaf = "windows", enabled = true, speed = 5, bezier = "rift_smooth", style = "slide" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 5, bezier = "rift_enter", style = "popin 90%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 5, bezier = "rift_exit", style = "gnomed" })
hl.animation({ leaf = "windowsMove", enabled = false })
hl.animation({ leaf = "fade", enabled = true, speed = 4, bezier = "rift_smooth" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 4, bezier = "rift_enter" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 4, bezier = "rift_exit" })
hl.animation({ leaf = "fadeSwitch", enabled = true, speed = 4, bezier = "rift_smooth" })
hl.animation({ leaf = "fadeShadow", enabled = true, speed = 4, bezier = "rift_smooth" })
hl.animation({ leaf = "fadeGlow", enabled = true, speed = 4, bezier = "rift_smooth" })
hl.animation({ leaf = "glowangle", enabled = true, speed = 5, bezier = "rift_smooth", style = "once" })
hl.animation({ leaf = "layers", enabled = true, speed = 2, bezier = "rift_smooth", style = "fade" })
hl.animation({ leaf = "fadeLayers", enabled = true, speed = 2, bezier = "rift_smooth" })
hl.animation({ leaf = "fadePopups", enabled = true, speed = 2, bezier = "rift_smooth" })
-- Workspace animations (switched off while ScrollOverview is open)
local function set_ws_anims(on)
    hl.animation({ leaf = "workspaces", enabled = on, speed = 4, bezier = "rift_exit"})
    hl.animation({ leaf = "workspacesIn", enabled = on, speed = 2, bezier = "rift_enter" })
    hl.animation({ leaf = "workspacesOut", enabled = on, speed = 2, bezier = "rift_enter" })
end

set_ws_anims(true)
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 8, bezier = "rift_workspace", style = "slidefadevert -40%" })

-- ============================================================
-- DIALOGS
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

-- ============================================================
-- SCROLLOVERVIEW: instant workspace selection
-- Triggered by your Super+A bind (see overview_instant).
-- ============================================================

local overview_open  = false
local restore_timer  = nil
local RESTORE_DELAY  = 1000 -- ms before animations come back

local function set_transitions(on)
    hl.config({
        animations = { enabled = on },
        plugin = { hyprimate = {
            window    = { enabled = on },
            workspace = { enabled = on },
        } },
    })
    set_ws_anims(on)
end

local function cancel_restore()
    if restore_timer then restore_timer:set_enabled(false) end
    restore_timer = nil
end

local function restore_later()
    cancel_restore()
    restore_timer = hl.timer(function()
        overview_open = false
        set_transitions(true)
    end, { timeout = RESTORE_DELAY, type = "oneshot" })
end

-- Global on purpose, so keybinds.lua can call it
function overview_instant()
    if overview_open then
        overview_open = false
        restore_later()
    else
        cancel_restore()
        overview_open = true
        set_transitions(false)
    end

    -- Match "toggle all" to whatever your old bind used
    local action = hl.plugin.scrolloverview.overview("toggle all")
    if type(action) == "function" or type(action) == "userdata" then
        hl.dispatch(action)
    end
end

-- Covers closing by picking a different workspace (no second Super+A)
hl.on("workspace.active", function()
    if overview_open then restore_later() end
end)