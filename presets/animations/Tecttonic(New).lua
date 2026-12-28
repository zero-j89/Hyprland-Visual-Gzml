-- =========================================================
-- TECTONIC
-- Molten workspace + physical paper windows
-- =========================================================

hl.config({
    decoration = {
        wobble = { enabled = false }
    },

    plugin = {
        hyprimate = {
            window = {
                enabled = true,
                style = "paper",
                during_workspace_switch = false,

                options = {
                    paper = {
                        duration = 950,
                        crumpliness = 0.92,
                        shading = 0.95,
                        variation = 0.85,
                        fold_density = 0.92,
                        paper_stiffness = 0.48,
                        crumple_size = 0.25,
                        crumple_origin = "cursor",
                        force_direction = "rotational",
                        rotation_intensity = 0.92,
                        settling = 0.68,
                        simulation_quality = "high",

                        stiffness = 0.52,
                        inertia = 0.82,
                        settle_damping = 0.65,

                        move = {
                            style = "flutter",
                            flutter = {
                                air_resistance = 0.82,
                                intensity = 0.82,
                                frequency = 2.1,
                                lift = 0.65,
                                torsion = 0.85,
                            },
                        },

                        resize = {
                            fold_intensity = 0.9,
                            curl_intensity = 0.82,
                            crease_density = 0.85,
                        },
                    },
                },

                open = {
                    enabled = true,
                    options = {
                        paper = {
                            duration = 1100,
                            unfold_tension = 0.92,
                            crease_persistence = 0.88,
                        },
                    },
                },

                close = {
                    enabled = true,
                    options = {
                        paper = {
                            duration = 850,
                            crumple_origin = "random",
                            force_direction = "rotational",
                            rotation_intensity = 1.0,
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
                style = "lava",

                options = {
                    lava = {
                        variant = "pahoehoe",
                        window_behavior = "burn_up",

                        viscosity = 0.82,
                        cooling_rate = 0.42,
                        crust_amount = 0.36,
                        glow_intensity = 0.96,
                        detail_preservation = 0.58,
                        trail_smear = 0.82,
                        edge_drip = 0.72,
                        ash_amount = 0.28,

                        pahoehoe = {
                            rope_strength = 0.94,
                            fold_scale = 0.78,
                            ripple_speed = 0.58,
                            surface_roll = 0.92,
                        },
                    },
                },
            },
        },
    },
})