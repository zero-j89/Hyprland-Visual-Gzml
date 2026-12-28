-- PLANET HOP
hl.config({
    animations = { enabled = true },
    general = {
        gaps_in = 3, gaps_out = 7,
        border_size = 2,
        resize_on_border = true,
        allow_tearing = false,
    },
    decoration = {
        rounding = 16,
        active_opacity = 0.98,
        inactive_opacity = 0.90,
        wobble = { enabled = false },
    },
    plugin = {
        hyprimate = {
            window = {
                enabled = true,
                style = "liquid",
                open = { enabled = true },
                close = { enabled = true },
                movement = { enabled = true },
            },

            workspace = {
                enabled = true,
                style = "planet_hop",
            },
        },
    },
})

hl.curve("planet_motion", {
    type = "bezier",
    points = {{0.18, 1.0}, {0.25, 1.0}},
})

hl.curve("planet_drift", {
    type = "spring",
    mass = 1.2,
    stiffness = 65,
    dampening = 17,
})

hl.animation({leaf="windows", enabled=true, speed=6, spring="planet_drift", style="slide"})
hl.animation({leaf="windowsIn", enabled=true, speed=7, bezier="planet_motion", style="popin 75%"})
hl.animation({leaf="windowsOut", enabled=true, speed=7, bezier="planet_motion", style="popin 75%"})
hl.animation({leaf="windowsMove", enabled=true, speed=6, spring="planet_drift", style="slide"})

hl.animation({leaf="border", enabled=true, speed=7, spring="planet_drift"})
hl.animation({leaf="borderangle", enabled=true, speed=7, spring="planet_drift"})

hl.animation({leaf="fade", enabled=true, speed=6, bezier="planet_motion"})
hl.animation({leaf="fadeIn", enabled=true, speed=7, bezier="planet_motion"})
hl.animation({leaf="fadeOut", enabled=true, speed=6, bezier="planet_motion"})
hl.animation({leaf="fadeSwitch", enabled=true, speed=6, bezier="planet_motion"})
hl.animation({leaf="fadeShadow", enabled=true, speed=6, bezier="planet_motion"})
hl.animation({leaf="fadeDim", enabled=true, speed=6, bezier="planet_motion"})

hl.animation({leaf="layers", enabled=true, speed=6, spring="planet_drift", style="slide"})
hl.animation({leaf="layersIn", enabled=true, speed=7, bezier="planet_motion", style="fade"})
hl.animation({leaf="layersOut", enabled=true, speed=7, bezier="planet_motion", style="fade"})

-- Hyprimate handles workspace transitions.
hl.animation({leaf="workspaces", enabled=false})
hl.animation({leaf="workspacesIn", enabled=false})
hl.animation({leaf="workspacesOut", enabled=false})

hl.animation({leaf="specialWorkspace", enabled=true, speed=7, spring="planet_drift", style="slidefade"})