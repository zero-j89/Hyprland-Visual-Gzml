-- Disable native workspace animations before applying the new theme
local function set_ws_anims(enabled)
    hl.animation({
        leaf = "workspaces",
        enabled = enabled,
    })

    hl.animation({
        leaf = "workspacesIn",
        enabled = enabled,
    })

    hl.animation({
        leaf = "workspacesOut",
        enabled = enabled,
    })
end

set_ws_anims(false)

--============================================================
-- GZML · Venom
-- Purple / Blue
-- ============================================================


-- ============================================================
-- NOCTALIA · THEME WALLPAPER -switch deseried command for wallpaper here.
-- ============================================================
local theme_wallpaper = "/home/zer0/Pictures/Wallpapers/venom-carnage.jpg"

-- Apply wallpaper through Noctalia IPC.
-- Noctalia handles its own wallpaper transition animation.
hl.exec_cmd(
    'noctalia msg wallpaper-set "' .. theme_wallpaper .. '"'
)

-- ============================================
-- KITTY THEME
-- ============================================

local theme_name = "Goa Base"

local home = os.getenv("HOME")
local kitty_config = home .. "/.config/kitty/kitty.conf"
local marker_file = home .. "/.config/kitty/.default-theme"

local function initialize_kitty_theme()

    local file = io.open(kitty_config, "r")
    if not file then
        return
    end

    local lines = {}

    -- Read config and discard existing theme includes.
    for line in file:lines() do
        local normalized = line:match("^%s*(.-)%s*$")

        if not normalized:match("^include%s+['\"]?%./kitty%-themes/")
            and not normalized:match("^include%s+['\"]?.*/kitty%-themes/") then
            table.insert(lines, line)
        end
    end

    file:close()

    -- Add exactly one theme include.
    table.insert(lines, "")
    table.insert(lines, "include ./kitty-themes/" .. theme_name .. ".conf")

    local updated = table.concat(lines, "\n") .. "\n"

    -- Compare against original content before writing.
    local current_file = io.open(kitty_config, "r")
    if not current_file then
        return
    end

    local current = current_file:read("*a")
    current_file:close()

    if updated ~= current then
        local output = io.open(kitty_config, "w")
        if not output then
            return
        end

        output:write(updated)
        output:close()

        os.execute("pkill -USR1 kitty")
    end

    -- Record active theme.
    local state = io.open(marker_file, "w")
    if state then
        state:write(theme_name)
        state:close()
    end
end

initialize_kitty_theme()


-- ============================================================
-- NOCTALIA · CUSTOM THEME
-- ZER0CYBERPUNK
-- ============================================================

hl.exec_cmd(
    'noctalia msg color-scheme-set custom "zer0cyberpunk"'
)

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
        gaps_out    = 2,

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
                during_workspace_switch = false,
                style   = "smoke",   -- "cloth" or "liquid" also work here

                options = {
                    cloth = {
                        strength   = 0.25,
                        springiness = 0.25,
                        gravity    = 0.04,
                        flutter    = 0.25,
                        shading    = 0.85,
                        shine      = 0.25,
                        variation  = 0.10,
                    },
 	             burn = {
                        -- duration = 1000,
                        variation = 0.7,
                        fragment_density = 0.55,
                        ember_density = 0.65,
                        wind_direction = 0,
                        wind_strength = 100,
                        gravity_strength = 300,
                        scorch_lifetime = 1.4,
                        healing_duration = 1.8,
                    },

                    liquid = {
                        strength   = 0.70,
                        viscosity  = 0.70,
                        elasticity = 0.55,
                        momentum   = 0.50,
                        color      = 0x996A2BC2,
                    },

                    smoke = {
                        strength   = 1.50,
                        turbulence = 0.10,
                      --  trail      = 0.98,
                        color      = 0x774B1A9C,
                        density    = 1.95,
                        variation  = 0.70,
                    },
                },

                open = {
                    enabled           = true,
                    effect            = "~/.config/hypr/shaders/gzml-dmt-hyprimate/open/effect.json",
                    effect_parameters = "{}",
                    effect_duration   = 850,
                },

                close = {
                    enabled           = true,
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 1080,
                },
                move = {
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 1100,
                },

                resize = {
                    effect            = "~/.config/hypr/shaders/gzml-dmt-hyprimate/resize2/effect.json",
                    effect_parameters = "{}",
                    effect_duration   = 1450,
                },

                movement = {
                    enabled            = true,
                    -- Prevent Smoke from competing with the Planet Hop workspace transition.
                    workspace_movement = false,

                    options = {
                        smoke = {
                            drag_follow     = 0.88,
                        --    trail_length    = 820,
                        --    trail_lifetime  = 800,
                         --   trail_thickness = 1.85,
                            reform          = 0.88,
                            settle_speed    = 1.35,
                            mass            = 0.86,
                            roundness       = 0.45,
                        },
                    },
                },
            },

            -- Hyprimate is the sole owner of the workspace transition.
            -- Native workspaces/workspacesIn/workspacesOut animations remain disabled below.
            workspace = {
                enabled           = true,
                style             = "planet_hop",
                effect            = "",
                effect_parameters = "{}",
                effect_duration   = 0,

                options = {
                    planet_hop = {
                        window_mode   = "floating",   -- calm orbit: "surface"
                        overlay_mode  = "world",
                        planet_layout = "all",

                        duration         = 2200,   -- was: 1650
                        curve            = "rift_glide",   -- was: "linear"
                        live_boundary    = 0.15,   -- was: 0.20
                        sampling_quality = 2,   -- high quality

                        planet_size            = 2.40,
                        planet_separation      = 1.25,
                        solar_vertical_spread  = 0.40,
                        solar_background_scale = 0.32,
                        planet_coverage        = 0.88,

                        indirect_brightness = 0.30,
                        elevation           = 0.66,
                        fade                = 0.18,

                        rotation_enabled = true,   -- calm orbit: false
                        rotation_limit   = 3.14,

                        stars_enabled = true,
                        star_density  = 0.68,
                        star_parallax = 0.90,

                        atmosphere_enabled   = true,
                        atmosphere_intensity = 0.92,
                        atmosphere_thickness = 0.125,

                        lighting_enabled  = true,
                        light_direction_x = -0.85,
                        light_direction_y = -0.35,
                        light_direction_z = 0.25,
                        night_brightness  = 0.05,

                        clouds_enabled = true,
                        cloud_coverage = 0.95,
                        cloud_opacity  = 0.95,
                        cloud_speed    = 0.035,

                        depth_enabled  = true,
                        depth_strength = 0.50,
                        depth_source   = "",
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

