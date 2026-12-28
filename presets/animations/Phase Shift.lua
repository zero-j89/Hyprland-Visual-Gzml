-- PHASE SHIFT
hl.config({
    animations = { enabled = true },
    general = {
        gaps_in = 4, gaps_out = 8,
        border_size = 2,
        resize_on_border = true,
        allow_tearing = false,
    },
    decoration = {
        rounding = 20,
        active_opacity = 0.97,
        inactive_opacity = 0.86,
        wobble = { enabled = false },
    },
    plugin = {
        hyprimate = {
            window = {
                enabled = true,
                style = "bubble",
                open = { enabled = true },
                close = { enabled = true },
                movement = { enabled = true },
            },
        },
    },
})

hl.curve("phase_in", {
    type = "bezier",
    points = {{0.20, 1.25}, {0.35, 1.0}},
})

hl.curve("phase_out", {
    type = "bezier",
    points = {{0.50, 0.0}, {0.80, -0.15}},
})

hl.curve("phase_motion", {
    type = "spring",
    mass = 0.9,
    stiffness = 115,
    dampening = 17,
})

hl.curve("phase_settle", {
    type = "spring",
    mass = 1.1,
    stiffness = 85,
    dampening = 19,
})

hl.animation({leaf="windows", enabled=true, speed=6, spring="phase_motion", style="gnomed"})
hl.animation({leaf="windowsIn", enabled=true, speed=8, bezier="phase_in", style="popin 35%"})
hl.animation({leaf="windowsOut", enabled=true, speed=7, bezier="phase_out", style="popin 35%"})
hl.animation({leaf="windowsMove", enabled=true, speed=7, spring="phase_settle", style="slide"})

hl.animation({leaf="border", enabled=true, speed=8, spring="phase_settle"})
hl.animation({leaf="borderangle", enabled=true, speed=8, spring="phase_motion"})

hl.animation({leaf="fade", enabled=true, speed=6, bezier="phase_in"})
hl.animation({leaf="fadeIn", enabled=true, speed=7, bezier="phase_in"})
hl.animation({leaf="fadeOut", enabled=true, speed=6, bezier="phase_out"})
hl.animation({leaf="fadeSwitch", enabled=true, speed=5, bezier="phase_in"})
hl.animation({leaf="fadeShadow", enabled=true, speed=6, bezier="phase_in"})
hl.animation({leaf="fadeDim", enabled=true, speed=5, bezier="phase_in"})

hl.animation({leaf="layers", enabled=true, speed=6, spring="phase_settle", style="slide"})
hl.animation({leaf="layersIn", enabled=true, speed=7, bezier="phase_in", style="popin"})
hl.animation({leaf="layersOut", enabled=true, speed=6, bezier="phase_out", style="fade"})

hl.animation({leaf="workspaces", enabled=true, speed=8, spring="phase_motion", style="slidefadevert 75%"})
hl.animation({leaf="workspacesIn", enabled=true, speed=7, bezier="phase_in", style="slidevert"})
hl.animation({leaf="workspacesOut", enabled=true, speed=7, bezier="phase_out", style="slidevert"})
hl.animation({leaf="specialWorkspace", enabled=true, speed=7, spring="phase_settle", style="slidefade"})
