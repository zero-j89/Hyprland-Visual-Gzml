
--[[
    GZML VISUAL TOOLS
    DIMENSION TEAR
    Hyprland + Hyprimate

    ACTIVE HYPRIMATE WINDOW STYLE:
      Smoke

    ACTIVE HYPRIMATE WORKSPACE STYLE:
      Cube / Inside Out

    DESIGN:
      Windows condense into a dimensional core when closing.
      Windows reform from an inward smoke disturbance when opening.
      Window movement uses a restrained smoke deformation.
      Workspace changes rotate through an inside-out dimension.
      Native Hyprland animations provide the surrounding motion,
      layer transitions, fades, border animation and decoration.

    Smoke wake emission is disabled intentionally.
    This avoids the excessive trail from the previous presets.

    Hyprimate settings use the current README schema.
    Native animation leaves use the current Hyprland animation tree.
]]


-- ============================================================
-- 1. CUSTOM NATIVE CURVES
-- ============================================================

hl.curve("gzml_dimension_tear", {
    type = "bezier",
    points = {
        { 0.18, 0.72 },
        { 0.22, 1.00 },
    },
})

hl.curve("gzml_dimension_release", {
    type = "bezier",
    points = {
        { 0.16, 1.00 },
        { 0.30, 1.00 },
    },
})

hl.curve("gzml_dimension_spring", {
    type = "spring",
    mass = 1,
    stiffness = 72,
    damping = 10,
})


-- ============================================================
-- 2. NATIVE HYPRLAND CONFIGURATION
-- ============================================================

hl.config({
    animations = {
        enabled = true,
        workspace_wraparound = false,
    },

    misc = {
        animate_mouse_windowdragging = true,
        animate_manual_resizes = true,
        always_follow_on_dnd = true,
    },

    general = {
        border_size = 2,
    },

    decoration = {
        rounding = 12,
        rounding_power = 3.0,

        active_opacity = 1.0,
        inactive_opacity = 0.96,
        fullscreen_opacity = 1.0,

        dim_inactive = false,
        dim_strength = 0.35,
        dim_special = 0.25,

        -- Native wobble conflicts with Hyprimate.
        wobble = {
            enabled = false,
        },

        -- Window shadows.
        shadow = {
            enabled = true,
            color = 0xaa080d20,
            color_inactive = 0x66080d20,
            offset = { 0, 5 },
            range = 18,
            render_power = 4,
            scale = 1.0,
            sharp = false,
        },

        -- Prism refraction for a subtle dimensional-glass effect.
        blur = {
            enabled = true,
            size = 7,
            passes = 2,
            noise = 0.015,
            contrast = 0.95,
            brightness = 0.95,
            vibrancy = 0.2,
            vibrancy_darkness = 0.0,

            ignore_opacity = true,
            new_optimizations = true,
            xray = false,

            popups = true,
            popups_ignorealpha = 0.2,

            variant = "prism",

            glass = {
                refraction = 12.0,
                roughness = 0.65,
                size = 28.0,
            },
        },

        -- Native motion blur for movement and resizing.
        motion_blur = {
            enabled = true,
            samples = 8,
        },

        -- Inner glow around active windows.
        glow = {
            enabled = true,
            color = 0xff667dff,
            color_inactive = 0x00000000,
            range = 12,
            render_power = 3,
        },
    },
})


-- ============================================================
-- 3. NATIVE WINDOW ANIMATIONS
-- ============================================================

-- General window animation.
hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 7,
    spring = "gzml_dimension_spring",
    style = "popin 94%",
})

-- Opening.
hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 6,
    bezier = "gzml_dimension_release",
    style = "popin 90%",
})

-- Closing.
hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 5,
    bezier = "gzml_dimension_tear",
    style = "popin 94%",
})

-- Moving, mouse dragging and resizing.
hl.animation({
    leaf = "windowsMove",
    enabled = true,
    speed = 4,
    spring = "gzml_dimension_spring",
    style = "slide",
})


-- ============================================================
-- 4. NATIVE LAYER ANIMATIONS
-- ============================================================

hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 5,
    bezier = "gzml_dimension_release",
    style = "fade",
})

hl.animation({
    leaf = "layersIn",
    enabled = true,
    speed = 5,
    bezier = "gzml_dimension_release",
    style = "fade",
})

hl.animation({
    leaf = "layersOut",
    enabled = true,
    speed = 4,
    bezier = "gzml_dimension_tear",
    style = "fade",
})


-- ============================================================
-- 5. NATIVE FADE ANIMATIONS
-- ============================================================

hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 5,
    bezier = "gzml_dimension_release",
})

hl.animation({
    leaf = "fadeIn",
    enabled = true,
    speed = 5,
    bezier = "gzml_dimension_release",
})

hl.animation({
    leaf = "fadeOut",
    enabled = true,
    speed = 4,
    bezier = "gzml_dimension_tear",
})

hl.animation({
    leaf = "fadeSwitch",
    enabled = true,
    speed = 3,
    bezier = "gzml_dimension_release",
})

hl.animation({
    leaf = "fadeShadow",
    enabled = true,
    speed = 4,
    bezier = "gzml_dimension_release",
})

hl.animation({
    leaf = "fadeGlow",
    enabled = true,
    speed = 4,
    bezier = "gzml_dimension_release",
})

hl.animation({
    leaf = "fadeDim",
    enabled = true,
    speed = 4,
    bezier = "gzml_dimension_release",
})

hl.animation({
    leaf = "fadeLayers",
    enabled = true,
    speed = 5,
    bezier = "gzml_dimension_release",
})

hl.animation({
    leaf = "fadeLayersIn",
    enabled = true,
    speed = 5,
    bezier = "gzml_dimension_release",
})

hl.animation({
    leaf = "fadeLayersOut",
    enabled = true,
    speed = 4,
    bezier = "gzml_dimension_tear",
})

hl.animation({
    leaf = "fadePopups",
    enabled = true,
    speed = 4,
    bezier = "gzml_dimension_release",
})

hl.animation({
    leaf = "fadePopupsIn",
    enabled = true,
    speed = 4,
    bezier = "gzml_dimension_release",
})

hl.animation({
    leaf = "fadePopupsOut",
    enabled = true,
    speed = 3,
    bezier = "gzml_dimension_tear",
})

hl.animation({
    leaf = "fadeDpms",
    enabled = true,
    speed = 5,
    bezier = "gzml_dimension_release",
})


-- ============================================================
-- 6. NATIVE BORDER / SHADOW / GLOW ANIMATIONS
-- ============================================================

hl.animation({
    leaf = "border",
    enabled = true,
    speed = 5,
    bezier = "gzml_dimension_release",
})

hl.animation({
    leaf = "borderangle",
    enabled = true,
    speed = 8,
    bezier = "gzml_dimension_release",
    style = "once",
})

hl.animation({
    leaf = "shadowangle",
    enabled = true,
    speed = 8,
    bezier = "gzml_dimension_release",
    style = "once",
})

hl.animation({
    leaf = "glowangle",
    enabled = true,
    speed = 8,
    bezier = "gzml_dimension_release",
    style = "once",
})


-- ============================================================
-- 7. NATIVE WORKSPACE ANIMATIONS
-- ============================================================

-- Native fade complements the Hyprimate cube transition.
hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 6,
    bezier = "gzml_dimension_release",
    style = "fade",
})

hl.animation({
    leaf = "workspacesIn",
    enabled = true,
    speed = 6,
    bezier = "gzml_dimension_release",
    style = "fade",
})

hl.animation({
    leaf = "workspacesOut",
    enabled = true,
    speed = 6,
    bezier = "gzml_dimension_release",
    style = "fade",
})

-- Special workspace transitions.
hl.animation({
    leaf = "specialWorkspace",
    enabled = true,
    speed = 5,
    bezier = "gzml_dimension_tear",
    style = "slidefade 12%",
})

hl.animation({
    leaf = "specialWorkspaceIn",
    enabled = true,
    speed = 5,
    bezier = "gzml_dimension_release",
    style = "slidefade 12%",
})

hl.animation({
    leaf = "specialWorkspaceOut",
    enabled = true,
    speed = 5,
    bezier = "gzml_dimension_tear",
    style = "slidefade 12%",
})

-- Zoom and monitor appearance.
hl.animation({
    leaf = "zoomFactor",
    enabled = true,
    speed = 5,
    bezier = "gzml_dimension_release",
})

hl.animation({
    leaf = "monitorAdded",
    enabled = true,
    speed = 6,
    bezier = "gzml_dimension_release",
})


-- ============================================================
-- 8. HYPRIMATE — DIMENSION TEAR
-- ============================================================

hl.config({
    plugin = {
        ["hyprimate"] = {

            -- ------------------------------------------------
            -- WINDOW EFFECTS
            -- ------------------------------------------------

            window = {
                enabled = true,

                -- Avoid applying window deformation on top
                -- of the workspace transition.
                during_workspace_switch = false,

                -- The one active window style.
                style = "smoke",

                -- --------------------------------------------
                -- SHARED SMOKE MATERIAL
                -- --------------------------------------------

                options = {
                    smoke = {
                        strength = 0.85,
                        turbulence = 0.62,

                        -- Stop emitting new smoke wake.
                        trail = 0.0,

                        -- Keep the window-derived smoke color.
                        color = 0x00000000,

                        -- Moderate smoke body density.
                        density = 0.85,

                        -- Keep the tear irregular without
                        -- making every window wildly different.
                        variation = 0.4,
                    },
                },


                -- --------------------------------------------
                -- WINDOW OPENING
                -- --------------------------------------------

                open = {
                    enabled = true,

                    -- Empty effect path selects window.style.
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 600,

                    options = {
                        smoke = {
                            duration = 1150,
                            direction = "inside",
                            turbulence = 0.62,
                        },
                    },
                },


                -- --------------------------------------------
                -- WINDOW CLOSING
                -- --------------------------------------------

                close = {
                    enabled = true,

                    -- Empty effect path selects window.style.
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 600,

                    options = {
                        smoke = {
                            duration = 950,
                            direction = "inside",
                            turbulence = 0.72,
                        },
                    },
                },


                -- --------------------------------------------
                -- WINDOW MOVE EFFECT
                -- --------------------------------------------

                move = {
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 350,
                },


                -- --------------------------------------------
                -- WINDOW RESIZE EFFECT
                -- --------------------------------------------

                resize = {
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 350,
                },


                -- --------------------------------------------
                -- LIVE MOVEMENT / DRAGGING / RESIZING
                -- --------------------------------------------

                movement = {
                    enabled = true,
                    workspace_movement = true,

                    options = {
                        smoke = {
                            -- Preserve the natural lag of the
                            -- smoke body while dragging.
                            drag_follow = 0,

                            -- Automatic reach.
                            trail_length = 0,

                            -- Automatic amount-based lifetime.
                            trail_lifetime = 0,

                            -- Neutral wake width.
                            trail_thickness = 1,

                            -- Condense back after movement.
                            reform = 0.48,
                            settle_speed = 1,

                            -- Smoke body shape and size.
                            mass = 0.45,
                            roundness = 0.7,
                        },
                    },
                },
            },


            -- ------------------------------------------------
            -- WORKSPACE EFFECTS
            -- ------------------------------------------------

            workspace = {
                enabled = true,

                -- The active dimensional transition.
                style = "cube",

                -- Empty path selects workspace.style.
                effect = "",
                effect_parameters = "{}",
                effect_duration = 600,

                options = {
                    cube = {
                        -- Inside-out cube: transition through
                        -- the interior of a dimensional room.
                        variant = "inside_out",

                        duration = 720,
                        curve = "gzml_dimension_tear",

                        inside_out = {
                            cube_tilt = 5,
                            zoom = 0.52,
                        },
                    },
                },
            },
        },
    },
})


-- ============================================================
-- END: DIMENSION TEAR
-- ============================================================
