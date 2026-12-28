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
-- Enable workspace animations for the new theme
-- ============================================================
-- GZML · TECHNO GEEK
-- Crimson · Black / Molten Metal
-- ============================================================


-- ============================================================
-- THEME WALLPAPER
-- ============================================================

local theme_wallpaper = "/home/zer0/Pictures/wallcard/Techno-Geek.png"

hl.exec_cmd(
    'noctalia msg wallpaper-set "' .. theme_wallpaper .. '"'
)


-- ============================================================
-- KITTY THEME
-- ============================================================

local theme_name = "Flatland"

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
    'noctalia msg color-scheme-set community "Ayu Red"'
)


-- ============================================================
-- GTK THEME · THUNAR
-- ============================================================

local gtk_theme_name = "adw-gtk3-dark"

hl.exec_cmd(
    'gsettings set org.gnome.desktop.interface gtk-theme "' ..
    gtk_theme_name .. '"'
)


-- ============================================================
-- GZML · COLOR PALETTE
-- CRIMSON / BLACK
-- ============================================================

local crimson = {
    active       = "rgba(FF1744EE)",
    active_light = "rgba(FF4569FF)",
    inactive     = "rgba(65182A88)",

    shadow       = 0x88380018,
    shadow_dim   = 0x30200818,

    glow         = 0xCCFF1744,
    glow_dim     = 0x66C2183F,

    glass        = 0xAA6D1028,

    background   = 0xff090509,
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


-- ============================================================
-- CORE HYPRLAND CONFIGURATION
-- ============================================================

hl.config({

    general = {
        gaps_in  = 1,
        gaps_out = 4,

        col = {
            active_border = {
                colors = {
                    crimson.active,
                    crimson.active_light,
                },
                angle = 45,
            },

            inactive_border = crimson.inactive,
        },
    },


    -- ========================================================
    -- DECORATION
    -- ========================================================

    decoration = {
        rounding = 12,

        wobble = {
            enabled = false,
        },

        active_opacity   = 1.0,
        inactive_opacity = 0.86,
        dim_inactive     = true,
        dim_strength     = 0.18,


        -- ----------------------------------------------------
        -- CRIMSON SHADOW
        -- ----------------------------------------------------

        shadow = {
            enabled        = true,
            color          = crimson.shadow,
            color_inactive = crimson.shadow_dim,
            range          = 24,
            render_power   = 2,
            offset         = { 0, 0 },
            scale          = 0.96,
        },


        -- ----------------------------------------------------
        -- CRIMSON EDGE GLOW
        -- ----------------------------------------------------

        glow = {
            enabled = true,

            color = {
                colors = {
                    crimson.active,
                    crimson.active_light,
                },
                angle = 45,
            },

            color_inactive = crimson.glow_dim,
            range          = 18,
            render_power   = 3,
        },


        -- ----------------------------------------------------
        -- TECHNO GEEK · DARK HAZE BLUR
        -- ----------------------------------------------------

        blur = {
            enabled           = true,
            variant           = "aurora",

            size              = 6,
            passes            = 2,

            brightness        = 0.78,
            contrast          = 1.12,
            vibrancy          = 0.45,
            vibrancy_darkness = 0.55,
            noise             = 0.012,

            ignore_opacity    = false,
            new_optimizations = true,

            xray              = false,
            special           = false,
            popups            = false,

            aurora = {
                color1    = 0xCCFF1744,
                color2    = 0xAA6D1028,
                intensity = 0.65,
                speed     = 0.65,
            },

            glass = {
                refraction = 12.0,
                roughness  = 0.85,
                size       = 48,
            },
        },
    },


    -- ========================================================
    -- MISC
    -- ========================================================

    misc = {
        focus_on_activate           = true,
        on_focus_under_fullscreen   = 2,
        initial_workspace_tracking = 0,
        new_float_force_onscreen    = 2,
        float_force_onscreen        = 2,

        disable_hyprland_logo = true,
        background_color      = crimson.background,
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
            -- GLOBAL STYLE: BURN
            -- =================================================

            window = {
                enabled = true,
                during_workspace_switch = true,

                style = "burn",

                -- ------------------------------------------------
                -- SHARED BURN V2 SETTINGS
                -- ------------------------------------------------

                options = {
                    burn = {
                        version = 2,

                        variation        = 0.25,
                        fragment_density = 0.45,
                        ember_density    = 0.80,

                        fire = {
                            color    = 0x00000000,
                            distance = 0,
                            size     = 1.0,
                            lifetime = 0,
                        },

                        wind_direction   = 270,
                        wind_strength    = 35,
                        gravity_strength = 300,

                        finish = "ember",

                        char = {
                            color    = 0xCC090509,
                            opacity  = 0.95,
                            lifetime = 5.0,
                        },

                        scorch_lifetime  = 5.0,
                        healing_duration = 5.0,
                    },
                },


                -- ------------------------------------------------
                -- OPEN (UNCHANGED)
                -- ------------------------------------------------

                open = {
                    enabled = true,

                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 1000,

                    options = {
                        burn = {
                            duration = 1000,
                        },
                    },
                },


                -- ------------------------------------------------
                -- CLOSE (UNCHANGED)
                -- ------------------------------------------------

                close = {
                    enabled = true,

                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 1500,

                    options = {
                        burn = {
                            duration = 1500,

                            closing_style = "consume",
                            curl_intensity = 0.80,
                            debris_direction = "natural",
                        },
                    },
                },


                -- ------------------------------------------------
                -- MOVE
                -- PAPER WORKER · WASM
                -- ------------------------------------------------

                move = {
                    effect = "bundled:paper-worker",
                    effect_parameters = "{}",
                    effect_duration = 850,
                },


                -- ------------------------------------------------
                -- RESIZE
                -- BURN · NATIVE HYPRIMATE STYLE
                -- ------------------------------------------------

                resize = {
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 350,
                },


                -- ------------------------------------------------
                -- WINDOW MOVEMENT
                -- ------------------------------------------------

                movement = {
                    enabled = true,
                    workspace_movement = true,

                    options = {
                        burn = {
                            smoke_density = 0.82,
                        },
                    },
                },
            },


            -- =================================================
            -- WORKSPACE TRANSITIONS
            -- LAVA · COOLING FLOW
            -- =================================================

            workspace = {
                enabled = true,
                style = "lava",

                effect = "",
                effect_parameters = "{}",
                effect_duration = 0,

                options = {
                    lava = {
                        variant         = "cooling_flow",
                        window_behavior = "burn_up",

                        viscosity      = 0.82,
                        cooling_rate   = 0.62,
                        crust_amount   = 0.98,
                        glow_intensity = 0.92,

                        detail_preservation = 0.82,
                        trail_smear         = 0.68,
                        edge_drip           = 0.22,
                        ash_amount          = 0.62,

                        cooling_flow = {
                            leading_bulge     = 0.45,
                            trailing_stretch  = 0.40,
                            molten_turbulence = 0.30,
                        },
                    },
                },
            },


            -- =================================================
            -- REACTIVE BURN WALLPAPER
            -- =================================================

            wallpaper = {
                source_namespace = "noctalia-wallpaper",
                effect = "bundled:reactive-burn",
                effect_duration = 5,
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


-- ============================================================
-- WINDOWS MOVE
-- ============================================================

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
    enabled = true,
    speed   = 3,
    bezier  = "rift_smooth",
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
    speed   = 4,
    bezier  = "rift_smooth",
})


-- ============================================================
-- BORDER / GLOW ROTATION
-- ============================================================

hl.animation({
    leaf    = "borderangle",
    enabled = true,
    speed   = 30,
    bezier  = "rift_linear",
    style   = "loop",
})

hl.animation({
    leaf    = "glowangle",
    enabled = true,
    speed   = 40,
    bezier  = "rift_linear",
    style   = "loop",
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
        speed   = 15,
        bezier  = "rift_glide",
    })

    hl.animation({
        leaf    = "workspacesIn",
        enabled = on,
        speed   = 15,
        bezier  = "rift_glide",
    })

    hl.animation({
        leaf    = "workspacesOut",
        enabled = on,
        speed   = 15,
        bezier  = "rift_glide",
    })
end

set_ws_anims(true)


-- ============================================================
-- SPECIAL WORKSPACE
-- ============================================================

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

-- Enable workspace animations for the new theme
hl.config({
    plugin = {
        hyprimate = {
            workspace = {
                enabled = true,
            },
        },
    },
})

set_ws_anims(true)