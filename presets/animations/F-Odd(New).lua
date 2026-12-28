
-- ╔══════════════════════════════════════════════════════════════════════╗
-- ║                         DMT — FRACTAL ODYSSEY                       ║
-- ║                                                                      ║
-- ║  Hyprland 0.57.2  |  Hyprimate 0.1.0                               ║
-- ║                                                                      ║
-- ║  SMOKE WINDOWS  /  SOLAR SYSTEM WORKSPACES  /  FLUID GLASS           ║
-- ║  Violet • Ultraviolet • Magenta • Cyan • Deep Space                  ║
-- ╚══════════════════════════════════════════════════════════════════════╝


-- ══════════════════════════════════════════════════════════════════════
-- 01. MOTION CURVES
-- ══════════════════════════════════════════════════════════════════════

hl.curve("dmt_smooth", {
    type = "bezier",
    points = {
        { 0.22, 0.72 },
        { 0.22, 1.00 },
    },
})

hl.curve("dmt_orbit", {
    type = "bezier",
    points = {
        { 0.42, 0.00 },
        { 0.18, 1.00 },
    },
})

hl.curve("dmt_settle", {
    type = "bezier",
    points = {
        { 0.18, 0.75 },
        { 0.25, 1.00 },
    },
})

hl.curve("dmt_drag", {
    type = "bezier",
    points = {
        { 0.12, 0.00 },
        { 0.22, 1.00 },
    },
})


-- ══════════════════════════════════════════════════════════════════════
-- 02. GLOBAL COMPOSITOR CONFIGURATION
-- ══════════════════════════════════════════════════════════════════════

hl.config({

    animations = {
        enabled = true,
        workspace_wraparound = false,
    },

    general = {
        border_size = 2,

col = {
    active_border = {
        colors = {
            "rgba(7040CFFF)", -- Deep ultraviolet
            "rgba(B34DDBFF)", -- Orchid / spectral violet
            "rgba(35D9D0FF)", -- Iridescent turquoise
        },
        angle = 45,
    },

    inactive_border = "rgba(302044CC)",
},
    },

    decoration = {

        rounding = 16,
        rounding_power = 3.2,

        active_opacity = 1.0,
        inactive_opacity = 1.0,

        -- Hyprimate owns window deformation.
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

            brightness = 1.04,
            contrast = 1.06,
            noise = 0.014,

            vibrancy = 0.38,
            vibrancy_darkness = 0.22,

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
                color = 0xB03F22FF,

                distortion = 7.8,
                fill_amount = 0.48,

                mass = 1.8,
                precision = 2.0,

                speed = 3.2,
                turbulence = 1.3,
            },
        },

        -- --------------------------------------------------------------
        -- DEPTH SHADOW
        -- --------------------------------------------------------------

        shadow = {
            enabled = true,

            color = 0xB0000618,
            color_inactive = 0x50000012,

            offset = { 0, 6 },

            range = 22,
            render_power = 3,

            scale = 0.96,
            sharp = false,
        },

        -- --------------------------------------------------------------
        -- INNER SPECTRAL GLOW
        -- --------------------------------------------------------------

        glow = {
            enabled = true,

            color = 0x783DFFFF,
            color_inactive = 0x25152FFF,

            range = 14,
            render_power = 2,
        },

        -- Subtle movement blur.
        motion_blur = {
            enabled = true,
            samples = 3,
        },
    },


-- ══════════════════════════════════════════════════════════════════════
-- 03. HYPRIMATE
-- ══════════════════════════════════════════════════════════════════════

    plugin = {

        ["hyprimate"] = {

            -- ----------------------------------------------------------
            -- WINDOW MATERIAL
            -- ----------------------------------------------------------

            window = {

                enabled = true,

                -- Smoke creates organic, flowing, fractal-like
                -- deformation and trailing wisps.
                style = "smoke",

                -- Keep window deformation separate from workspace
                -- scene transitions.
                during_workspace_switch = false,

                options = {

                    smoke = {
                        strength = 0.88,
                        turbulence = 0.56,
                        trail = 0.58,

                        -- Zero alpha preserves content-coloured smoke.
                        color = 0x00000000,

                        density = 0.90,
                        variation = 0.20,
                    },
                },

                -- ------------------------------------------------------
                -- WINDOW OPENING
                -- ------------------------------------------------------

                open = {
                    enabled = true,

                    options = {
                        smoke = {
                            direction = "inside",
                            turbulence = 0.48,
                        },
                    },
                },

                -- ------------------------------------------------------
                -- WINDOW CLOSING
                -- ------------------------------------------------------

                close = {
                    enabled = true,

                    options = {
                        smoke = {
                            direction = "bottom",
                            turbulence = 0.68,
                        },
                    },
                },

                -- ------------------------------------------------------
                -- WINDOW DRAGGING / MOVEMENT
                -- ------------------------------------------------------

                movement = {

                    enabled = true,

                    workspace_movement = false,

                    options = {

                        smoke = {

                            -- The smoke follows the dragged window
                            -- rather than remaining detached.
                            drag_follow = 0.30,

                            -- Trailing filaments.
                            trail_length = 0.58,
                            trail_lifetime = 0.58,
                            trail_thickness = 0.90,

                            -- How the window reforms after dragging.
                            reform = 0.40,
                            settle_speed = 0.85,

                            -- Controlled physical response.
                            mass = 0.58,
                            roundness = 0.76,
                        },
                    },
                },
            },


            -- ----------------------------------------------------------
            -- WORKSPACE MATERIAL
            -- ----------------------------------------------------------

            workspace = {

                enabled = true,
                style = "planet_hop",

                options = {

                    planet_hop = {

                        -- The desktop becomes a curved planetary
                        -- surface instead of a flat sliding panel.
                        window_mode = "surface",

                        -- Keep panels and shell overlays in HUD space.
                        overlay_mode = "hud",

                        -- Include the workspaces across the outputs
                        -- in a deterministic solar-system arrangement.
                        planet_layout = "solar_system",

                        duration = 1150,
                        curve = "dmt_orbit",

                        live_boundary = 0.22,
                        sampling_quality = 2,

                        -- Planetary geometry.
                        planet_size = 1.0,
                        planet_separation = 4.0,

                        solar_vertical_spread = 0.72,
                        solar_background_scale = 0.78,

                        planet_coverage = 0.72,

                        -- Environmental lighting.
                        indirect_brightness = 0.20,
                        elevation = 0.22,
                        fade = 0.16,

                        rotation_enabled = true,
                        rotation_limit = 0.38,

                        -- Deep-space star field.
                        stars_enabled = true,
                        star_density = 0.70,
                        star_parallax = 1.15,

                        -- Atmospheric edge lighting.
                        atmosphere_enabled = true,
                        atmosphere_intensity = 0.42,
                        atmosphere_thickness = 0.035,

                        -- Directional illumination.
                        lighting_enabled = true,

                        light_direction_x = -0.6,
                        light_direction_y = -0.3,
                        light_direction_z = 1.0,

                        night_brightness = 0.40,

                        -- Planetary cloud layers.
                        clouds_enabled = true,

                        cloud_coverage = 0.50,
                        cloud_opacity = 0.20,
                        cloud_speed = 0.030,

                        -- Surface depth and relief.
                        depth_enabled = true,
                        depth_strength = 0.020,

                        -- Empty means use procedural relief.
                        depth_source = "",
                    },
                },
            },
        },
    },
})


-- ══════════════════════════════════════════════════════════════════════
-- 04. NATIVE ANIMATION HELPER
-- ══════════════════════════════════════════════════════════════════════

local function dmt_animation(leaf, speed, curve, style)

    local animation = {
        leaf = leaf,
        enabled = true,
        speed = speed,
        bezier = curve,
    }

    if style ~= nil then
        animation.style = style
    end

    hl.animation(animation)
end


-- ══════════════════════════════════════════════════════════════════════
-- 05. GLOBAL MOTION
-- ══════════════════════════════════════════════════════════════════════

dmt_animation(
    "global",
    8,
    "dmt_smooth"
)


-- ══════════════════════════════════════════════════════════════════════
-- 06. WINDOWS
-- ══════════════════════════════════════════════════════════════════════

-- General window behavior.
dmt_animation(
    "windows",
    8,
    "dmt_settle",
    "popin 96%"
)

-- Opening.
dmt_animation(
    "windowsIn",
    8,
    "dmt_settle",
    "popin 92%"
)

-- Closing.
dmt_animation(
    "windowsOut",
    7,
    "dmt_smooth",
    "popin 96%"
)

-- Dragging, movement and resizing.
-- Hyprimate supplies the smoke deformation;
-- native animation supplies the underlying motion timing.
dmt_animation(
    "windowsMove",
    2,
    "dmt_drag"
)


-- ══════════════════════════════════════════════════════════════════════
-- 07. LAYERS / PANELS / OVERLAYS
-- ══════════════════════════════════════════════════════════════════════

dmt_animation(
    "layers",
    8,
    "dmt_smooth",
    "fade"
)

dmt_animation(
    "layersIn",
    8,
    "dmt_settle",
    "fade"
)

dmt_animation(
    "layersOut",
    7,
    "dmt_smooth",
    "fade"
)


-- ══════════════════════════════════════════════════════════════════════
-- 08. WINDOW FADING
-- ══════════════════════════════════════════════════════════════════════

dmt_animation("fade", 6, "dmt_smooth")

dmt_animation("fadeIn", 7, "dmt_settle")

dmt_animation("fadeOut", 6, "dmt_smooth")

dmt_animation("fadeSwitch", 5, "dmt_smooth")

dmt_animation("fadeShadow", 5, "dmt_smooth")

dmt_animation("fadeGlow", 6, "dmt_smooth")

dmt_animation("fadeDim", 6, "dmt_smooth")


-- ══════════════════════════════════════════════════════════════════════
-- 09. LAYER FADING
-- ══════════════════════════════════════════════════════════════════════

dmt_animation("fadeLayers", 7, "dmt_smooth")

dmt_animation("fadeLayersIn", 7, "dmt_settle")

dmt_animation("fadeLayersOut", 6, "dmt_smooth")


-- ══════════════════════════════════════════════════════════════════════
-- 10. POPUP FADING
-- ══════════════════════════════════════════════════════════════════════

dmt_animation("fadePopups", 6, "dmt_smooth")

dmt_animation("fadePopupsIn", 6, "dmt_settle")

dmt_animation("fadePopupsOut", 5, "dmt_smooth")


-- ══════════════════════════════════════════════════════════════════════
-- 11. DISPLAY POWER TRANSITIONS
-- ══════════════════════════════════════════════════════════════════════

dmt_animation(
    "fadeDpms",
    8,
    "dmt_smooth"
)


-- ══════════════════════════════════════════════════════════════════════
-- 12. SPECTRAL BORDERS
-- ══════════════════════════════════════════════════════════════════════

dmt_animation(
    "border",
    5,
    "dmt_smooth"
)

-- One-shot gradient rotation on focus changes.
-- No continuous rendering loop.
dmt_animation(
    "borderangle",
    9,
    "dmt_settle",
    "once"
)


-- ══════════════════════════════════════════════════════════════════════
-- 13. SHADOW ANGLE
-- ══════════════════════════════════════════════════════════════════════

dmt_animation(
    "shadowangle",
    9,
    "dmt_settle",
    "once"
)


-- ══════════════════════════════════════════════════════════════════════
-- 14. GLOW ANGLE
-- ══════════════════════════════════════════════════════════════════════

dmt_animation(
    "glowangle",
    9,
    "dmt_settle",
    "once"
)


-- ══════════════════════════════════════════════════════════════════════
-- 15. NORMAL WORKSPACE CHANGES
-- ══════════════════════════════════════════════════════════════════════

-- Hyprimate handles the planetary journey.
-- Native fades provide the compositor's normal animation behavior.

dmt_animation(
    "workspaces",
    10,
    "dmt_orbit",
    "fade"
)

dmt_animation(
    "workspacesIn",
    10,
    "dmt_orbit",
    "fade"
)

dmt_animation(
    "workspacesOut",
    9,
    "dmt_smooth",
    "fade"
)


-- ══════════════════════════════════════════════════════════════════════
-- 16. SPECIAL WORKSPACES / SCRATCHPADS
-- ══════════════════════════════════════════════════════════════════════

-- Different from normal planetary workspace travel:
-- special workspaces enter and leave vertically.

dmt_animation(
    "specialWorkspace",
    8,
    "dmt_settle",
    "slidefadevert 14%"
)

dmt_animation(
    "specialWorkspaceIn",
    8,
    "dmt_settle",
    "slidefadevert 14%"
)

dmt_animation(
    "specialWorkspaceOut",
    7,
    "dmt_smooth",
    "slidefadevert 14%"
)


-- ══════════════════════════════════════════════════════════════════════
-- 17. SCREEN ZOOM
-- ══════════════════════════════════════════════════════════════════════

dmt_animation(
    "zoomFactor",
    8,
    "dmt_orbit"
)


-- ══════════════════════════════════════════════════════════════════════
-- 18. MONITOR ARRIVAL
-- ══════════════════════════════════════════════════════════════════════

dmt_animation(
    "monitorAdded",
    10,
    "dmt_settle"
)


-- ══════════════════════════════════════════════════════════════════════
-- END: DMT — FRACTAL ODYSSEY
-- ══════════════════════════════════════════════════════════════════════
