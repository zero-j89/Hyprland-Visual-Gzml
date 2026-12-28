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

-- ============================================================
-- GZML · 404
-- Deep Blue / Cybernetic / Error-State
-- ============================================================

-- ============================================================
-- NOCTALIA · THEME WALLPAPER
-- ============================================================
local theme_wallpaper = "/home/zer0/Pictures/Wallpapers/404-page_not_found.png"

hl.exec_cmd(
    'noctalia msg wallpaper-set "' .. theme_wallpaper .. '"'
)

-- ============================================
-- KITTYTHEME
-- ============================================

local theme_name = "Borland"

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
-- ============================================================


hl.exec_cmd(
    'noctalia msg color-scheme-set community "Oxocarbon"'
)

-- Curves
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
                -- Dark electric blue with a deeper navy edge.
                colors = { "rgba(1648B8EE)", "rgba(071D4FFF)" },
                angle  = 135,
            },
            inactive_border = "rgba(102A5266)",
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

        -- Deep-blue ambient shadow.
        shadow = {
            enabled        = true,
            color          = 0x88406ABF,
            color_inactive = 0x30203D70,
            range          = 20,
            render_power   = 2,
            offset         = { 0, 0 },
            scale          = 0.99,
        },

        -- Brighter electric-blue inner glow, visible against the dark 404 wallpaper.
        glow = {
            enabled        = true,
            color          = 0xCC368CFF,
            color_inactive = 0x66436FCF,
            range          = 10,
            render_power   = 2,
        },

        -- Cool, dark glass: a restrained prism finish to suit the
        -- blue 404/robot wallpaper without overpowering its details.
blur = {
    enabled           = true,
    variant           = "fluid_jar",

    size              = 3,
    passes            = 1,
    brightness        = 0.98,
    contrast          = 1.00,
    vibrancy          = 0.75,
    noise             = 0.01,

    ignore_opacity    = true,
    new_optimizations = true,

    xray              = false,
    special           = false,
    popups            = false,

    fluid_jar = {
        color       = 0xAA246BFF,
        distortion  = 5.0,
        fill_amount = 0.45,
        mass        = 1.4,
        precision   = 1.0,
        speed       = 2.2,
        turbulence  = 0.1,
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
                -- Keep workspace changes owned by the cube transition.
                during_workspace_switch = true,
                style = "liquid",																																																																																							

                options = {
                    liquid = {
                        -- Thick, controlled blue liquid; low rebound and restrained drift.
                        strength              = 0.68,
                       -- viscosity             = 0.86,
                        elasticity            = 0.60,
                        momentum              = 0.82,
                        variation             = 0.1,
                        color                 = 0xCC174F9B,
                        default_animation_edge = "bottom",
                        edge_bounds           = "screen",
                        side                  = "auto",
                        splash                = true,
                    },

                    burn = {
                        variation        = 0.7,
                        fragment_density = 0.55,
                        ember_density    = 0.65,
                        wind_direction   = 0,
                        wind_strength    = 100,
                        gravity_strength = 300,
                        scorch_lifetime  = 1.4,
                        healing_duration = 1.8,
                    },


                    smoke = {
                        strength   = 1.30,
                        turbulence = 0.60,
                     --   trail      = 0.95,
                        color      = 0x774B1A9C,
                        density    = 1.75,
                        variation  = 0.70,
                    },
                },

                open = {
                    enabled           = true,
                    -- Preserve the existing custom blue opening shader.
                    effect            = "~/.config/hypr/shaders/gzml-dmt-hyprimate/open2/effect.json",
                    effect_parameters = "{}",
                    effect_duration   = 1200,
                    options = {
                        liquid = {
                            strength   = 0.54,
                           --" viscosity  = 0.82,
                            elasticity = 0.64,
                            momentum   = 0.68,
                            color      = 0xAA236CC0,
                            edge_bounds = "screen",
                            emerge_drag = 0.52,
                        },
                    },
                },

                close = {
                    enabled           = true,
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 1600,

                    options = {
                        liquid = {
                            duration   = 960,
                            strength   = 0.96,
                           -- viscosity  = 0.90,
                            elasticity = 1.00,
                            momentum   = 0.14,
                            color      = 0xDD174F9B,
                            side       = "auto",
                            edge_bounds = "screen",
                            splash     = true,
                        },
                    },
                },

                move = {
                    effect            = "~/.config/hypr/shaders/gzml-dmt-hyprimate/move/effect.json",
                    effect_parameters = "{}",
                    effect_duration   = 900,
                },

                resize = {
                    -- Preserve the existing custom resize shader.
                    effect            = "~/.config/hypr/shaders/gzml-dmt-hyprimate/resize/effect.json",
                    effect_parameters = "{}",
                    effect_duration   = 1150,
                },

                movement = {
                    enabled            = true,
                    workspace_movement = true,

                },
            },

            -- Dramatic solid cube workspace transition.
            workspace = {
                enabled           = true,
                style             = "cube",
                effect            = "",
                effect_parameters = "{}",
                effect_duration   = 0,

                options = {
                    cube = {
                        variant  = "solid",
                        duration = 1050,
                        curve    = "rift_glide",

                        solid = {
                            -- Strong diagonal tilt at the midpoint.
                            -- Hyprimate's documented range is -20 to +20 degrees.
                            cube_tilt = -18,
                            -- Pull the camera back to emphasize the cube's depth.
                            zoom      = 0.82,
                        },
                    },
                },
            },
        },
    },
})

-- ============================================================
-- WINDOW, FADE, LAYER AND WORKSPACE ANIMATIONS
-- ============================================================

hl.animation({ leaf = "windows", enabled = true, speed = 5, bezier = "rift_smooth", style = "slide" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 5, bezier = "rift_enter", style = "popin 90%" })
-- Hyprimate Liquid owns window closing; do not add a competing native exit transform.
hl.animation({ leaf = "windowsOut", enabled = false })
hl.animation({ leaf = "windowsMove", enabled = false })
hl.animation({ leaf = "fade", enabled = true, speed = 4, bezier = "rift_smooth" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 4, bezier = "rift_enter" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 3, bezier = "rift_smooth" })
hl.animation({ leaf = "fadeSwitch", enabled = true, speed = 4, bezier = "rift_smooth" })
hl.animation({ leaf = "fadeShadow", enabled = true, speed = 4, bezier = "rift_smooth" })
hl.animation({ leaf = "fadeGlow", enabled = true, speed = 4, bezier = "rift_smooth" })
hl.animation({ leaf = "glowangle", enabled = true, speed = 5, bezier = "rift_smooth", style = "once" })
hl.animation({ leaf = "layers", enabled = true, speed = 2, bezier = "rift_smooth", style = "fade" })
hl.animation({ leaf = "fadeLayers", enabled = true, speed = 2, bezier = "rift_smooth" })
hl.animation({ leaf = "fadePopups", enabled = true, speed = 2, bezier = "rift_smooth" })

-- Workspace animations (switched off while ScrollOverview is open)
local function set_ws_anims(on)
    hl.animation({ leaf = "workspaces", enabled = on, speed = 4, bezier = "rift_exit" })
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

