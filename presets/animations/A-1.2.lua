
--[[
    CHROMATIC DREAMSTATE
    GZML Visual Tools / Hyprland Lua

    HYPRIMATE
      Smoke: window open, close, movement, resize
      Planet Hop: workspace transitions

    HYPRWINDOWSHADE
      Fractal movement shader
      Crystalline resize shader
      Planetary workspace shader
      Focus / unfocus / urgency effects
      Float / tile / fullscreen transitions
      Layer open / close animations

    HYPRLAND
      Native window, layer, popup, workspace and fade animations
      Rounded windows, spectral borders, glow, shadow and prism blur

    Requires:
      Hyprland 0.57+
      Hyprimate
      HyprWindowShade

    Load as a GZML Visual Tools Lua animation preset.
]]

local HOME = os.getenv("HOME")
local SHADER_DIR = HOME .. "/.config/hypr/shaders/chromatic-dreamstate"

hl.exec_cmd("mkdir -p '" .. SHADER_DIR .. "'")

local function write_shader(filename, source)
    local path = SHADER_DIR .. "/" .. filename
    hl.exec_cmd(
        "cat > '" .. path .. "' <<'DREAMSTATE_SHADER'\n" ..
        source ..
        "\nDREAMSTATE_SHADER"
    )
end


-- ============================================================
-- 1. WINDOW MOVEMENT: PRISMATIC, ORGANIC DISTORTION
-- ============================================================

write_shader("move.glsl", [=[
#version 320 es
precision highp float;

in vec2 v_texcoord;
out vec4 fragColor;

uniform sampler2D tex;

uniform float time;
uniform float settle;
uniform float is_moving;
uniform float is_dragging;

uniform vec2 surface_size;
uniform vec2 velocity;
uniform vec2 peak_velocity;

const float TAU = 6.28318530718;

void main() {
    vec2 uv = v_texcoord;
    vec2 size = max(surface_size, vec2(1.0));

    float current_speed = clamp(length(velocity) / 32000.0, 0.0, 1.0);
    float peak_speed = clamp(length(peak_velocity) / 32000.0, 0.0, 1.0);

    vec2 direction = normalize(
        length(velocity) > 0.001
        ? velocity
        : (length(peak_velocity) > 0.001
            ? peak_velocity
            : vec2(1.0, 0.0))
    );

    vec2 normal = vec2(-direction.y, direction.x);

    vec2 relative = uv - 0.5;
    float across = dot(relative, normal);

    float activity = max(
        current_speed * is_moving,
        peak_speed * exp(-settle * 5.0)
    );

    float wave1 = sin(across * TAU * 3.0 + time * 4.2);
    float wave2 = sin(across * TAU * 6.0 - time * 2.1);
    float wave3 = sin(across * TAU * 9.0 + time * 1.2);

    float amplitude = activity *
        (0.0018 + 0.0005 * is_dragging);

    vec2 displacement = normal *
        (wave1 * amplitude +
         wave2 * amplitude * 0.22 +
         wave3 * amplitude * 0.07);

    displacement /= size;

    vec4 base = texture(tex, uv + displacement);

    float split = activity * 0.0018;

    float red = texture(
        tex,
        uv + displacement + direction * split
    ).r;

    float blue = texture(
        tex,
        uv + displacement - direction * split
    ).b;

    vec3 rgb = vec3(red, base.g, blue);

    float interference = sin(wave1 * 4.0 + wave2 * 2.0);
    float caustic = pow(max(interference, 0.0), 7.0);

    vec3 spectral = 0.5 + 0.5 * cos(
        TAU * (
            vec3(0.0, 0.33, 0.67) +
            across * 0.8
        )
    );

    rgb += spectral * caustic * activity * 0.055 * base.a;

    fragColor = vec4(min(rgb, vec3(base.a)), base.a);
}
]=])


-- ============================================================
-- 2. RESIZE: CRYSTALLINE REFRACTION
-- ============================================================

write_shader("resize.glsl", [=[
#version 320 es
precision highp float;

in vec2 v_texcoord;
out vec4 fragColor;

uniform sampler2D tex;

uniform float time;
uniform float settle;
uniform float is_resizing;

uniform vec2 surface_size;
uniform vec2 size_velocity;
uniform vec2 peak_size_velocity;

const float TAU = 6.28318530718;

void main() {
    vec2 uv = v_texcoord;
    vec2 size = max(surface_size, vec2(1.0));

    float speed = clamp(length(size_velocity) / 1400.0, 0.0, 1.0);
    float peak = clamp(length(peak_size_velocity) / 1800.0, 0.0, 1.0);

    float activity = max(
        speed * is_resizing,
        peak * exp(-settle * 5.0)
    );

    float edge_x = min(uv.x, 1.0 - uv.x);
    float edge_y = min(uv.y, 1.0 - uv.y);

    float edge = 1.0 - smoothstep(
        0.0,
        0.24,
        min(edge_x, edge_y)
    );

    float diagonal = sin(
        (uv.x + uv.y) * TAU * 5.0 + time * 2.7
    );

    float crossing = sin(
        (uv.x - uv.y) * TAU * 3.0 - time * 1.4
    );

    float wave = diagonal * 0.0014 + crossing * 0.00055;

    vec2 displacement = vec2(wave, -wave) *
        activity * edge / size;

    vec4 base = texture(tex, uv + displacement);

    float chroma = activity * edge * 0.0018;

    vec3 rgb = vec3(
        texture(tex, uv + displacement + vec2(chroma, 0.0)).r,
        base.g,
        texture(tex, uv + displacement - vec2(chroma, 0.0)).b
    );

    float glint = pow(
        max(0.0, sin(diagonal * 2.0 + crossing)),
        9.0
    );

    rgb += vec3(0.22, 0.62, 1.0) *
        glint * edge * activity * 0.065 * base.a;

    fragColor = vec4(min(rgb, vec3(base.a)), base.a);
}
]=])


-- ============================================================
-- 3. WORKSPACE: COSMIC REFRACTION
-- ============================================================

write_shader("workspace.glsl", [=[
#version 320 es
precision highp float;

in vec2 v_texcoord;
out vec4 fragColor;

uniform sampler2D tex;

uniform float time;
uniform float settle;
uniform float is_moving;
uniform float anim_kind;

uniform vec2 surface_size;
uniform vec2 velocity;
uniform vec2 move_delta;

const float TAU = 6.28318530718;

float hash21(vec2 p) {
    return fract(
        sin(dot(p, vec2(127.1, 311.7))) * 43758.5453
    );
}

float noise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);

    return mix(
        mix(
            hash21(i),
            hash21(i + vec2(1.0, 0.0)),
            f.x
        ),
        mix(
            hash21(i + vec2(0.0, 1.0)),
            hash21(i + vec2(1.0, 1.0)),
            f.x
        ),
        f.y
    );
}

float fbm(vec2 p) {
    float value = 0.0;
    float amplitude = 0.5;

    for (int i = 0; i < 5; i++) {
        value += noise(p) * amplitude;
        p = p * 2.0 + 3.7;
        amplitude *= 0.5;
    }

    return value;
}

void main() {
    vec2 uv = v_texcoord;
    vec2 size = max(surface_size, vec2(1.0));

    vec2 p = (uv - 0.5) * size / max(size.x, size.y);

    float field1 = fbm(p * 6.0 + 2.0);
    float field2 = fbm(p * 12.0 + 5.0);
    float field3 = fbm(p * 19.0 + 8.0);

    float activity = is_moving * 0.55;

    vec2 direction = normalize(
        length(move_delta) > 0.001
        ? move_delta
        : vec2(1.0, 0.0)
    );

    vec2 normal = vec2(-direction.y, direction.x);

    float wave = sin(
        dot(p, normal) * TAU * 3.0 +
        field1 * 5.0 +
        time * 2.0
    );

    vec2 displacement = vec2(
        field1 - 0.5,
        field2 - 0.5
    ) * 0.002;

    displacement += normal * wave * 0.0015;

    displacement *= activity;

    vec4 base = texture(tex, uv + displacement);

    float split = activity * 0.0018;

    vec3 rgb = vec3(
        texture(tex, uv + displacement + vec2(split, 0.0)).r,
        base.g,
        texture(tex, uv + displacement - vec2(split, 0.0)).b
    );

    float caustic = pow(
        max(0.0, sin(field1 * 22.0 + field2 * 17.0 + field3 * 8.0)),
        10.0
    );

    vec3 spectrum = 0.5 + 0.5 * cos(
        TAU * (vec3(0.0, 0.33, 0.67) + field2 * 0.3)
    );

    rgb += spectrum * caustic * activity * 0.065 * base.a;

    fragColor = vec4(min(rgb, vec3(base.a)), base.a);
}
]=])


-- ============================================================
-- 4. FOCUS: SPECTRAL EDGE PULSE
-- ============================================================

write_shader("focus.glsl", [=[
#version 320 es
precision highp float;

// @duration 0.38

in vec2 v_texcoord;
out vec4 fragColor;

uniform sampler2D tex;
uniform float progress;
uniform float seed;

const float TAU = 6.28318530718;

void main() {
    vec2 uv = v_texcoord;
    vec4 base = texture(tex, uv);

    float edge = min(
        min(uv.x, 1.0 - uv.x),
        min(uv.y, 1.0 - uv.y)
    );

    float rim = 1.0 - smoothstep(0.0, 0.055, edge);
    float pulse = sin(progress * 3.14159265);

    vec3 spectral = 0.5 + 0.5 * cos(
        TAU * (
            vec3(0.0, 0.33, 0.67) +
            seed * 0.1
        )
    );

    vec3 rgb = base.rgb +
        spectral * rim * pulse * 0.12 * base.a;

    fragColor = vec4(min(rgb, vec3(base.a)), base.a);
}
]=])


-- ============================================================
-- 5. URGENCY: EXPANDING CHROMATIC RING
-- ============================================================

write_shader("urgent.glsl", [=[
#version 320 es
precision highp float;

// @duration 0.72

in vec2 v_texcoord;
out vec4 fragColor;

uniform sampler2D tex;
uniform float progress;
uniform float seed;

const float TAU = 6.28318530718;

void main() {
    vec2 uv = v_texcoord;
    vec4 base = texture(tex, uv);

    float distance_from_center = length(uv - 0.5) * 1.4142;
    float radius = progress * 1.2;

    float ring = 1.0 - smoothstep(
        0.012,
        0.065,
        abs(distance_from_center - radius)
    );

    float envelope = sin(progress * 3.14159265);

    vec3 spectrum = 0.5 + 0.5 * cos(
        TAU * (
            vec3(0.0, 0.33, 0.67) +
            distance_from_center * 0.65 +
            seed * 0.1
        )
    );

    vec3 rgb = base.rgb +
        spectrum * ring * envelope * 0.25 * base.a;

    fragColor = vec4(min(rgb, vec3(base.a)), base.a);
}
]=])


-- ============================================================
-- 6. FLOAT / TILE: GEOMETRY RIPPLE
-- ============================================================

write_shader("geometry.glsl", [=[
#version 320 es
precision highp float;

// @duration 0.36

in vec2 v_texcoord;
out vec4 fragColor;

uniform sampler2D tex;
uniform float progress;
uniform float seed;

const float TAU = 6.28318530718;

void main() {
    vec2 uv = v_texcoord;

    float envelope = sin(progress * 3.14159265);

    float wave1 = sin(
        (uv.x + uv.y) * TAU * 4.0 + seed
    );

    float wave2 = sin(
        (uv.x - uv.y) * TAU * 2.0 - seed
    );

    vec2 displacement = vec2(
        wave1,
        wave2
    ) * envelope * 0.006;

    vec4 base = texture(tex, uv + displacement);

    float edge = min(
        min(uv.x, 1.0 - uv.x),
        min(uv.y, 1.0 - uv.y)
    );

    float rim = 1.0 - smoothstep(0.0, 0.065, edge);

    vec3 rgb = base.rgb +
        vec3(0.20, 0.60, 1.0) *
        rim * envelope * 0.10 * base.a;

    fragColor = vec4(min(rgb, vec3(base.a)), base.a);
}
]=])


-- ============================================================
-- 7. FULLSCREEN: CHROMATIC LENS TRANSITION
-- ============================================================

write_shader("fullscreen.glsl", [=[
#version 320 es
precision highp float;

// @duration 0.42

in vec2 v_texcoord;
out vec4 fragColor;

uniform sampler2D tex;
uniform float progress;
uniform float seed;

const float TAU = 6.28318530718;

void main() {
    vec2 uv = v_texcoord;

    float envelope = sin(progress * 3.14159265);
    vec2 center = uv - 0.5;

    float radius = length(center);

    float wave = sin(
        radius * 42.0 -
        progress * TAU * 2.0 +
        seed
    );

    vec2 displacement = center *
        wave * envelope * 0.009;

    vec4 base = texture(tex, uv + displacement);

    float split = envelope * 0.002;

    vec3 rgb = vec3(
        texture(tex, uv + displacement + vec2(split, 0.0)).r,
        base.g,
        texture(tex, uv + displacement - vec2(split, 0.0)).b
    );

    rgb += vec3(0.12, 0.45, 1.0) *
        envelope * 0.045 * base.a;

    fragColor = vec4(min(rgb, vec3(base.a)), base.a);
}
]=])


-- ============================================================
-- 8. LAYER OPEN: AURORA REVEAL
-- ============================================================

write_shader("layer-open.glsl", [=[
#version 320 es
precision highp float;

// @duration 0.46

in vec2 v_texcoord;
out vec4 fragColor;

uniform sampler2D tex;
uniform float progress;
uniform float seed;

const float TAU = 6.28318530718;

void main() {
    vec2 uv = v_texcoord;

    float wave = sin(
        uv.x * TAU * 2.0 +
        uv.y * TAU +
        seed
    );

    float front = progress * 1.25 - 0.12;

    float edge_position = uv.y + wave * 0.045;

    float reveal = smoothstep(
        edge_position - 0.045,
        edge_position + 0.045,
        front
    );

    vec2 warped = uv + vec2(
        wave * (1.0 - progress) * 0.008,
        0.0
    );

    vec4 base = texture(tex, warped);

    float rim = exp(-abs(edge_position - front) * 34.0);
    float envelope = sin(progress * 3.14159265);

    vec3 aurora = 0.5 + 0.5 * cos(
        TAU * (
            vec3(0.0, 0.33, 0.67) +
            uv.x * 0.16
        )
    );

    vec3 rgb = base.rgb * reveal;
    rgb += aurora * rim * envelope * 0.20 * base.a;

    fragColor = vec4(rgb, base.a * reveal);
}
]=])


-- ============================================================
-- 9. LAYER CLOSE: FOLDING AURORA
-- ============================================================

write_shader("layer-close.glsl", [=[
#version 320 es
precision highp float;

// @duration 0.40

in vec2 v_texcoord;
out vec4 fragColor;

uniform sampler2D tex;
uniform float progress;
uniform float seed;

const float TAU = 6.28318530718;

void main() {
    vec2 uv = v_texcoord;

    float wave = sin(
        uv.x * TAU * 2.0 +
        uv.y * TAU +
        seed
    );

    float front = (1.0 - progress) * 1.25;

    float edge_position = uv.y + wave * 0.045;

    float keep = 1.0 - smoothstep(
        front - 0.045,
        front + 0.045,
        edge_position
    );

    vec2 warped = uv + vec2(
        wave * progress * 0.008,
        0.0
    );

    vec4 base = texture(tex, warped);

    float rim = exp(-abs(edge_position - front) * 34.0);

    vec3 rgb = base.rgb * keep;
    rgb += vec3(0.20, 0.56, 1.0) *
        rim * (1.0 - progress) * 0.20 * base.a;

    fragColor = vec4(rgb, base.a * keep);
}
]=])


-- ============================================================
-- 10. CURVES
-- ============================================================

hl.curve("dreamstate_smooth", {
    type = "bezier",
    points = {
        {0.25, 0.10},
        {0.25, 1.00},
    },
})

hl.curve("dreamstate_decelerate", {
    type = "bezier",
    points = {
        {0.16, 1.00},
        {0.30, 1.00},
    },
})

hl.curve("dreamstate_cosmic", {
    type = "bezier",
    points = {
        {0.35, 0.00},
        {0.20, 1.00},
    },
})

hl.curve("dreamstate_precision", {
    type = "bezier",
    points = {
        {0.40, 0.00},
        {0.15, 1.00},
    },
})


-- ============================================================
-- 11. HYPRIMATE: SMOKE WINDOWS
-- ============================================================

hl.config({
    decoration = {
        wobble = {
            enabled = false,
        },
    },

    plugin = {
        ["hyprimate"] = {

            window = {
                enabled = true,
                style = "smoke",
                during_workspace_switch = false,

                options = {
                    smoke = {
                        strength = 1.05,
                        turbulence = 0.82,
                        trail = 0.78,

                        color = 0x00000000,
                        density = 1.18,
                        variation = 0.72,
                    },
                },

                open = {
                    enabled = true,

                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 1650,

                    options = {
                        smoke = {
                            duration = 1650,
                            direction = "inside",
                            turbulence = 0.86,
                            trail = 0.68,
                        },
                    },
                },

                close = {
                    enabled = true,

                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 1850,

                    options = {
                        smoke = {
                            duration = 1850,
                            direction = "inside",
                            turbulence = 0.92,
                            trail = 0.82,
                        },
                    },
                },

                movement = {
                    enabled = true,
                    workspace_movement = false,

                    options = {
                        smoke = {
                            drag_follow = 0.22,
                            trail_length = 950,
                            trail_lifetime = 1350,
                            trail_thickness = 0.92,

                            reform = 0.62,
                            settle_speed = 0.82,

                            mass = 0.48,
                            roundness = 0.94,
                        },
                    },
                },
            },


            -- =================================================
            -- 12. HYPRIMATE: PLANET HOP WORKSPACES
            -- =================================================

            workspace = {
                enabled = true,
                style = "planet_hop",

                effect = "",
                effect_parameters = "{}",
                effect_duration = 1050,

                options = {
                    planet_hop = {
                        window_mode = "surface",
                        overlay_mode = "hud",
                        planet_layout = "solar_system",

                        duration = 1050,
                        curve = "dreamstate_cosmic",

                        live_boundary = 0.22,
                        sampling_quality = 2,

                        planet_size = 1.0,
                        planet_separation = 4.2,
                        solar_vertical_spread = 0.82,
                        solar_background_scale = 0.72,
                        planet_coverage = 0.78,

                        indirect_brightness = 0.25,
                        elevation = 0.20,
                        fade = 0.14,

                        rotation_enabled = true,
                        rotation_limit = 0.62,

                        stars_enabled = true,
                        star_density = 0.72,
                        star_parallax = 1.2,

                        atmosphere_enabled = true,
                        atmosphere_intensity = 0.48,
                        atmosphere_thickness = 0.045,

                        lighting_enabled = true,
                        light_direction_x = -0.6,
                        light_direction_y = -0.3,
                        light_direction_z = 1.0,

                        night_brightness = 0.38,

                        clouds_enabled = true,
                        cloud_coverage = 0.52,
                        cloud_opacity = 0.25,
                        cloud_speed = 0.035,

                        depth_enabled = true,
                        depth_strength = 0.025,
                        depth_source = "",
                    },
                },
            },
        },
    },
})


-- ============================================================
-- 13. HYPRWINDOWSHADE WINDOW RULES
-- ============================================================

local function add_shader_rule(name, tag)
    hl.window_rule({
        name = name,
        match = {
            class = ".*",
        },
        tag = tag,
    })
end

-- Smoke owns opening and closing.
-- These rules intentionally do not add shader_open or shader_close.

-- Live movement deformation.
add_shader_rule(
    "dreamstate-movement",
    "+shader_move:" .. SHADER_DIR .. "/move.glsl@0.62"
)

-- Live resize deformation.
add_shader_rule(
    "dreamstate-resize",
    "+shader_resize:" .. SHADER_DIR .. "/resize.glsl@0.42"
)

-- Workspace transition deformation.
add_shader_rule(
    "dreamstate-workspace",
    "+shader_workspace:" .. SHADER_DIR .. "/workspace.glsl@0.28"
)

-- Focus and urgency.
add_shader_rule(
    "dreamstate-focus",
    "+shader_focus:" .. SHADER_DIR .. "/focus.glsl"
)

add_shader_rule(
    "dreamstate-unfocus",
    "+shader_unfocus:" .. SHADER_DIR .. "/focus.glsl"
)

add_shader_rule(
    "dreamstate-urgent",
    "+shader_urgent:" .. SHADER_DIR .. "/urgent.glsl"
)

-- Float / tile geometry transitions.
add_shader_rule(
    "dreamstate-floating",
    "+shader_floating:" .. SHADER_DIR .. "/geometry.glsl"
)

add_shader_rule(
    "dreamstate-tiled",
    "+shader_tiled:" .. SHADER_DIR .. "/geometry.glsl"
)

add_shader_rule(
    "dreamstate-float-transition",
    "+shader_float:" .. SHADER_DIR .. "/geometry.glsl"
)

add_shader_rule(
    "dreamstate-tile-transition",
    "+shader_tile:" .. SHADER_DIR .. "/geometry.glsl"
)

-- Fullscreen transitions.
add_shader_rule(
    "dreamstate-fullscreen-enter",
    "+shader_fullscreen_enter:" .. SHADER_DIR .. "/fullscreen.glsl"
)

add_shader_rule(
    "dreamstate-fullscreen-exit",
    "+shader_fullscreen_exit:" .. SHADER_DIR .. "/fullscreen.glsl"
)


-- ============================================================
-- 14. HYPRWINDOWSHADE LAYER ANIMATIONS
-- ============================================================

-- The wildcard gives every layer a consistent entrance and exit.
-- It also includes the wallpaper layer. If you do not want the
-- wallpaper animated, replace "*" with your actual layer names.

hl.on("hyprland.start", function()
    local shade = hl.plugin.HyprWindowShade

    if not shade then
        return
    end

    shade.layeropenanim(
        "*",
        SHADER_DIR .. "/layer-open.glsl"
    )

    shade.layercloseanim(
        "*",
        SHADER_DIR .. "/layer-close.glsl"
    )
end)


-- ============================================================
-- 15. HYPRLAND WINDOW ANIMATIONS
-- ============================================================

hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 8,
    bezier = "dreamstate_smooth",
    style = "popin",
})

hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 8,
    bezier = "dreamstate_decelerate",
    style = "popin 92%",
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 8,
    bezier = "dreamstate_smooth",
    style = "popin 90%",
})

hl.animation({
    leaf = "windowsMove",
    enabled = true,
    speed = 7,
    bezier = "dreamstate_precision",
    style = "slide",
})


-- ============================================================
-- 16. LAYERS / PANELS / POPUPS
-- ============================================================

hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 8,
    bezier = "dreamstate_smooth",
    style = "fade",
})

hl.animation({
    leaf = "layersIn",
    enabled = true,
    speed = 8,
    bezier = "dreamstate_decelerate",
    style = "fade",
})

hl.animation({
    leaf = "layersOut",
    enabled = true,
    speed = 7,
    bezier = "dreamstate_smooth",
    style = "fade",
})


-- ============================================================
-- 17. FADE ANIMATION TREE
-- ============================================================

local fade_leaves = {
    "fade",
    "fadeIn",
    "fadeOut",
    "fadeSwitch",
    "fadeShadow",
    "fadeGlow",
    "fadeDim",

    "fadeLayers",
    "fadeLayersIn",
    "fadeLayersOut",

    "fadePopups",
    "fadePopupsIn",
    "fadePopupsOut",

    "fadeDpms",
}

for _, leaf in ipairs(fade_leaves) do
    hl.animation({
        leaf = leaf,
        enabled = true,
        speed = 7,
        bezier = "dreamstate_smooth",
    })
end


-- ============================================================
-- 18. WORKSPACE FALLBACK ANIMATIONS
-- ============================================================

-- Hyprimate Planet Hop supplies the actual workspace effect.
-- Native fade prevents a slide transition from competing with it.

hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 10,
    bezier = "dreamstate_cosmic",
    style = "fade",
})

hl.animation({
    leaf = "workspacesIn",
    enabled = true,
    speed = 10,
    bezier = "dreamstate_cosmic",
    style = "fade",
})

hl.animation({
    leaf = "workspacesOut",
    enabled = true,
    speed = 10,
    bezier = "dreamstate_cosmic",
    style = "fade",
})

hl.animation({
    leaf = "specialWorkspace",
    enabled = true,
    speed = 8,
    bezier = "dreamstate_smooth",
    style = "slidefade",
})

hl.animation({
    leaf = "specialWorkspaceIn",
    enabled = true,
    speed = 8,
    bezier = "dreamstate_decelerate",
    style = "slidefade",
})

hl.animation({
    leaf = "specialWorkspaceOut",
    enabled = true,
    speed = 8,
    bezier = "dreamstate_smooth",
    style = "slidefade",
})


-- ============================================================
-- 19. BORDER / SHADOW / GLOW / ZOOM
-- ============================================================

hl.animation({
    leaf = "border",
    enabled = true,
    speed = 8,
    bezier = "dreamstate_smooth",
})

hl.animation({
    leaf = "borderangle",
    enabled = true,
    speed = 18,
    bezier = "dreamstate_smooth",
    style = "once",
})

hl.animation({
    leaf = "shadowangle",
    enabled = true,
    speed = 16,
    bezier = "dreamstate_smooth",
    style = "once",
})

hl.animation({
    leaf = "glowangle",
    enabled = true,
    speed = 16,
    bezier = "dreamstate_smooth",
    style = "once",
})

hl.animation({
    leaf = "zoomFactor",
    enabled = true,
    speed = 8,
    bezier = "dreamstate_smooth",
})


-- ============================================================
-- 20. DESKTOP DECORATIONS
-- ============================================================

hl.config({

    general = {
        border_size = 2,

        col = {
            active_border = {
                colors = {
                    "rgba(50DDEBFF)",
                    "rgba(7765F5FF)",
                    "rgba(D46CEFFF)",
                    "rgba(50DDEBFF)",
                },
                angle = 35,
            },

            inactive_border = {
                colors = {
                    "rgba(48435FFF)",
                    "rgba(29263AFF)",
                },
                angle = 35,
            },
        },
    },

    decoration = {
        rounding = 16,
        rounding_power = 3.5,

        active_opacity = 1.0,
        inactive_opacity = 0.96,

        shadow = {
            enabled = true,
            range = 26,
            render_power = 2,
            sharp = false,
            scale = 1.0,
            offset = {0, 5},

            color = 0x66533BC0,
            color_inactive = 0x331A173A,
        },

        glow = {
            enabled = true,
            color = 0x554C9FFF,
            color_inactive = 0x221D285A,
            range = 18,
            render_power = 2,
        },

        motion_blur = {
            enabled = true,
            samples = 6,
        },

        blur = {
            enabled = true,

            size = 8,
            passes = 2,

            brightness = 0.96,
            contrast = 1.07,
            noise = 0.012,

            vibrancy = 0.42,
            vibrancy_darkness = 0.15,

            ignore_opacity = true,
            new_optimizations = true,

            popups = true,
            popups_ignorealpha = 0.2,

            special = false,
            xray = false,

            variant = "prism",

            glass = {
                refraction = 7.5,
                roughness = 0.34,
                size = 190,
            },
        },
    },
})
