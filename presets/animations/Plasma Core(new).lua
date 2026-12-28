-- PLASMA CORE
hl.config({
    animations = { enabled = true },
    general = {
        gaps_in = 3, gaps_out = 6,
        border_size = 2,
        resize_on_border = true,
        allow_tearing = false,
    },
    decoration = {
        rounding = 18,
        active_opacity = 0.99,
        inactive_opacity = 0.87,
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
        },
    },
})

hl.curve("plasma_in", {
    type = "bezier",
    points = {{0.12, 1.0}, {0.25, 1.0}},
})

hl.curve("plasma_out", {
    type = "bezier",
    points = {{0.60, 0.0}, {0.90, 0.1}},
})

hl.curve("plasma_flow", {
    type = "spring",
    mass = 0.9,
    stiffness = 110,
    dampening = 13,
})

hl.curve("plasma_settle", {
    type = "spring",
    mass = 1.1,
    stiffness = 80,
    dampening = 19,
})

hl.animation({leaf="windows", enabled=true, speed=6, spring="plasma_flow", style="gnomed"})
hl.animation({leaf="windowsIn", enabled=true, speed=8, bezier="plasma_in", style="popin 40%"})
hl.animation({leaf="windowsOut", enabled=true, speed=7, bezier="plasma_out", style="popin 40%"})
hl.animation({leaf="windowsMove", enabled=true, speed=6, spring="plasma_settle", style="slide"})

hl.animation({leaf="border", enabled=true, speed=7, spring="plasma_settle"})
hl.animation({leaf="borderangle", enabled=true, speed=7, spring="plasma_flow"})

hl.animation({leaf="fade", enabled=true, speed=5, bezier="plasma_in"})
hl.animation({leaf="fadeIn", enabled=true, speed=6, bezier="plasma_in"})
hl.animation({leaf="fadeOut", enabled=true, speed=5, bezier="plasma_out"})
hl.animation({leaf="fadeSwitch", enabled=true, speed=5, bezier="plasma_in"})
hl.animation({leaf="fadeShadow", enabled=true, speed=6, bezier="plasma_in"})
hl.animation({leaf="fadeDim", enabled=true, speed=5, bezier="plasma_in"})

hl.animation({leaf="layers", enabled=true, speed=6, spring="plasma_settle", style="slide"})
hl.animation({leaf="layersIn", enabled=true, speed=7, bezier="plasma_in", style="popin"})
hl.animation({leaf="layersOut", enabled=true, speed=6, bezier="plasma_out", style="fade"})

hl.animation({leaf="workspaces", enabled=true, speed=8, spring="plasma_flow", style="slidefade"})
hl.animation({leaf="workspacesIn", enabled=true, speed=8, bezier="plasma_in", style="slidefade"})
hl.animation({leaf="workspacesOut", enabled=true, speed=7, bezier="plasma_out", style="slidefade"})
hl.animation({leaf="specialWorkspace", enabled=true, speed=7, spring="plasma_settle", style="slidefadevert"})