-- PAPER REALITY
hl.config({
    animations = { enabled = true },
    general = {
        gaps_in = 4, gaps_out = 8,
        border_size = 2,
        resize_on_border = true,
        allow_tearing = false,
    },
    decoration = {
        rounding = 8,
        active_opacity = 1.0,
        inactive_opacity = 0.9,
        wobble = { enabled = false },
    },
    plugin = {
        hyprimate = {
            window = {
                enabled = true,
                style = "paper",
                open = { enabled = true },
                close = { enabled = true },
                movement = { enabled = true },
            },
        },
    },
})

hl.curve("paper_unfold", {
    type = "bezier",
    points = {{0.18, 1.0}, {0.25, 1.0}},
})

hl.curve("paper_fold", {
    type = "bezier",
    points = {{0.55, 0.0}, {0.85, 0.15}},
})

hl.curve("paper_drift", {
    type = "spring",
    mass = 1.1,
    stiffness = 75,
    dampening = 17,
})

hl.animation({leaf="windows", enabled=true, speed=7, spring="paper_drift", style="slide"})
hl.animation({leaf="windowsIn", enabled=true, speed=9, bezier="paper_unfold", style="popin 65%"})
hl.animation({leaf="windowsOut", enabled=true, speed=8, bezier="paper_fold", style="popin 65%"})
hl.animation({leaf="windowsMove", enabled=true, speed=7, spring="paper_drift", style="slide"})

hl.animation({leaf="border", enabled=true, speed=7, spring="paper_drift"})
hl.animation({leaf="borderangle", enabled=true, speed=8, spring="paper_drift"})

hl.animation({leaf="fade", enabled=true, speed=6, bezier="paper_unfold"})
hl.animation({leaf="fadeIn", enabled=true, speed=7, bezier="paper_unfold"})
hl.animation({leaf="fadeOut", enabled=true, speed=6, bezier="paper_fold"})
hl.animation({leaf="fadeSwitch", enabled=true, speed=6, bezier="paper_unfold"})
hl.animation({leaf="fadeShadow", enabled=true, speed=6, bezier="paper_unfold"})
hl.animation({leaf="fadeDim", enabled=true, speed=6, bezier="paper_unfold"})

hl.animation({leaf="layers", enabled=true, speed=7, spring="paper_drift", style="slide"})
hl.animation({leaf="layersIn", enabled=true, speed=8, bezier="paper_unfold", style="fade"})
hl.animation({leaf="layersOut", enabled=true, speed=7, bezier="paper_fold", style="fade"})

hl.animation({leaf="workspaces", enabled=true, speed=8, bezier="paper_unfold", style="slidefadevert"})
hl.animation({leaf="workspacesIn", enabled=true, speed=8, bezier="paper_unfold", style="slidefadevert"})
hl.animation({leaf="workspacesOut", enabled=true, speed=7, bezier="paper_fold", style="slidefadevert"})
hl.animation({leaf="specialWorkspace", enabled=true, speed=7, spring="paper_drift", style="slidefade"})
