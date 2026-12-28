
--[[
  CHROMATIC GENESIS
  GZML Visual Tools / Hyprland Lua
  Hyprimate + HyprWindowShade

  Window effects: Hyprimate CLOTH
  Workspace effects: Hyprimate LAVA / CRUST PLATES
  Per-event effects: HyprWindowShade GLSL
  Desktop effects: native Hyprland decorations and animations

  Requires:
    Hyprland 0.57+
    Hyprimate
    HyprWindowShade

  The GLSL files are generated automatically in:
    ~/.config/hypr/shaders/chromatic-genesis/
]]

local HOME = os.getenv("HOME")
local DIR = HOME .. "/.config/hypr/shaders/chromatic-genesis"

local function shell_quote(s)
    return "'" .. s:gsub("'", "'\\''") .. "'"
end

hl.exec_cmd("mkdir -p " .. shell_quote(DIR))

local function shader(name, source)
    local command =
        "cat > " .. shell_quote(DIR .. "/" .. name) ..
        " <<'CHROMATIC_GLSL'\n" ..
        source ..
        "\nCHROMATIC_GLSL"
    hl.exec_cmd(command)
end

-- ============================================================
-- 1. WINDOW OPEN: FRACTAL REVEAL
-- ============================================================

shader("window-open.glsl", [=[
#version 320 es
precision highp float;

// @duration 0.72

in vec2 v_texcoord;
out vec4 fragColor;

uniform sampler2D tex;
uniform float progress;
uniform float seed;

float hash(vec2 p) {
    return fract(sin(dot(p, vec2(127.1, 311.7)) + seed) * 43758.5453);
}

float noise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);

    return mix(
        mix(hash(i), hash(i + vec2(1.0, 0.0)), f.x),
        mix(hash(i + vec2(0.0, 1.0)), hash(i + vec2(1.0, 1.0)), f.x),
        f.y
    );
}

float fbm(vec2 p) {
    float v = 0.0;
    float a = 0.5;

    for (int i = 0; i < 4; i++) {
        v += noise(p) * a;
        p = p * 2.03 + 7.1;
        a *= 0.5;
    }

    return v;
}

void main() {
    vec2 uv = v_texcoord;
    vec2 p = uv * 5.0;

    float field = fbm(p + seed);
    float radial = length(uv - 0.5);

    float threshold = progress * 1.55 - 0.25;
    float pattern = field * 0.40 + radial * 0.30;

    float reveal = smoothstep(
        pattern - 0.045,
        pattern + 0.045,
        threshold
    );

    vec2 distortion = (uv - 0.5) *
        (1.0 - progress) * 0.025;

    vec4 base = texture(tex, uv + distortion);

    float rim = exp(-abs(pattern - threshold) * 35.0);
    float envelope = sin(progress * 3.14159265);

    vec3 spectral = 0.5 + 0.5 * cos(
        6.28318 * (vec3(0.0, 0.33, 0.67) + field * 0.35)
    );

    vec3 rgb = base.rgb * reveal;
    rgb += spectral * rim * envelope * 0.20 * base.a;

    fragColor = vec4(rgb, base.a * reveal);
}
]=])

-- ============================================================
-- 2. WINDOW CLOSE: FOLDED FRACTAL COLLAPSE
-- ============================================================

shader("window-close.glsl", [=[
#version 320 es
precision highp float;

// @duration 0.62

in vec2 v_texcoord;
out vec4 fragColor;

uniform sampler2D tex;
uniform float progress;
uniform float seed;

float hash(vec2 p) {
    return fract(sin(dot(p, vec2(127.1, 311.7)) + seed) * 43758.5453);
}

float noise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);

    return mix(
        mix(hash(i), hash(i + vec2(1.0, 0.0)), f.x),
        mix(hash(i + vec2(0.0, 1.0)), hash(i + vec2(1.0, 1.0)), f.x),
        f.y
    );
}

void main() {
    vec2 uv = v_texcoord;
    vec2 p = uv * 8.0;

    float field = noise(p) * 0.65 + noise(p * 2.0) * 0.35;
    float radial = length(uv - 0.5);

    float threshold = (1.0 - progress) * 1.2;
    float pattern = field * 0.55 + radial * 0.45;

    float keep = 1.0 - smoothstep(
        threshold - 0.035,
        threshold + 0.035,
        pattern
    );

    float fold = sin((uv.x + uv.y) * 35.0 + field * 8.0);
    float edge = exp(-abs(pattern - threshold) * 32.0);

    vec2 warped = uv + vec2(
        fold * 0.008,
        -fold * 0.006
    ) * progress;

    vec4 base = texture(tex, warped);

    vec3 ember = vec3(0.20, 0.65, 1.0);
    vec3 spectral = 0.5 + 0.5 * cos(
        6.28318 * (vec3(0.0, 0.33, 0.67) + field * 0.3)
    );

    vec3 rgb = base.rgb * keep;
    rgb += mix(ember, spectral, 0.65) *
        edge * (1.0 - progress) * 0.28 * base.a;

    fragColor = vec4(rgb, base.a * keep);
}
]=])

-- ============================================================
-- 3. WINDOW MOVEMENT: PRISMATIC FLOW
-- ============================================================

shader("window-move.glsl", [=[
#version 320 es
precision highp float;

// @settle 0.38

in vec2 v_texcoord;
out vec4 fragColor;

uniform sampler2D tex;
uniform float time;
uniform float progress;
uniform float settle;
uniform float is_dragging;
uniform float is_moving;

uniform vec2 surface_size;
uniform vec2 velocity;
uniform vec2 peak_velocity;
uniform vec2 release_velocity;

const float TAU = 6.28318530718;

void main() {
    vec2 uv = v_texcoord;
    vec2 size = max(surface_size, vec2(1.0));

    float peak = clamp(length(peak_velocity) / 32000.0, 0.0, 1.0);
    float current = clamp(length(velocity) / 32000.0, 0.0, 1.0);

    vec2 dir = normalize(
        length(release_velocity) > 0.01
        ? release_velocity
        : (length(velocity) > 0.01 ? velocity : vec2(1.0, 0.0))
    );

    vec2 perpendicular = vec2(-dir.y, dir.x);
    vec2 rel = uv - 0.5;

    float across = dot(rel, perpendicular);

    float wave = sin(across * TAU * 3.0 + time * TAU * 1.4);
    float secondary = sin(across * TAU * 6.0 - time * TAU * 0.55);

    float tail = exp(-settle * 5.0);
    float activity = max(is_moving * current, peak * tail);

    float amplitude = activity * (0.0018 + 0.0008 * is_dragging);

    vec2 displacement = perpendicular *
        (wave * amplitude + secondary * amplitude * 0.18);

    displacement /= size;

    vec4 base = texture(tex, uv + displacement);

    float split = activity * 0.0018;

    float red = texture(
        tex,
        uv + displacement + dir * split
    ).r;

    float blue = texture(
        tex,
        uv + displacement - dir * split
    ).b;

    vec3 rgb = vec3(red, base.g, blue);

    float caustic = pow(
        max(0.0, sin(wave * 3.0 + secondary)),
        8.0
    );

    rgb += vec3(0.12, 0.55, 1.0) *
        caustic * activity * 0.045 * base.a;

    fragColor = vec4(min(rgb, vec3(base.a)), base.a);
}
]=])

-- ============================================================
-- 4. WINDOW RESIZE: CRYSTALLINE EDGE REFRACTION
-- ============================================================

shader("window-resize.glsl", [=[
#version 320 es
precision highp float;

// @settle 0.32

in vec2 v_texcoord;
out vec4 fragColor;

uniform sampler2D tex;
uniform float time;
uniform float progress;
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

    float activity = max(speed * is_resizing, peak * exp(-settle * 5.0));

    float edge_x = min(uv.x, 1.0 - uv.x);
    float edge_y = min(uv.y, 1.0 - uv.y);

    float edge = 1.0 - smoothstep(
        0.0,
        0.22,
        min(edge_x, edge_y)
    );

    float diagonal = sin((uv.x + uv.y) * TAU * 7.0 + time * 3.0);
    float crosswave = sin((uv.x - uv.y) * TAU * 4.0 - time * 1.5);

    float amount = activity * edge *
        (diagonal * 0.0012 + crosswave * 0.0005);

    vec2 displacement = vec2(amount, -amount) / size;

    vec4 base = texture(tex, uv + displacement);

    float split = activity * edge * 0.0016;

    vec3 rgb = vec3(
        texture(tex, uv + displacement + vec2(split, 0.0)).r,
        base.g,
        texture(tex, uv + displacement - vec2(split, 0.0)).b
    );

    float glint = pow(
        max(0.0, sin(diagonal * 2.0)),
        12.0
    );

    rgb += vec3(0.22, 0.65, 1.0) *
        glint * edge * activity * 0.055 * base.a;

    fragColor = vec4(min(rgb, vec3(base.a)), base.a);
}
]=])

-- ============================================================
-- 5. WORKSPACE: FRACTAL SPACE DISTORTION
-- ============================================================

shader("workspace.glsl", [=[
#version 320 es
precision highp float;

// @settle 0.18

in vec2 v_texcoord;
out vec4 fragColor;

uniform sampler2D tex;

uniform float time;
uniform float progress;
uniform float settle;
uniform float is_moving;
uniform float anim_kind;

uniform vec2 surface_size;
uniform vec2 velocity;
uniform vec2 move_delta;

float hash(vec2 p) {
    return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
}

float noise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);

    return mix(
        mix(hash(i), hash(i + vec2(1.0, 0.0)), f.x),
        mix(hash(i + vec2(0.0, 1.0)), hash(i + vec2(1.0, 1.0)), f.x),
        f.y
    );
}

float fbm(vec2 p) {
    float v = 0.0;
    float a = 0.5;

    for (int i = 0; i < 4; i++) {
        v += noise(p) * a;
        p = p * 2.0 + 4.1;
        a *= 0.5;
    }

    return v;
}

void main() {
    vec2 uv = v_texcoord;
    vec2 size = max(surface_size, vec2(1.0));

    vec2 p = (uv - 0.5) * size / max(size.x, size.y);

    float field = fbm(p * 8.0 + 2.0);
    float detail = fbm(p * 15.0 + 7.0);

    float activity = max(is_moving, 1.0 - settle);

    vec2 direction = normalize(
        length(move_delta) > 0.001
        ? move_delta
        : vec2(1.0, 0.0)
    );

    vec2 perpendicular = vec2(-direction.y, direction.x);

    float ripple = sin(
        dot(p, perpendicular) * 18.0 +
        field * 5.0 +
        time * 2.0
    );

    vec2 displacement = vec2(
        field - 0.5,
        detail - 0.5
    ) * 0.0015;

    displacement += perpendicular *
        ripple * 0.0014 * activity;

    displacement *= activity;

    vec4 base = texture(tex, uv + displacement);

    float split = activity * 0.0015;

    vec3 rgb = vec3(
        texture(tex, uv + displacement + vec2(split, 0.0)).r,
        base.g,
        texture(tex, uv + displacement - vec2(split, 0.0)).b
    );

    float caustic = pow(
        max(0.0, sin(field * 24.0 + detail * 17.0)),
        10.0
    );

    rgb += vec3(0.15, 0.48, 1.0) *
        caustic * activity * 0.055 * base.a;

    fragColor = vec4(min(rgb, vec3(base.a)), base.a);
}
]=])

-- ============================================================
-- 6. FOCUS / UNFOCUS: SPECTRAL PULSE
-- ============================================================

shader("focus.glsl", [=[
#version 320 es
precision highp float;

// @duration 0.34
// @overlay

in vec2 v_texcoord;
out vec4 fragColor;

uniform sampler2D tex;
uniform float progress;
uniform float seed;

void main() {
    vec2 uv = v_texcoord;
    vec4 base = texture(tex, uv);

    float edge = min(
        min(uv.x, 1.0 - uv.x),
        min(uv.y, 1.0 - uv.y)
    );

    float rim = 1.0 - smoothstep(0.0, 0.045, edge);
    float pulse = sin(progress * 3.14159265);

    vec3 spectrum = 0.5 + 0.5 * cos(
        6.28318 * (
            vec3(0.0, 0.33, 0.67) + seed * 0.1
        )
    );

    vec3 rgb = base.rgb +
        spectrum * rim * pulse * 0.12 * base.a;

    fragColor = vec4(min(rgb, vec3(base.a)), base.a);
}
]=])

-- ============================================================
-- 7. URGENT: EXPANDING SPECTRAL RING
-- ============================================================

shader("urgent.glsl", [=[
#version 320 es
precision highp float;

// @duration 0.62
// @overlay

in vec2 v_texcoord;
out vec4 fragColor;

uniform sampler2D tex;
uniform float progress;
uniform float seed;

void main() {
    vec2 uv = v_texcoord;
    vec4 base = texture(tex, uv);

    float distance_from_center = length(uv - 0.5) * 1.4142;
    float radius = progress * 1.18;

    float ring = 1.0 - smoothstep(
        0.015,
        0.07,
        abs(distance_from_center - radius)
    );

    float envelope = sin(progress * 3.14159265);

    vec3 spectral = 0.5 + 0.5 * cos(
        6.28318 * (
            vec3(0.0, 0.33, 0.67) +
            distance_from_center * 0.7 + seed * 0.1
        )
    );

    vec3 rgb = base.rgb +
        spectral * ring * envelope * 0.24 * base.a;

    fragColor = vec4(min(rgb, vec3(base.a)), base.a);
}
]=])

-- ============================================================
-- 8. FLOAT / TILE: GEOMETRY TRANSFORMATION
-- ============================================================

shader("geometry.glsl", [=[
#version 320 es
precision highp float;

// @duration 0.34
// @overlay

in vec2 v_texcoord;
out vec4 fragColor;

uniform sampler2D tex;
uniform float progress;
uniform float seed;

void main() {
    vec2 uv = v_texcoord;

    float envelope = sin(progress * 3.14159265);
    float wave = sin((uv.x + uv.y) * 18.0 + seed);

    vec2 displacement = vec2(
        wave,
        -wave
    ) * envelope * 0.006;

    vec4 base = texture(tex, uv + displacement);

    float edge = min(
        min(uv.x, 1.0 - uv.x),
        min(uv.y, 1.0 - uv.y)
    );

    float rim = 1.0 - smoothstep(0.0, 0.06, edge);

    vec3 spectral = vec3(0.20, 0.65, 1.0);

    vec3 rgb = base.rgb +
        spectral * rim * envelope * 0.10 * base.a;

    fragColor = vec4(min(rgb, vec3(base.a)), base.a);
}
]=])

-- ============================================================
-- 9. FULLSCREEN: IMMERSIVE CHROMATIC TRANSITION
-- ============================================================

shader("fullscreen.glsl", [=[
#version 320 es
precision highp float;

// @duration 0.48
// @overlay

in vec2 v_texcoord;
out vec4 fragColor;

uniform sampler2D tex;
uniform float progress;
uniform float seed;

void main() {
    vec2 uv = v_texcoord;

    float envelope = sin(progress * 3.14159265);
    float radial = length(uv - 0.5);

    float wave = sin(radial * 42.0 - progress * 12.0 + seed);

    vec2 displacement = (uv - 0.5) *
        wave * envelope * 0.006;

    vec4 base = texture(tex, uv + displacement);

    float split = envelope * 0.0018;

    vec3 rgb = vec3(
        texture(tex, uv + displacement + vec2(split, 0.0)).r,
        base.g,
        texture(tex, uv + displacement - vec2(split, 0.0)).b
    );

    rgb += vec3(0.12, 0.48, 1.0) *
        envelope * 0.035 * base.a;

    fragColor = vec4(min(rgb, vec3(base.a)), base.a);
}
]=])

-- ============================================================
-- 10. LAYER OPEN: AURORA BLOOM
-- ============================================================

shader("layer-open.glsl", [=[
#version 320 es
precision highp float;

// @duration 0.48

in vec2 v_texcoord;
out vec4 fragColor;

uniform sampler2D tex;
uniform float progress;
uniform float seed;

void main() {
    vec2 uv = v_texcoord;

    float wave = sin(uv.x * 16.0 + uv.y * 8.0 + seed);
    float threshold = progress * 1.35 - 0.15;

    float reveal = smoothstep(
        uv.y + wave * 0.045 - 0.045,
        uv.y + wave * 0.045 + 0.045,
        threshold
    );

    vec2 warped = uv + vec2(
        wave * (1.0 - progress) * 0.006,
        0.0
    );

    vec4 base = texture(tex, warped);

    float rim = exp(-abs(uv.y - threshold) * 38.0);
    float envelope = sin(progress * 3.14159265);

    vec3 color = vec3(0.18, 0.58, 1.0);

    vec3 rgb = base.rgb * reveal;
    rgb += color * rim * envelope * 0.22 * base.a;

    fragColor = vec4(rgb, base.a * reveal);
}
]=])

-- ============================================================
-- 11. LAYER CLOSE: CHROMATIC FOLD
-- ============================================================

shader("layer-close.glsl", [=[
#version 320 es
precision highp float;

// @duration 0.40

in vec2 v_texcoord;
out vec4 fragColor;

uniform sampler2D tex;
uniform float progress;
uniform float seed;

void main() {
    vec2 uv = v_texcoord;

    float wave = sin(uv.x * 18.0 + uv.y * 7.0 + seed);
    float threshold = (1.0 - progress) * 1.3;

    float keep = 1.0 - smoothstep(
        threshold - 0.04,
        threshold + 0.04,
        uv.y + wave * 0.04
    );

    vec2 warped = uv + vec2(
        wave * progress * 0.008,
        0.0
    );

    vec4 base = texture(tex, warped);

    float rim = exp(
        -abs(uv.y + wave * 0.04 - threshold) * 34.0
    );

    vec3 rgb = base.rgb * keep;
    rgb += vec3(0.20, 0.58, 1.0) *
        rim * (1.0 - progress) * 0.20 * base.a;

    fragColor = vec4(rgb, base.a * keep);
}
]=])

-- ============================================================
-- 12. CUSTOM CURVES
-- ============================================================

hl.curve("genesis_smooth", {
    type = "bezier",
    points = {
        {0.25, 0.10},
        {0.25, 1.00},
    },
})

hl.curve("genesis_decelerate", {
    type = "bezier",
    points = {
        {0.16, 1.00},
        {0.30, 1.00},
    },
})

hl.curve("genesis_workspace", {
    type = "bezier",
    points = {
        {0.35, 0.00},
        {0.20, 1.00},
    },
})

hl.curve("genesis_precision", {
    type = "bezier",
    points = {
        {0.40, 0.00},
        {0.15, 1.00},
    },
})


-- ============================================================
-- 13. HYPRIMATE: CLOTH WINDOWS + LAVA WORKSPACES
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

                style = "cloth",
                during_workspace_switch = false,

                options = {
                    cloth = {
                        strength = 0.62,
                        springiness = 0.38,
                        gravity = 0.8,
                        flutter = 0.42,
                        shading = 0.75,
                        shine = 0.35,
                        variation = 0.48,
                        default_animation_edge = "bottom",
                        edge_bounds = "screen",
                        side = "auto",
                    },
                },

                open = {
                    enabled = true,
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 720,
                },

                close = {
                    enabled = true,
                    effect = "",
                    effect_parameters = "{}",
                    effect_duration = 620,
                },

                movement = {
                    enabled = true,
                    workspace_movement = false,
                },
            },

            workspace = {
                enabled = true,
                style = "lava",

                effect = "",
                effect_parameters = "{}",
                effect_duration = 820,

                options = {
                    lava = {
                        variant = "crust_plates",
                        window_behavior = "melt_with_workspace",

                        viscosity = 0.72,
                        cooling_rate = 0.8,
                        crust_amount = 0.68,
                        glow_intensity = 0.55,
                        detail_preservation = 0.75,
                        trail_smear = 0.35,
                        edge_drip = 0.15,
                        ash_amount = 0.08,

                        crust_plates = {
                            plate_size = 0.55,
                            plate_rigidity = 0.7,
                            seam_glow = 0.6,
                            plate_drift = 0.35,
                            plate_compression = 0.25,
                            submelt_visibility = 0.45,
                        },
                    },
                },
            },
        },
    },
})


-- ============================================================
-- 14. HYPRWINDOWSHADE: WINDOW EVENT RULES
-- ============================================================

local function rule(name, tag)
    hl.window_rule({
        name = name,
        match = {
            class = ".*",
        },
        tag = tag,
    })
end

-- Open / close have dedicated one-shot shader animations.
rule(
    "genesis-window-open",
    "+shader_open:" .. DIR .. "/window-open.glsl"
)

rule(
    "genesis-window-close",
    "+shader_close:" .. DIR .. "/window-close.glsl"
)

-- Move and resize are live transformations.
rule(
    "genesis-window-move",
    "+shader_move:" .. DIR .. "/window-move.glsl@0.38"
)

rule(
    "genesis-window-resize",
    "+shader_resize:" .. DIR .. "/window-resize.glsl@0.32"
)

-- Workspace shader is distinct from ordinary movement.
rule(
    "genesis-workspace",
    "+shader_workspace:" .. DIR .. "/workspace.glsl@0.18"
)

-- Focus and urgency are one-shot visual cues.
rule(
    "genesis-focus",
    "+shader_focus:" .. DIR .. "/focus.glsl"
)

rule(
    "genesis-unfocus",
    "+shader_unfocus:" .. DIR .. "/focus.glsl"
)

rule(
    "genesis-urgent",
    "+shader_urgent:" .. DIR .. "/urgent.glsl"
)

-- Float / tile and fullscreen have their own transition shaders.
rule(
    "genesis-float",
    "+shader_float:" .. DIR .. "/geometry.glsl"
)

rule(
    "genesis-tile",
    "+shader_tile:" .. DIR .. "/geometry.glsl"
)

rule(
    "genesis-fullscreen-enter",
    "+shader_fullscreen_enter:" .. DIR .. "/fullscreen.glsl"
)

rule(
    "genesis-fullscreen-exit",
    "+shader_fullscreen_exit:" .. DIR .. "/fullscreen.glsl"
)


-- ============================================================
-- 15. HYPRWINDOWSHADE: LAYER ANIMATIONS
-- ============================================================

hl.on("hyprland.start", function()
    local shade = hl.plugin.HyprWindowShade

    if not shade then
        return
    end

    -- Catch-all for layer surfaces.
    shade.layeropenanim(
        "*",
        DIR .. "/layer-open.glsl"
    )

    shade.layercloseanim(
        "*",
        DIR .. "/layer-close.glsl"
    )

    -- Explicit common namespaces. These override the
    -- catch-all with the same animation family.
    local namespaces = {
        "waybar",
        "rofi",
        "wofi",
        "notifications",
        "swaync",
        "mako",
        "hyprlock",
    }

    for _, namespace in ipairs(namespaces) do
        shade.layeropenanim(
            namespace,
            DIR .. "/layer-open.glsl"
        )

        shade.layercloseanim(
            namespace,
            DIR .. "/layer-close.glsl"
        )
    end
end)


-- ============================================================
-- 16. HYPRLAND WINDOW ANIMATIONS
-- ============================================================

hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 8,
    bezier = "genesis_smooth",
    style = "popin",
})

hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 8,
    bezier = "genesis_decelerate",
    style = "popin 94%",
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 7,
    bezier = "genesis_smooth",
    style = "slide",
})

hl.animation({
    leaf = "windowsMove",
    enabled = true,
    speed = 7,
    bezier = "genesis_precision",
    style = "slide",
})


-- ============================================================
-- 17. LAYER / PANEL / POPUP ANIMATIONS
-- ============================================================

hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 8,
    bezier = "genesis_smooth",
    style = "fade",
})

hl.animation({
    leaf = "layersIn",
    enabled = true,
    speed = 8,
    bezier = "genesis_decelerate",
    style = "fade",
})

hl.animation({
    leaf = "layersOut",
    enabled = true,
    speed = 7,
    bezier = "genesis_smooth",
    style = "fade",
})


-- ============================================================
-- 18. FADE ANIMATIONS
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
        bezier = "genesis_smooth",
    })
end


-- ============================================================
-- 19. WORKSPACE ANIMATIONS
-- ============================================================

-- Hyprimate supplies the actual Lava transition.
-- Native fade is the fallback if Hyprimate is unavailable.

hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 9,
    bezier = "genesis_workspace",
    style = "fade",
})

hl.animation({
    leaf = "workspacesIn",
    enabled = true,
    speed = 9,
    bezier = "genesis_workspace",
    style = "fade",
})

hl.animation({
    leaf = "workspacesOut",
    enabled = true,
    speed = 9,
    bezier = "genesis_workspace",
    style = "fade",
})

hl.animation({
    leaf = "specialWorkspace",
    enabled = true,
    speed = 8,
    bezier = "genesis_smooth",
    style = "slidefade",
})

hl.animation({
    leaf = "specialWorkspaceIn",
    enabled = true,
    speed = 8,
    bezier = "genesis_decelerate",
    style = "slidefade",
})

hl.animation({
    leaf = "specialWorkspaceOut",
    enabled = true,
    speed = 8,
    bezier = "genesis_smooth",
    style = "slidefade",
})


-- ============================================================
-- 20. BORDER / SHADOW / GLOW ANIMATIONS
-- ============================================================

hl.animation({
    leaf = "border",
    enabled = true,
    speed = 8,
    bezier = "genesis_smooth",
})

hl.animation({
    leaf = "borderangle",
    enabled = true,
    speed = 12,
    bezier = "genesis_smooth",
    style = "once",
})

hl.animation({
    leaf = "shadowangle",
    enabled = true,
    speed = 12,
    bezier = "genesis_smooth",
    style = "once",
})

hl.animation({
    leaf = "glowangle",
    enabled = true,
    speed = 12,
    bezier = "genesis_smooth",
    style = "once",
})

hl.animation({
    leaf = "zoomFactor",
    enabled = true,
    speed = 7,
    bezier = "genesis_smooth",
})


-- ============================================================
-- 21. DESKTOP DECORATIONS
-- ============================================================

hl.config({

    general = {
        border_size = 2,

        col = {
            active_border = {
                colors = {
                    "rgba(56CDEBFF)",
                    "rgba(8175F5FF)",
                    "rgba(CB70EFFF)",
                    "rgba(56CDEBFF)",
                },
                angle = 35,
            },

            inactive_border = {
                colors = {
                    "rgba(46435FFF)",
                    "rgba(282638FF)",
                },
                angle = 35,
            },
        },
    },

    decoration = {
        rounding = 15,
        rounding_power = 3.2,

        active_opacity = 1.0,
        inactive_opacity = 0.96,

        shadow = {
            enabled = true,
            range = 24,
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
            range = 16,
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

            vibrancy = 0.38,
            vibrancy_darkness = 0.15,

            ignore_opacity = true,
            new_optimizations = true,

            popups = true,
            popups_ignorealpha = 0.2,

            special = false,
            xray = false,

            variant = "prism",

            glass = {
                refraction = 7.0,
                roughness = 0.38,
                size = 180,
            },
        },
    },
})
