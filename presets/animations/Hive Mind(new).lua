-- =========================================================
-- HIVE MIND
-- Living window swarm + rotating workspace wheel
-- =========================================================

hl.config({
    decoration = {
        wobble = { enabled = false }
    },

    plugin = {
        hyprimate = {
            window = {
                enabled = true,
                style = "swarm",
                during_workspace_switch = false,

                options = {
                    swarm = {
                        sprite = "spider",
                        count = 340,
                        speed = 1900,
                        stagger = 1.05,
                        cohesion = 0.72,
                        separation = 0.82,
                        agility = 0.86,
                        settling = 0.25,
                        wander = 0.72,
                        variation = 0.92,
                    },
                },

                open = {
                    enabled = true,
                    options = {
                        swarm = {
                            duration = 950,
                            lone_window_sides = "all",
                        },
                    },
                },

                close = {
                    enabled = true,
                    options = {
                        swarm = {
                            duration = 1150,
                            lone_window_sides = "all",
                        },
                    },
                },

                movement = {
                    enabled = true,
                    workspace_movement = false,
                },
            },

            workspace = {
                enabled = true,
                style = "rotation",

                options = {
                    rotation = {
                        duration = 950,
                        curve = "default",
                        gap_fill_style = "morph",
                        keep_overlays_static = true,
                    },
                },
            },
        },
    },
})