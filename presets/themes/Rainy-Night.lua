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
-- GZML · Rainy-Night BUBBLE
-- Blue · Soap Film / Iridescent Glass
-- ============================================================


-- ============================================================
-- THEME WALLPAPER
-- ============================================================

local theme_wallpaper = "/home/zer0/Pictures/Wallpapers/City-Rainy-Night.png"

hl.exec_cmd(
    'noctalia msg wallpaper-set "' .. theme_wallpaper .. '"'
)



-- ============================================
-- KITTY THEME
-- ============================================

local theme_name = "Ocean"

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
-- NOCTALIA · COMMUNITY THEME
-- ============================================================

hl.exec_cmd(
    'noctalia msg color-scheme-set custom "zer0deepspace"'
)


-- ============================================================
-- GZML · COLOR PALETTE
-- Blue / Cyan / Dark Blue ONLY
-- ============================================================

local colors = {
    accent           = "rgba(36A9FFFF)",
    accent_bright    = "rgba(83DFFFFF)",
    accent_deep      = "rgba(1267CFFF)",
    accent_dark      = "rgba(092B66FF)",

    inactive         = "rgba(244B7080)",

    shadow           = 0xAA168BFF,
    shadow_inactive  = 0x40204060,

    glow_inactive    = "rgba(164B7890)",

    aurora_1         = 0x8836BFFF,
    aurora_2         = 0x66205A99,

    background       = 0xff050B16,
}


-- ============================================================
-- ANIMATION CURVES
-- ============================================================

hl.curve("rift_in", {
    type = "bezier",
    points = { { 0.16, 1.00 }, { 0.30, 1.00 } }
})

hl.curve("rift_out", {
    type = "bezier",
    points = { { 0.55, 0.00 }, { 0.85, 0.35 } }
})

hl.curve("rift_smooth", {
    type = "bezier",
    points = { { 0.22, 1.00 }, { 0.36, 1.00 } }
})

hl.curve("rift_enter", {
    type = "bezier",
    points = { { 0.10, 0.90 }, { 0.20, 1.00 } }
})

hl.curve("rift_exit", {
    type = "bezier",
    points = { { 0.50, 0.00 }, { 0.90, 0.20 } }
})

hl.curve("rift_workspace", {
    type = "bezier",
    points = { { 0.18, 0.90 }, { 0.25, 1.00 } }
})

hl.curve("rift_glide", {
    type = "bezier",
    points = { { 0.45, 0.05 }, { 0.55, 0.95 } }
})

hl.curve("rift_linear", {
    type = "bezier",
    points = { { 0.00, 0.00 }, { 1.00, 1.00 } }
})


-- ------------------------------------------------------------
-- ROTATION WORKSPACE CURVE
-- Smooth acceleration with a longer, softer landing.
-- Rotation requires a Hyprland Bézier curve.
-- ------------------------------------------------------------

hl.curve("rift_rotation", {
    type = "bezier",
    points = { { 0.32, 0.00 }, { 0.18, 1.00 } }
})


-- ============================================================
-- CORE HYPRLAND CONFIGURATION
-- ============================================================

hl.config({

    general = {
        gaps_in     = 1,
        gaps_out    = 4,

        col = {
            active_border = {
                colors = {
                    colors.accent,
                },
                angle = 0,
            },

            inactive_border = colors.inactive,
        },
    },


    -- ========================================================
    -- DECORATION
    -- ========================================================

    decoration = {
        rounding = 20,

        wobble = {
            enabled = false,
        },

        active_opacity   = 1.0,
        inactive_opacity = 0.84,
        dim_inactive     = true,
        dim_strength     = 0.16,


        -- ----------------------------------------------------
        -- SOFT IRIDESCENT SHADOW
        -- ----------------------------------------------------

        shadow = {
            enabled        = true,
            color          = colors.shadow,
            color_inactive = colors.shadow_inactive,
            range          = 26,
            render_power   = 1,
            offset         = { 0, 0 },
            scale          = 0.98,
        },


        -- ----------------------------------------------------
        -- SOAP FILM INNER GLOW
        -- ----------------------------------------------------

        glow = {
            enabled = true,

            color = {
                colors = {
                    colors.accent_bright,
                    colors.accent_deep,
                    colors.accent,
                },
                angle = 45,
            },

            color_inactive = colors.glow_inactive,
            range          = 18,
            render_power   = 3,
        },


        -- ----------------------------------------------------
        -- OPTIMIZED BUBBLE GLASS BLUR
        -- ----------------------------------------------------

blur = {
    enabled           = true,
    variant           = "ripple",

    size              = 2,
    passes            = 1,

    brightness        = 0.78,
    contrast          = 1.06,
    vibrancy          = 0.70,
    noise             = 0,

    ignore_opacity    = false,
    new_optimizations = true,

    xray              = false,
    special           = false,
    popups            = false,

    ripple = {
        duration = 0.70,
        radius   = 500,
        strength = 32,
        width    = 36,
    },

            glass = {
                refraction = 1.5,
                roughness  = 0.65,
                size       = 32,
            },
        },
    },


    -- ========================================================
    -- MISC
    -- ========================================================

    misc = {
        focus_on_activate          = true,
        on_focus_under_fullscreen  = 2,
        initial_workspace_tracking = 0,
        new_float_force_onscreen   = 2,
        float_force_onscreen       = 2,

        disable_hyprland_logo = true,
        background_color      = colors.background,
    },


    animations = {
        enabled = true,
    },


    -- ========================================================
    -- HYPRIMATE
    -- ========================================================

    plugin = {
        hyprimate = {

            -- =================================================
            -- WINDOW ANIMATIONS
            -- GLOBAL STYLE: BUBBLE
            -- =================================================

            window = {
                enabled = true,

                during_workspace_switch = true,

                style = "bubble",

                options = {
                    bubble = {
                        strength      = 0.78,
                        microbubbles  = 0.58,
                        trail         = 0.38,

                        shape         = "ellipse",
                        roundness     = 0.92,
                        shape_speed   = 1100,

                        transparency  = 0.80,
                    },
                },


                -- ------------------------------------------------
                -- OPEN
                -- INFLATING SOAP FILM
                -- ------------------------------------------------

                open = {
                    enabled           = true,
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 600,

                    options = {
                        bubble = {
                            duration         = 950,

                            count            = 115,
                            birth_rate       = 0.95,
                            size_variation   = 0.68,
                            growth_variation = 0.52,

                            interaction      = 0.95,
                            damping          = 1.10,
                            buoyancy         = 0.85,
                            linger           = 0.45,
                        },
                    },
                },


                -- ------------------------------------------------
                -- CLOSE
                -- SLOWER FILM COLLAPSE / BURST
                -- ------------------------------------------------

                close = {
                    enabled           = true,
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 600,

                    options = {
                        bubble = {
                            duration = 1300,
                        },
                    },
                },


                -- ------------------------------------------------
                -- MOVE
                -- BUBBLE FILM MOVEMENT
                -- ------------------------------------------------

                move = {
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 650,
                },


                -- ------------------------------------------------
                -- RESIZE
                -- USES GLOBAL BUBBLE STYLE
                -- ------------------------------------------------

                resize = {
                    effect            = "",
                    effect_parameters = "{}",
                    effect_duration   = 900,
                },


                -- ------------------------------------------------
                -- WINDOW MOVEMENT
                -- ------------------------------------------------

                movement = {
                    enabled            = true,
                    workspace_movement = true,
                },
            },


            -- =================================================
            -- WORKSPACE TRANSITIONS
            -- ROTATION · FLUID MORPH
            -- =================================================

            workspace = {
                   enabled = true,
                style = "cube",
                options = {
                    cube = {
                        variant = "inside_out",   -- "solid" (outside cube) or "inside_out" (room walls)
                        duration = 1600,
                        solid = {
                            cube_tilt = 8,
                            zoom = 0.3,
                        },
                    },
                },
            },
        },
    },
})


-- ============================================================
-- NATIVE WINDOW ANIMATIONS
-- ============================================================

hl.animation({
    leaf    = "windows",
    enabled = true,
    speed   = 5,
    bezier  = "rift_smooth",
    style   = "slide",
})

hl.animation({
    leaf    = "windowsIn",
    enabled = true,
    speed   = 5,
    bezier  = "rift_enter",
    style   = "popin 90%",
})

hl.animation({
    leaf    = "windowsOut",
    enabled = false,
})


-- ------------------------------------------------------------
-- WINDOWS MOVE
-- Disabled to avoid competing with Hyprimate's Bubble
-- movement and resize effects.
-- ------------------------------------------------------------

hl.animation({
    leaf    = "windowsMove",
    enabled = false,
})


-- ============================================================
-- FADE ANIMATIONS
-- ============================================================

hl.animation({
    leaf    = "fade",
    enabled = true,
    speed   = 4,
    bezier  = "rift_smooth",
})

hl.animation({
    leaf    = "fadeIn",
    enabled = true,
    speed   = 4,
    bezier  = "rift_enter",
})

hl.animation({
    leaf    = "fadeOut",
    enabled = false,
})

hl.animation({
    leaf    = "fadeSwitch",
    enabled = true,
    speed   = 4,
    bezier  = "rift_smooth",
})

hl.animation({
    leaf    = "fadeShadow",
    enabled = true,
    speed   = 4,
    bezier  = "rift_smooth",
})

hl.animation({
    leaf    = "fadeGlow",
    enabled = true,
    speed   = 5,
    bezier  = "rift_smooth",
})


-- ============================================================
-- BORDER / GLOW ROTATION
-- DISABLED · STATIC BLUE BORDER
-- ============================================================

hl.animation({
    leaf    = "borderangle",
    enabled = false,
})

hl.animation({
    leaf    = "glowangle",
    enabled = false,
})


-- ============================================================
-- LAYER / POPUP ANIMATIONS
-- ============================================================

hl.animation({
    leaf    = "layers",
    enabled = true,
    speed   = 2,
    bezier  = "rift_smooth",
    style   = "fade",
})

hl.animation({
    leaf    = "fadeLayers",
    enabled = true,
    speed   = 2,
    bezier  = "rift_smooth",
})

hl.animation({
    leaf    = "fadePopups",
    enabled = true,
    speed   = 2,
    bezier  = "rift_smooth",
})


-- ============================================================
-- WORKSPACE ANIMATIONS
-- ============================================================

local function set_ws_anims(on)

    hl.animation({
        leaf    = "workspaces",
        enabled = on,
        speed   = 14,
        bezier  = "rift_glide",
    })

    hl.animation({
        leaf    = "workspacesIn",
        enabled = on,
        speed   = 14,
        bezier  = "rift_glide",
    })

    hl.animation({
        leaf    = "workspacesOut",
        enabled = on,
        speed   = 14,
        bezier  = "rift_glide",
    })
end

set_ws_anims(true)

hl.animation({
    leaf    = "specialWorkspace",
    enabled = true,
    speed   = 8,
    bezier  = "rift_workspace",
    style   = "slidefadevert -40%",
})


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
