-- CHROMATIC FRACTURE
hl.config({
    animations = { enabled = true },
    general = {
        gaps_in = 3, gaps_out = 6,
        border_size = 2,
        resize_on_border = true,
        allow_tearing = false,
    },
    decoration = {
        rounding = 12,
        active_opacity = 1.0,
        inactive_opacity = 0.89,
        wobble = { enabled = false },
    },
    plugin = {
        hyprimate = {
            window = {
                enabled = true,
                style = "swarm",
                open = { enabled = true },
                close = { enabled = true },
                movement = { enabled = true },
            },
        },
    },
})

hl.curve("fracture_in", {
    type = "bezier",
    points = {{0.15, 1.35}, {0.25, 1.0}},
})

hl.curve("fracture_out", {
    type = "bezier",
    points = {{0.45, 0.0}, {0.85, 0.10}},
})

hl.curve("fracture_motion", {
    type = "spring",
    mass = 0.75,
    stiffness = 135,
    dampening = 16,
})

hl.curve("fracture_heavy", {
    type = "spring",
    mass = 1.35,
    stiffness = 65,
    dampening = 14,
})

hl.animation({leaf="windows", enabled=true, speed=6, spring="fracture_heavy", style="gnomed"})
hl.animation({leaf="windowsIn", enabled=true, speed=9, bezier="fracture_in", style="popin 55%"})
hl.animation({leaf="windowsOut", enabled=true, speed=6, bezier="fracture_out", style="popin 55%"})
hl.animation({leaf="windowsMove", enabled=true, speed=6, spring="fracture_motion", style="slide"})

hl.animation({leaf="border", enabled=true, speed=8, spring="fracture_motion"})
hl.animation({leaf="borderangle", enabled=true, speed=6, spring="fracture_heavy"})

hl.animation({leaf="fade", enabled=true, speed=5, bezier="fracture_in"})
hl.animation({leaf="fadeIn", enabled=true, speed=6, bezier="fracture_in"})
hl.animation({leaf="fadeOut", enabled=true, speed=5, bezier="fracture_out"})
hl.animation({leaf="fadeSwitch", enabled=true, speed=5, bezier="fracture_in"})
hl.animation({leaf="fadeShadow", enabled=true, speed=6, bezier="fracture_in"})
hl.animation({leaf="fadeDim", enabled=true, speed=5, bezier="fracture_in"})

hl.animation({leaf="layers", enabled=true, speed=5, spring="fracture_motion", style="slide"})
hl.animation({leaf="layersIn", enabled=true, speed=7, bezier="fracture_in", style="popin"})
hl.animation({leaf="layersOut", enabled=true, speed=5, bezier="fracture_out", style="slide"})

hl.animation({leaf="workspaces", enabled=true, speed=8, spring="fracture_heavy", style="slidefade 85%"})
hl.animation({leaf="workspacesIn", enabled=true, speed=7, bezier="fracture_in", style="slide"})
hl.animation({leaf="workspacesOut", enabled=true, speed=6, bezier="fracture_out", style="slide"})
hl.animation({leaf="specialWorkspace", enabled=true, speed=7, spring="fracture_motion", style="slidefadevert"})
