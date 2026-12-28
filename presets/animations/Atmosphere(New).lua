
--[[
    DMT — PRISMATIC REVERIE
    Hyprland 0.57+

    Concept:
      Prismatic refraction
      Chromatic depth
      Smooth dimensional movement
      Iridescent borders
      Soft luminous window edges

    No Smoke, Burn, Bubble, Paper, or Lava presets.
    No spring animations.
    No continuous animation loops.
]]

-- ============================================================
-- CUSTOM BEZIER CURVES
-- ============================================================

hl.curve("prism_smooth", {
    type = "bezier",
    points = {
        {0.22, 1.00},
        {0.36, 1.00},
    },
})

hl.curve("prism_decel", {
    type = "bezier",
    points = {
        {0.12, 0.82},
        {0.22, 1.00},
    },
})

hl.curve("prism_fade", {
    type = "bezier",
    points = {
        {0.40, 0.00},
        {0.20, 1.00},
    },
})


-- ============================================================
-- VISUAL FOUNDATION
-- ============================================================

hl.config({

    decoration = {

        rounding = 16,
        rounding_power = 3.2,

        active_opacity = 1.0,
        inactive_opacity = 0.96,

        -- Disable competing deformation systems.
        wobble = {
            enabled = false,
        },

        -- ----------------------------------------
        -- PRISMATIC BACKGROUND REFRACTION
        -- ----------------------------------------

        blur = {
            enabled = true,
            size = 9,
            passes = 2,

            brightness = 0.96,
            contrast = 1.12,

            noise = 0.014,
            vibrancy = 0.48,
            vibrancy_darkness = 0.18,

            ignore_opacity = true,
            new_optimizations = true,

            special = false,
            popups = false,
            xray = false,

            variant = "prism",

            glass = {
                refraction = 13.0,
                roughness = 0.42,
                size = 180,
            },
        },

        -- ----------------------------------------
        -- WINDOW SHADOW
        -- ----------------------------------------

        shadow = {
            enabled = true,
            range = 28,
            render_power = 3,
            sharp = false,
            scale = 1.0,
            offset = {0, 5},

            color = 0x664B25A8,
            color_inactive = 0x33231A48,
        },

        -- ----------------------------------------
        -- INNER LUMINOSITY
        -- ----------------------------------------

        glow = {
            enabled = true,

            color = 0x775DCCFF,
            color_inactive = 0x223F3677,

            range = 18,
            render_power = 3,
        },

        -- Keep movement clean rather than smeared.
        motion_blur = {
            enabled = false,
        },
    },


    -- ========================================================
    -- CHROMATIC BORDER PALETTE
    -- ========================================================

    general = {
        border_size = 2,

        col = {
            active_border = {
                colors = {
                    "rgba(5DE8E5FF)",
                    "rgba(8D78FFFF)",
                    "rgba(E76CEFFF)",
                    "rgba(5DE8E5FF)",
                },
                angle = 40,
            },

            inactive_border = {
                colors = {
                    "rgba(494267FF)",
                    "rgba(29243EFF)",
                },
                angle = 40,
            },
        },
    },
})


-- ============================================================
-- WINDOW ANIMATIONS
-- ============================================================

hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 9,
    bezier = "prism_smooth",
    style = "slide",
})

-- Opening: soft dimensional expansion.
hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 8,
    bezier = "prism_decel",
    style = "popin",
})

-- Closing: controlled contraction.
hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 8,
    bezier = "prism_smooth",
    style = "gnomed",
})

-- Dragging and resizing.
hl.animation({
    leaf = "windowsMove",
    enabled = true,
    speed = 9,
    bezier = "prism_smooth",
    style = "slide",
})


-- ============================================================
-- WORKSPACE ANIMATIONS
-- ============================================================

hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 11,
    bezier = "prism_smooth",
    style = "slidefade",
})

hl.animation({
    leaf = "workspacesIn",
    enabled = true,
    speed = 11,
    bezier = "prism_decel",
    style = "slidefade",
})

hl.animation({
    leaf = "workspacesOut",
    enabled = true,
    speed = 10,
    bezier = "prism_smooth",
    style = "slidefade",
})

hl.animation({
    leaf = "specialWorkspace",
    enabled = true,
    speed = 10,
    bezier = "prism_smooth",
    style = "slidefade",
})

hl.animation({
    leaf = "specialWorkspaceIn",
    enabled = true,
    speed = 10,
    bezier = "prism_decel",
    style = "slidefade",
})

hl.animation({
    leaf = "specialWorkspaceOut",
    enabled = true,
    speed = 9,
    bezier = "prism_smooth",
    style = "slidefade",
})


-- ============================================================
-- LAYER ANIMATIONS
-- ============================================================

hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 8,
    bezier = "prism_fade",
    style = "fade",
})

hl.animation({
    leaf = "layersIn",
    enabled = true,
    speed = 8,
    bezier = "prism_decel",
    style = "fade",
})

hl.animation({
    leaf = "layersOut",
    enabled = true,
    speed = 7,
    bezier = "prism_smooth",
    style = "fade",
})


-- ============================================================
-- FADE ANIMATION TREE
-- ============================================================

hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 7,
    bezier = "prism_fade",
})

hl.animation({
    leaf = "fadeIn",
    enabled = true,
    speed = 8,
    bezier = "prism_decel",
})

hl.animation({
    leaf = "fadeOut",
    enabled = true,
    speed = 7,
    bezier = "prism_smooth",
})

hl.animation({
    leaf = "fadeSwitch",
    enabled = true,
    speed = 8,
    bezier = "prism_fade",
})

hl.animation({
    leaf = "fadeShadow",
    enabled = true,
    speed = 8,
    bezier = "prism_smooth",
})

hl.animation({
    leaf = "fadeGlow",
    enabled = true,
    speed = 9,
    bezier = "prism_smooth",
})

hl.animation({
    leaf = "fadeDim",
    enabled = true,
    speed = 8,
    bezier = "prism_fade",
})

hl.animation({
    leaf = "fadeLayers",
    enabled = true,
    speed = 8,
    bezier = "prism_fade",
})

hl.animation({
    leaf = "fadePopups",
    enabled = true,
    speed = 7,
    bezier = "prism_fade",
})


-- ============================================================
-- BORDER AND DEPTH TRANSITIONS
-- ============================================================

hl.animation({
    leaf = "border",
    enabled = true,
    speed = 9,
    bezier = "prism_smooth",
})

-- Animate angular changes only when triggered.
hl.animation({
    leaf = "borderangle",
    enabled = true,
    speed = 14,
    bezier = "prism_smooth",
    style = "once",
})

hl.animation({
    leaf = "shadowangle",
    enabled = true,
    speed = 12,
    bezier = "prism_smooth",
    style = "once",
})

hl.animation({
    leaf = "glowangle",
    enabled = true,
    speed = 12,
    bezier = "prism_smooth",
    style = "once",
})


-- ============================================================
-- ZOOM AND MONITOR TRANSITIONS
-- ============================================================

hl.animation({
    leaf = "zoomFactor",
    enabled = true,
    speed = 10,
    bezier = "prism_smooth",
})

hl.animation({
    leaf = "monitorAdded",
    enabled = true,
    speed = 12,
    bezier = "prism_decel",
})
