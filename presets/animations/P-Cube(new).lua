
--[[
    DMT — PRISMATIC CUBE
    GZML Visual Tools / Hyprland 0.57+
    
    Workspace: Slow solid cube
    Windows: Iridescent bubble movement
    Decorations: Fluid glass, violet/cyan glow
]]

-- ============================================================
-- ANIMATION CURVES
-- ============================================================

hl.curve("gzml_prism_smooth", {
    type = "bezier",
    points = {
        { 0.22, 0.75 },
        { 0.18, 1.00 }
    }
})

hl.curve("gzml_prism_enter", {
    type = "bezier",
    points = {
        { 0.16, 1.00 },
        { 0.30, 1.00 }
    }
})

hl.curve("gzml_prism_exit", {
    type = "bezier",
    points = {
        { 0.55, 0.00 },
        { 0.85, 0.25 }
    }
})

hl.curve("gzml_prism_drag", {
    type = "bezier",
    points = {
        { 0.25, 0.80 },
        { 0.20, 1.00 }
    }
})

-- ============================================================
-- CORE DESKTOP SETTINGS
-- ============================================================

hl.config({
    animations = {
        enabled = true,
    },

    misc = {
        disable_hyprland_logo = true,
        background_color = 0xff000000,
    },

    general = {
        border_size = 2,
        col = {
            active_border = {
                colors = {
                    "rgba(8b5cf6ff)",
                    "rgba(22d3eeff)"
                },
                angle = 45,
            },
            inactive_border = "rgba(493b68aa)",
        },
    },

    decoration = {
        rounding = 16,
        rounding_power = 3,

        active_opacity = 1.0,
        inactive_opacity = 0.96,

        wobble = {
            enabled = false,
        },

        shadow = {
            enabled = true,
            range = 28,
            render_power = 4,
            color = 0x99000000,
            color_inactive = 0x66000000,
            offset = { 0, 8 },
            scale = 0.96,
        },

        glow = {
            enabled = true,
            color = 0xff8b5cf6,
            color_inactive = 0x6638bdf8,
            range = 18,
            render_power = 3,
        },

        motion_blur = {
            enabled = true,
            samples = 4,
        },

        blur = {
            enabled = true,
            size = 8,
            passes = 2,
            brightness = 1.0,
            contrast = 1.08,
            noise = 0.015,
            vibrancy = 0.38,
            vibrancy_darkness = 0.25,
            ignore_opacity = true,
            new_optimizations = true,
            popups = true,
            popups_ignorealpha = 0.2,
            special = false,
            xray = false,
            variant = "fluid_jar",

            fluid_jar = {
                color = 0xff8b5cf6,
                distortion = 7,
                fill_amount = 0.42,
                mass = 2.0,
                precision = 2.5,
                speed = 2.2,
                turbulence = 1.1,
            },
        },
    },
})

-- ============================================================
-- NATIVE WINDOW ANIMATIONS
-- ============================================================

hl.animation({
    leaf = "global",
    enabled = true,
    speed = 8,
    bezier = "gzml_prism_smooth",
})

hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 7,
    bezier = "gzml_prism_smooth",
    style = "slide",
})

hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 6,
    bezier = "gzml_prism_enter",
    style = "popin 88%",
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 5,
    bezier = "gzml_prism_exit",
    style = "popin 88%",
})

hl.animation({
    leaf = "windowsMove",
    enabled = true,
    speed = 7,
    bezier = "gzml_prism_drag",
    style = "slide",
})

hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 7,
    bezier = "gzml_prism_smooth",
})

hl.animation({
    leaf = "fadeIn",
    enabled = true,
    speed = 6,
    bezier = "gzml_prism_enter",
})

hl.animation({
    leaf = "fadeOut",
    enabled = true,
    speed = 5,
    bezier = "gzml_prism_exit",
})

hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 7,
    bezier = "gzml_prism_smooth",
})

hl.animation({
    leaf = "layersIn",
    enabled = true,
    speed = 6,
    bezier = "gzml_prism_enter",
    style = "fade",
})

hl.animation({
    leaf = "layersOut",
    enabled = true,
    speed = 5,
    bezier = "gzml_prism_exit",
    style = "fade",
})

hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 10,
    bezier = "gzml_prism_smooth",
})

hl.animation({
    leaf = "workspacesIn",
    enabled = true,
    speed = 10,
    bezier = "gzml_prism_enter",
})

hl.animation({
    leaf = "workspacesOut",
    enabled = true,
    speed = 9,
    bezier = "gzml_prism_exit",
})

hl.animation({
    leaf = "border",
    enabled = true,
    speed = 5,
    bezier = "gzml_prism_smooth",
})

hl.animation({
    leaf = "zoomFactor",
    enabled = true,
    speed = 7,
    bezier = "gzml_prism_smooth",
})

-- ============================================================
-- HYPRIMATE
-- ============================================================

hl.config({
    decoration = {
        wobble = {
            enabled = false,
        },
    },

    plugin = {
        hyprimate = {

            -- ------------------------------------------------
            -- WINDOW EFFECTS
            -- ------------------------------------------------

            window = {
                enabled = true,
                during_workspace_switch = false,
                style = "bubble",

                options = {
                    bubble = {
                        strength = 0.78,
                        microbubbles = 0.42,
                        trail = 0.48,
                        shape = "pillow",
                        roundness = 0.88,
                        shape_speed = 1100,
                        transparency = 0.76,
                    },
                },

                open = {
                    enabled = true,

                    options = {
                        bubble = {
                            count = 110,
                            birth_rate = 0.85,
                            size_variation = 0.58,
                            growth_variation = 0.48,
                            interaction = 0.85,
                            damping = 0.9,
                            buoyancy = 0.8,
                            linger = 0.4,
                        },
                    },
                },

                close = {
                    enabled = true,

                    options = {
                        bubble = {
                            duration = 650,
                        },
                    },
                },

                movement = {
                    enabled = true,
                    workspace_movement = true,

                    options = {
                        bubble = {
                            strength = 0.82,
                            microbubbles = 0.48,
                            trail = 0.58,
                            shape = "pillow",
                            roundness = 0.9,
                            shape_speed = 1050,
                            transparency = 0.78,
                        },
                    },
                },
            },

            -- ------------------------------------------------
            -- WORKSPACE CUBE
            -- ------------------------------------------------

            workspace = {
                enabled = true,
                style = "cube",

                options = {
                    cube = {
                        variant = "solid",
                        duration = 1450,
                        curve = "gzml_prism_smooth",

                        solid = {
                            cube_tilt = 2.5,
                            zoom = 0.32,
                        },
                    },
                },
            },
        },
    },
})
