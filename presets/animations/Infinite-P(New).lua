
-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║                       DMT — INFINITE PRISM                          ║
-- ║                                                                      ║
-- ║  Hyprland 0.57.2  |  Hyprimate 0.1.0                               ║
-- ║                                                                      ║
-- ║  IRIDESCENT BUBBLE WINDOWS  /  INSIDE-OUT CUBE WORKSPACES            ║
-- ║  FLUID GLASS  /  ULTRAVIOLET LIGHT  /  DIMENSIONAL MOTION             ║
-- ╚══════════════════════════════════════════════════════════════════════╝


-- ══════════════════════════════════════════════════════════════════════
-- 01. ANIMATION CURVES
-- ══════════════════════════════════════════════════════════════════════

-- Slow acceleration, smooth arrival.
hl.curve("prism_cube", {
    type = "bezier",
    points = {
        { 0.45, 0.02 },
        { 0.18, 1.00 },
    },
})

-- Smooth, controlled window emergence.
hl.curve("prism_emerge", {
    type = "bezier",
    points = {
        { 0.16, 0.78 },
        { 0.24, 1.00 },
    },
})

-- Quick response with a soft landing.
hl.curve("prism_motion", {
    type = "bezier",
    points = {
        { 0.22, 0.65 },
        { 0.30, 1.00 },
    },
})

-- Deliberate disappearance.
hl.curve("prism_dissolve", {
    type = "bezier",
    points = {
        { 0.55, 0.00 },
        { 0.85, 0.35 },
    },
})


-- ══════════════════════════════════════════════════════════════════════
-- 02. COMPOSITOR CONFIGURATION
-- ══════════════════════════════════════════════════════════════════════

hl.config({

    animations = {
        enabled = true,
    },

    general = {
        border_size = 2,
    },

    decoration = {

        rounding = 17,
        rounding_power = 3.0,

        active_opacity = 1.0,
        inactive_opacity = 1.0,

        -- Hyprimate handles window deformation.
        wobble = {
            enabled = false,
        },

        -- --------------------------------------------------------------
        -- FLUID GLASS
        -- --------------------------------------------------------------

        blur = {
            enabled = true,
            variant = "fluid_jar",

            size = 8,
            passes = 2,

            brightness = 1.03,
            contrast = 1.08,
            noise = 0.015,

            vibrancy = 0.42,
            vibrancy_darkness = 0.25,

            ignore_opacity = true,
            new_optimizations = true,

            input_methods = false,
            input_methods_ignorealpha = 0.2,

            popups = true,
            popups_ignorealpha = 0.2,

            proportional = false,
            special = false,
            xray = false,

            fluid_jar = {
                color = 0xA52A16FF,

                distortion = 8.0,
                fill_amount = 0.46,

                mass = 2.1,
                precision = 2.5,

                speed = 2.6,
                turbulence = 1.15,
            },
        },

        -- --------------------------------------------------------------
        -- DEEP SHADOW
        -- --------------------------------------------------------------

        shadow = {
            enabled = true,

            color = 0xC0000618,
            color_inactive = 0x65000818,

            offset = { 0, 7 },

            range = 24,
            render_power = 3,

            scale = 0.96,
            sharp = false,
        },

        -- --------------------------------------------------------------
        -- ULTRAVIOLET GLOW
        -- --------------------------------------------------------------

        glow = {
            enabled = true,

            color = 0x963CFFFF,
            color_inactive = 0x351A48FF,

            range = 17,
            render_power = 2,
        },

        -- Subtle motion blur.
        motion_blur = {
            enabled = true,
            samples = 4,
        },
    },


-- ══════════════════════════════════════════════════════════════════════
-- 03. HYPRIMATE EFFECTS
-- ══════════════════════════════════════════════════════════════════════

    plugin = {

        ["hyprimate"] = {

            -- ----------------------------------------------------------
            -- WINDOW ANIMATION
            -- ----------------------------------------------------------

            window = {

                enabled = true,

                style = "bubble",

                during_workspace_switch = false,

                -- Shared bubble-film simulation.
                options = {

                    bubble = {

                        strength = 0.88,

                        -- Small bubbles form along the trailing film.
                        microbubbles = 0.72,

                        -- Elongated iridescent trails.
                        trail = 0.68,

                        -- Pillow gives windows organic rounded edges
                        -- without turning them into circular discs.
                        shape = "pillow",

                        roundness = 0.82,
                        shape_speed = 1050,

                        -- Preserve window readability.
                        transparency = 0.84,
                    },
                },

                -- ------------------------------------------------------
                -- OPENING
                -- ------------------------------------------------------

                open = {

                    enabled = true,

                    options = {

                        bubble = {

                            count = 150,
                            birth_rate = 1.15,

                            size_variation = 0.82,
                            growth_variation = 0.68,

                            interaction = 1.15,
                            damping = 1.05,

                            buoyancy = 1.0,
                            linger = 0.65,
                        },
                    },
                },

                -- ------------------------------------------------------
                -- CLOSING
                -- ------------------------------------------------------

                close = {
                    enabled = true,
                },

                -- ------------------------------------------------------
                -- DRAGGING AND MOVEMENT
                -- ------------------------------------------------------

                movement = {

                    enabled = true,

                    workspace_movement = false,

                    options = {

                        bubble = {

                            -- More film during dragging.
                            strength = 1.05,

                            microbubbles = 0.78,
                            trail = 0.82,

                            shape = "pillow",
                            roundness = 0.88,

                            shape_speed = 900,

                            -- Keep the window content visible.
                            transparency = 0.78,
                        },
                    },
                },
            },


            -- ----------------------------------------------------------
            -- WORKSPACE TRANSITION: INSIDE-OUT CUBE
            -- ----------------------------------------------------------

            workspace = {

                enabled = true,

                style = "cube",

                options = {

                    cube = {

                        -- The viewer travels inside the cube.
                        variant = "inside_out",

                        -- 1.5 seconds: slower, more theatrical travel.
                        duration = 1500,

                        curve = "prism_cube",

                        inside_out = {

                            -- A slight upward tilt adds depth without
                            -- making the rotation feel unstable.
                            cube_tilt = 4.0,

                            -- More camera retreat gives the cube
                            -- room to reveal its surrounding faces.
                            zoom = 0.52,
                        },
                    },
                },
            },
        },
    },
})


-- ══════════════════════════════════════════════════════════════════════
-- 04. NATIVE ANIMATION HELPER
-- ══════════════════════════════════════════════════════════════════════

local function prism_animation(leaf, speed, curve, style)

    local settings = {
        leaf = leaf,
        enabled = true,
        speed = speed,
        bezier = curve,
    }

    if style ~= nil then
        settings.style = style
    end

    hl.animation(settings)
end


-- ══════════════════════════════════════════════════════════════════════
-- 05. GLOBAL ANIMATION
-- ══════════════════════════════════════════════════════════════════════

prism_animation(
    "global",
    10,
    "prism_motion"
)


-- ══════════════════════════════════════════════════════════════════════
-- 06. WINDOW OPENING AND CLOSING
-- ══════════════════════════════════════════════════════════════════════

prism_animation(
    "windows",
    9,
    "prism_emerge",
    "popin 96%"
)

prism_animation(
    "windowsIn",
    10,
    "prism_emerge",
    "popin 90%"
)

prism_animation(
    "windowsOut",
    8,
    "prism_dissolve",
    "popin 96%"
)


-- ══════════════════════════════════════════════════════════════════════
-- 07. WINDOW MOVEMENT
-- ══════════════════════════════════════════════════════════════════════

-- Bubble deformation is handled by Hyprimate.
-- Native movement stays smooth and responsive.

prism_animation(
    "windowsMove",
    4,
    "prism_motion"
)


-- ══════════════════════════════════════════════════════════════════════
-- 08. LAYERS AND DESKTOP PANELS
-- ══════════════════════════════════════════════════════════════════════

prism_animation(
    "layers",
    9,
    "prism_emerge",
    "fade"
)

prism_animation(
    "layersIn",
    9,
    "prism_emerge",
    "fade"
)

prism_animation(
    "layersOut",
    8,
    "prism_dissolve",
    "fade"
)


-- ══════════════════════════════════════════════════════════════════════
-- 09. WINDOW FADES
-- ══════════════════════════════════════════════════════════════════════

prism_animation("fade", 7, "prism_motion")

prism_animation("fadeIn", 8, "prism_emerge")

prism_animation("fadeOut", 7, "prism_dissolve")

prism_animation("fadeSwitch", 6, "prism_motion")

prism_animation("fadeShadow", 6, "prism_motion")

prism_animation("fadeDim", 7, "prism_motion")


-- ══════════════════════════════════════════════════════════════════════
-- 10. LAYER FADES
-- ══════════════════════════════════════════════════════════════════════

prism_animation("fadeLayers", 8, "prism_motion")

prism_animation("fadeLayersIn", 8, "prism_emerge")

prism_animation("fadeLayersOut", 7, "prism_dissolve")


-- ══════════════════════════════════════════════════════════════════════
-- 11. POPUP FADES
-- ══════════════════════════════════════════════════════════════════════

prism_animation("fadePopups", 7, "prism_motion")

prism_animation("fadePopupsIn", 7, "prism_emerge")

prism_animation("fadePopupsOut", 6, "prism_dissolve")


-- ══════════════════════════════════════════════════════════════════════
-- 12. DISPLAY POWER TRANSITIONS
-- ══════════════════════════════════════════════════════════════════════

prism_animation(
    "fadeDpms",
    10,
    "prism_dissolve"
)


-- ══════════════════════════════════════════════════════════════════════
-- 13. BORDER TRANSITIONS
-- ══════════════════════════════════════════════════════════════════════

prism_animation(
    "border",
    6,
    "prism_motion"
)


-- ══════════════════════════════════════════════════════════════════════
-- 14. WORKSPACE TRANSITIONS
-- ══════════════════════════════════════════════════════════════════════

-- Hyprimate handles the 3D cube.
-- Native workspace animation uses fade rather than a competing slide.

prism_animation(
    "workspaces",
    15,
    "prism_cube",
    "fade"
)

prism_animation(
    "workspacesIn",
    15,
    "prism_cube",
    "fade"
)

prism_animation(
    "workspacesOut",
    14,
    "prism_cube",
    "fade"
)


-- ══════════════════════════════════════════════════════════════════════
-- 15. SPECIAL WORKSPACES / SCRATCHPADS
-- ══════════════════════════════════════════════════════════════════════

-- These remain separate from the normal cube transition.

prism_animation(
    "specialWorkspace",
    10,
    "prism_emerge",
    "slidefadevert 12%"
)

prism_animation(
    "specialWorkspaceIn",
    10,
    "prism_emerge",
    "slidefadevert 12%"
)

prism_animation(
    "specialWorkspaceOut",
    9,
    "prism_dissolve",
    "slidefadevert 12%"
)


-- ══════════════════════════════════════════════════════════════════════
-- 16. SCREEN ZOOM
-- ══════════════════════════════════════════════════════════════════════

prism_animation(
    "zoomFactor",
    9,
    "prism_cube"
)


-- ══════════════════════════════════════════════════════════════════════
-- 17. MONITOR ARRIVAL
-- ══════════════════════════════════════════════════════════════════════

prism_animation(
    "monitorAdded",
    10,
    "prism_emerge"
)


-- ══════════════════════════════════════════════════════════════════════
-- END: DMT — INFINITE PRISM
-- ══════════════════════════════════════════════════════════════════════
