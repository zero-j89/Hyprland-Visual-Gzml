--[[
    AETHER / LUMEN
    A complete animation and decoration profile for Hyprland 0.57+

    Design:
      - Cloth windows: soft, physical movement, opening and closing.
      - Inside-out cube workspaces: spatial, readable workspace changes.
      - Restrained cyan/violet glass, soft shadows and a clean active border.
      - Native window movement is disabled so it cannot fight Hyprimate.
      - Native workspace animation is disabled so it cannot double-play
        over Hyprimate's cube transition.

    This replaces the previous Quantum Rift profile.
]]

-- ---------------------------------------------------------------------------
-- Motion curves
-- ---------------------------------------------------------------------------

hl.curve("aether_smooth", {
    type = "bezier",
    points = {
        { 0.22, 1.00 },
        { 0.36, 1.00 },
    },
})

hl.curve("aether_enter", {
    type = "bezier",
    points = {
        { 0.12, 0.88 },
        { 0.22, 1.00 },
    },
})

hl.curve("aether_exit", {
    type = "bezier",
    points = {
        { 0.42, 0.00 },
        { 0.82, 0.18 },
    },
})

hl.curve("aether_cube", {
    type = "bezier",
    points = {
        { 0.18, 0.82 },
        { 0.22, 1.00 },
    },
})

hl.curve("aether_focus", {
    type = "bezier",
    points = {
        { 0.20, 0.00 },
        { 0.25, 1.00 },
    },
})

-- ---------------------------------------------------------------------------
-- General layout and visual treatment
-- ---------------------------------------------------------------------------

hl.config({
    general = {
        gaps_in = 4,
        gaps_out = 8,
        border_size = 2,
        resize_on_border = true,
        extend_border_grab_area = 8,
        ["col.active_border"] = "rgba(7dd3fcff) rgba(a78bfaee) 45deg",
        ["col.inactive_border"] = "rgba(334155aa)",
    },

    -- Hyprimate and native Hyprland wobble should not compete.
    decoration = {
        rounding = 14,
        active_opacity = 1.0,
        inactive_opacity = 0.96,
        fullscreen_opacity = 1.0,
        dim_inactive = true,
        dim_strength = 0.08,
        shadow = {
            enabled = true,
            range = 18,
            render_power = 3,
            color = 0x88304768,
            color_inactive = 0x44304768,
            offset = { 0, 3 },
            scale = 1.0,
        },
        blur = {
            enabled = true,
            variant = "prism",
            size = 3,
            passes = 1,
            brightness = 1.0,
            contrast = 0.96,
            vibrancy = 0.10,
            noise = 0.004,
            ignore_opacity = true,
            new_optimizations = true,
            xray = false,
            special = false,
            popups = false,
            glass = {
                size = 42,
                refraction = 3,
                roughness = 0.94,
            },
        },
        wobble = {
            enabled = false,
        },
    },

    plugin = {
        hyprimate = {
            window = {
                enabled = true,
                during_workspace_switch = false,

                -- One shared built-in style drives move/open/close.
                -- Cloth is deliberately used consistently here.
                style = "cloth",

                options = {
                    cloth = {
                        strength = 0.78,
                        springiness = 0.22,
                        gravity = 0.88,
                        flutter = 0.24,
                        shading = 0.78,
                        shine = 0.12,
                        variation = 0.30,
                        default_animation_edge = "bottom",
                        edge_bounds = "screen",
                        side = "auto",
                    },
                },

                open = {
                    enabled = true,
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 600,
                    options = {
                        cloth = {
                            flutter = 0.18,
                            shine = 0.10,
                        },
                    },
                },

                close = {
                    enabled = true,
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 600,
                    options = {
                        cloth = {
                            flutter = 0.30,
                            shine = 0.08,
                        },
                    },
                },

                move = {
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 350,
                },

                resize = {
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 350,
                },

                movement = {
                    enabled = true,
                    workspace_movement = false,
                },
            },

            workspace = {
                enabled = true,
                style = "cube",
                effect = "",
                effect_parameters = "{}",
                effect_duration = 0,

                options = {
                    cube = {
                        variant = "inside_out",
                        duration = 1050,
                        curve = "aether_cube",

                        inside_out = {
                            cube_tilt = 5.0,
                            zoom = 0.38,
                        },
                    },
                },
            },
        },
    },
})

-- ---------------------------------------------------------------------------
-- Native Hyprland animation tree
-- ---------------------------------------------------------------------------

hl.animation({
    leaf = "global",
    enabled = true,
    speed = 7,
    curve = "aether_smooth",
})

hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 7,
    curve = "aether_smooth",
    style = "slide",
})

hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 7,
    curve = "aether_enter",
    style = "popin 92%",
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 6,
    curve = "aether_exit",
    style = "gnomed",
})

-- Hyprimate owns window movement. Avoid two simultaneous movement systems.
hl.animation({
    leaf = "windowsMove",
    enabled = false,
})

hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 7,
    curve = "aether_focus",
})

hl.animation({
    leaf = "fadeIn",
    enabled = true,
    speed = 7,
    curve = "aether_enter",
})

hl.animation({
    leaf = "fadeOut",
    enabled = true,
    speed = 6,
    curve = "aether_exit",
})

hl.animation({
    leaf = "fadeSwitch",
    enabled = true,
    speed = 6,
    curve = "aether_focus",
})

hl.animation({
    leaf = "fadeShadow",
    enabled = true,
    speed = 6,
    curve = "aether_focus",
})

hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 6,
    curve = "aether_smooth",
    style = "fade",
})

hl.animation({
    leaf = "fadePopups",
    enabled = true,
    speed = 5,
    curve = "aether_smooth",
})

-- Hyprimate owns workspace transitions. Do not stack native slide effects.
hl.animation({
    leaf = "workspaces",
    enabled = false,
})

hl.animation({
    leaf = "specialWorkspace",
    enabled = true,
    speed = 8,
    curve = "aether_smooth",
    style = "slidefadevert -35%",
})
