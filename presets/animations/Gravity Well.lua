-- GRAVITY WELL
hl.config({
    animations = { enabled = true },
    general = {
        gaps_in = 3, gaps_out = 7,
        border_size = 2,
        resize_on_border = true,
        allow_tearing = false,
    },
    decoration = {
        rounding = 18,
        active_opacity = 0.98,
        inactive_opacity = 0.88,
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

hl.curve("gravity_in", {
    type = "bezier",
    points = {{0.12, 0.0}, {0.18, 1.0}},
})

hl.curve("gravity_out", {
    type = "bezier",
    points = {{0.65, 0.0}, {0.85, 0.15}},
})

hl.curve("gravity_drag", {
    type = "spring",
    mass = 1.4,
    stiffness = 75,
    dampening = 16,
})

hl.curve("gravity_snap", {
    type = "spring",
    mass = 0.8,
    stiffness = 145,
    dampening = 18,
})

hl.animation({leaf="windows", enabled=true, speed=7, spring="gravity_drag", style="popin 92%"})
hl.animation({leaf="windowsIn", enabled=true, speed=8, bezier="gravity_in", style="popin 15%"})
hl.animation({leaf="windowsOut", enabled=true, speed=7, bezier="gravity_out", style="popin 15%"})
hl.animation({leaf="windowsMove", enabled=true, speed=7, spring="gravity_drag", style="slide"})

hl.animation({leaf="border", enabled=true, speed=7, spring="gravity_snap"})
hl.animation({leaf="borderangle", enabled=true, speed=8, spring="gravity_drag"})

hl.animation({leaf="fade", enabled=true, speed=6, bezier="gravity_in"})
hl.animation({leaf="fadeIn", enabled=true, speed=7, bezier="gravity_in"})
hl.animation({leaf="fadeOut", enabled=true, speed=6, bezier="gravity_out"})
hl.animation({leaf="fadeSwitch", enabled=true, speed=5, bezier="gravity_in"})
hl.animation({leaf="fadeShadow", enabled=true, speed=6, bezier="gravity_in"})
hl.animation({leaf="fadeDim", enabled=true, speed=6, bezier="gravity_in"})

hl.animation({leaf="layers", enabled=true, speed=6, spring="gravity_snap", style="fade"})
hl.animation({leaf="layersIn", enabled=true, speed=7, bezier="gravity_in", style="fade"})
hl.animation({leaf="layersOut", enabled=true, speed=6, bezier="gravity_out", style="fade"})

hl.animation({leaf="workspaces", enabled=true, speed=9, spring="gravity_drag", style="slidefade"})
hl.animation({leaf="workspacesIn", enabled=true, speed=8, bezier="gravity_in", style="slidefade"})
hl.animation({leaf="workspacesOut", enabled=true, speed=8, bezier="gravity_out", style="slidefade"})
hl.animation({leaf="specialWorkspace", enabled=true, speed=7, spring="gravity_snap", style="slidefadevert"})
