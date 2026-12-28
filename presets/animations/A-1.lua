
--[[
    GZML VISUAL TOOLS
    DMT — FRACTAL COMMUNION

    Target:
      Hyprland 0.57+
      Hyprimate
      HyprWindowShade
      GZML Visual Tools

    Window animation:
      Hyprimate Construction
      HyprWindowShade custom GLSL

    Workspace animation:
      Native Hyprland slidefade
      HyprWindowShade fractal refraction

    Decorations:
      Prism blur
      Inner glow
      Soft shadow
      Gradient borders
      Motion blur

    Design:
      Procedural fractal aperture
      Prismatic caustics
      Chromatic refraction
      Controlled geometric distortion
      Slow, damped movement

    No:
      Smoke
      Bubble
      Liquid
      Planet Hop
      Perpetual shader animation
      Native wobble conflict
]]

local shader_dir = "/home/zer0/.config/hypr/shaders/gzml-dmt"
local shade_plugin = "/home/zer0/HyprWindowShade/HyprWindowShade.so.build"

-- ============================================================
-- 1. CREATE CUSTOM SHADERS
-- ============================================================

hl.exec_cmd([[
mkdir -p /home/zer0/.config/hypr/shaders/gzml-dmt

cat > /home/zer0/.config/hypr/shaders/gzml-dmt/open.glsl <<'GLSL'
#version 320 es
precision highp float;

in vec2 v_texcoord;
out vec4 fragColor;

uniform sampler2D tex;
uniform float progress;
uniform float seed;
uniform vec2 surface_size;

float hash21(vec2 p) {
    return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
}

float noise2(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);

    return mix(
        mix(hash21(i), hash21(i + vec2(1.0, 0.0)), f.x),
        mix(hash21(i + vec2(0.0, 1.0)),
            hash21(i + vec2(1.0, 1.0)), f.x),
        f.y
    );
}

float fbm(vec2 p) {
    float value = 0.0;
    float amplitude = 0.5;

    for (int i = 0; i < 4; i++) {
        value += noise2(p) * amplitude;
        p = mat2(1.6, -1.2, 1.2, 1.6) * p + 7.1;
        amplitude *= 0.5;
    }

    return value;
}

void main() {
    vec2 uv = v_texcoord;

    vec2 p = (uv - 0.5) *
        vec2(surface_size.x / max(surface_size.y, 1.0), 1.0);

    float n = fbm(p * 5.2 + vec2(seed * 0.17, seed * 0.31));
    float angle = atan(p.y, p.x);
    float radius = length(p);

    float field = clamp(
        0.50 +
        0.22 * n +
        0.08 * sin(angle * 7.0 + n * 6.0) -
        radius * 0.12,
        0.0, 1.0
    );

    float reveal = smoothstep(
        field - 0.055,
        field + 0.055,
        progress
    );

    float rim = 1.0 - smoothstep(
        0.0,
        0.09,
        abs(field - progress)
    );

    vec4 base = texture(tex, uv);

    vec3 spectral = 0.5 + 0.5 * cos(
        6.28318 * (
            vec3(0.0, 0.33, 0.67) + field + progress * 0.25
        )
    );

    float alpha = base.a * reveal;

    vec3 rgb = (
        base.rgb * reveal +
        spectral * rim * 0.25 * reveal
    ) * base.a;

    fragColor = vec4(min(rgb, vec3(alpha)), alpha);
}
GLSL

cat > /home/zer0/.config/hypr/shaders/gzml-dmt/close.glsl <<'GLSL'
#version 320 es
precision highp float;

// @duration 0.68
// @overlay

in vec2 v_texcoord;
out vec4 fragColor;

uniform sampler2D tex;
uniform float progress;
uniform float seed;
uniform vec2 surface_size;

float hash21(vec2 p) {
    return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
}

float noise2(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);

    return mix(
        mix(hash21(i), hash21(i + vec2(1.0, 0.0)), f.x),
        mix(hash21(i + vec2(0.0, 1.0)),
            hash21(i + vec2(1.0, 1.0)), f.x),
        f.y
    );
}

float fbm(vec2 p) {
    float value = 0.0;
    float amplitude = 0.5;

    for (int i = 0; i < 4; i++) {
        value += noise2(p) * amplitude;
        p = mat2(1.6, -1.2, 1.2, 1.6) * p + 7.1;
        amplitude *= 0.5;
    }

    return value;
}

void main() {
    vec2 uv = v_texcoord;

    vec2 p = (uv - 0.5) *
        vec2(surface_size.x / max(surface_size.y, 1.0), 1.0);

    float n = fbm(p * 5.2 + vec2(seed * 0.17, seed * 0.31));
    float angle = atan(p.y, p.x);
    float radius = length(p);

    float field = clamp(
        0.50 +
        0.22 * n +
        0.08 * sin(angle * 7.0 + n * 6.0) -
        radius * 0.12,
        0.0, 1.0
    );

    float dissolve = smoothstep(
        field - 0.055,
        field + 0.055,
        progress
    );

    float remain = 1.0 - dissolve;

    float rim = 1.0 - smoothstep(
        0.0,
        0.09,
        abs(field - progress)
    );

    vec4 base = texture(tex, uv);

    vec3 spectral = 0.5 + 0.5 * cos(
        6.28318 * (
            vec3(0.0, 0.33, 0.67) + field + progress * 0.25
        )
    );

    float alpha = base.a * remain;

    vec3 rgb = (
        base.rgb * remain +
        spectral * rim * 0.25 * remain
    ) * base.a;

    fragColor = vec4(min(rgb, vec3(alpha)), alpha);
}
GLSL

cat > /home/zer0/.config/hypr/shaders/gzml-dmt/move.glsl <<'GLSL'
#version 320 es
precision highp float;

in vec2 v_texcoord;
out vec4 fragColor;

uniform sampler2D tex;
uniform float progress;
uniform vec2 surface_size;

float hash21(vec2 p) {
    return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
}

float noise2(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);

    return mix(
        mix(hash21(i), hash21(i + vec2(1.0, 0.0)), f.x),
        mix(hash21(i + vec2(0.0, 1.0)),
            hash21(i + vec2(1.0, 1.0)), f.x),
        f.y
    );
}

float fbm(vec2 p) {
    float value = 0.0;
    float amplitude = 0.5;

    for (int i = 0; i < 4; i++) {
        value += noise2(p) * amplitude;
        p = mat2(1.6, -1.2, 1.2, 1.6) * p + 4.2;
        amplitude *= 0.5;
    }

    return value;
}

void main() {
    vec2 uv = v_texcoord;

    vec2 p = (uv - 0.5) *
        vec2(surface_size.x / max(surface_size.y, 1.0), 1.0);

    float envelope = 0.35 +
        0.65 * sin(clamp(progress, 0.0, 1.0) * 3.14159265);

    float n = fbm(p * 7.0);

    vec2 warp = vec2(
        n - 0.5,
        fbm(p * 7.0 + 3.1) - 0.5
    ) * 0.0024 * envelope;

    vec4 base = texture(tex, uv + warp);

    vec3 left = texture(
        tex,
        uv + warp + vec2(0.0015 * envelope, 0.0)
    ).rgb;

    vec3 right = texture(
        tex,
        uv + warp - vec2(0.0015 * envelope, 0.0)
    ).rgb;

    vec3 split = vec3(left.r, base.g, right.b);

    float caustic = pow(
        max(
            0.0,
            sin((p.x * 18.0 + p.y * 11.0 + n * 5.0) * 3.14159)
        ),
        18.0
    ) * 0.08 * envelope;

    vec3 rgb = mix(base.rgb, split, 0.22 * envelope);
    rgb += vec3(0.18, 0.85, 0.72) * caustic;

    fragColor = vec4(min(rgb, vec3(base.a)), base.a);
}
GLSL

cat > /home/zer0/.config/hypr/shaders/gzml-dmt/resize.glsl <<'GLSL'
#version 320 es
precision highp float;

in vec2 v_texcoord;
out vec4 fragColor;

uniform sampler2D tex;
uniform float progress;
uniform vec2 surface_size;

float hash21(vec2 p) {
    return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
}

float noise2(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);

    return mix(
        mix(hash21(i), hash21(i + vec2(1.0, 0.0)), f.x),
        mix(hash21(i + vec2(0.0, 1.0)),
            hash21(i + vec2(1.0, 1.0)), f.x),
        f.y
    );
}

float fbm(vec2 p) {
    float value = 0.0;
    float amplitude = 0.5;

    for (int i = 0; i < 4; i++) {
        value += noise2(p) * amplitude;
        p = mat2(1.6, -1.2, 1.2, 1.6) * p + 4.2;
        amplitude *= 0.5;
    }

    return value;
}

void main() {
    vec2 uv = v_texcoord;

    vec2 p = (uv - 0.5) *
        vec2(surface_size.x / max(surface_size.y, 1.0), 1.0);

    float envelope = sin(clamp(progress, 0.0, 1.0) * 3.14159265);

    float edge = 1.0 - smoothstep(
        0.0,
        0.16,
        min(
            min(uv.x, 1.0 - uv.x),
            min(uv.y, 1.0 - uv.y)
        )
    );

    float n = fbm(p * 9.0 + progress);

    vec2 warp = vec2(
        n - 0.5,
        fbm(p * 9.0 + 2.7) - 0.5
    ) * 0.0018 * envelope * edge;

    vec4 base = texture(tex, uv + warp);

    vec3 red = texture(
        tex,
        uv + warp + vec2(0.0018 * envelope * edge, 0.0)
    ).rgb;

    vec3 blue = texture(
        tex,
        uv + warp - vec2(0.0018 * envelope * edge, 0.0)
    ).rgb;

    vec3 split = vec3(red.r, base.g, blue.b);

    float crease = pow(
        max(0.0, sin(n * 25.0 + progress * 6.28318)),
        14.0
    ) * edge * envelope * 0.10;

    vec3 rgb = mix(base.rgb, split, 0.24 * envelope * edge);
    rgb += vec3(0.22, 0.72, 1.0) * crease;

    fragColor = vec4(min(rgb, vec3(base.a)), base.a);
}
GLSL

cat > /home/zer0/.config/hypr/shaders/gzml-dmt/workspace.glsl <<'GLSL'
#version 320 es
precision highp float;

in vec2 v_texcoord;
out vec4 fragColor;

uniform sampler2D tex;
uniform float progress;
uniform vec2 surface_size;

float hash21(vec2 p) {
    return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
}

float noise2(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);

    return mix(
        mix(hash21(i), hash21(i + vec2(1.0, 0.0)), f.x),
        mix(hash21(i + vec2(0.0, 1.0)),
            hash21(i + vec2(1.0, 1.0)), f.x),
        f.y
    );
}

float fbm(vec2 p) {
    float value = 0.0;
    float amplitude = 0.5;

    for (int i = 0; i < 4; i++) {
        value += noise2(p) * amplitude;
        p = mat2(1.6, -1.2, 1.2, 1.6) * p + 6.3;
        amplitude *= 0.5;
    }

    return value;
}

void main() {
    vec2 uv = v_texcoord;

    vec2 p = (uv - 0.5) *
        vec2(surface_size.x / max(surface_size.y, 1.0), 1.0);

    float envelope = sin(clamp(progress, 0.0, 1.0) * 3.14159265);

    float n = fbm(p * 5.0 + vec2(progress * 2.0, -progress));

    vec2 warp = vec2(
        n - 0.5,
        fbm(p * 5.0 + 7.0) - 0.5
    ) * 0.0035 * envelope;

    vec4 base = texture(tex, clamp(uv + warp, 0.0, 1.0));

    vec3 red = texture(
        tex,
        clamp(uv + warp + vec2(0.0025 * envelope, 0.0), 0.0, 1.0)
    ).rgb;

    vec3 blue = texture(
        tex,
        clamp(uv + warp - vec2(0.0025 * envelope, 0.0), 0.0, 1.0)
    ).rgb;

    vec3 split = vec3(red.r, base.g, blue.b);

    float bands = pow(
        max(
            0.0,
            sin((p.x * 7.0 + p.y * 9.0 + n * 3.0 + progress * 6.0) * 2.2)
        ),
        14.0
    ) * 0.10 * envelope;

    vec3 rgb = mix(base.rgb, split, 0.20 * envelope);
    rgb += vec3(0.22, 0.68, 1.0) * bands;

    fragColor = vec4(min(rgb, vec3(base.a)), base.a);
}
GLSL

cat > /home/zer0/.config/hypr/shaders/gzml-dmt/pulse.glsl <<'GLSL'
#version 320 es
precision highp float;

// @duration 0.48

in vec2 v_texcoord;
out vec4 fragColor;

uniform sampler2D tex;
uniform float progress;
uniform vec2 surface_size;

void main() {
    vec2 uv = v_texcoord;

    vec2 p = (uv - 0.5) *
        vec2(surface_size.x / max(surface_size.y, 1.0), 1.0);

    float radius = length(p);

    float ring = abs(radius - mix(0.05, 0.78, progress));

    float band = 1.0 - smoothstep(0.018, 0.075, ring);

    float envelope = sin(progress * 3.14159265);

    vec3 spectral = 0.5 + 0.5 * cos(
        6.28318 * (
            vec3(0.0, 0.33, 0.67) + radius * 1.4
        )
    );

    vec4 base = texture(tex, uv);

    vec3 rgb = base.rgb +
        spectral * band * envelope * 0.18 * base.a;

    fragColor = vec4(min(rgb, vec3(base.a)), base.a);
}
GLSL
]])

-- ============================================================
-- 2. HYPRLAND CURVES
-- ============================================================

hl.curve("dmt_smooth", {
    type = "bezier",
    points = {
        {0.25, 0.10},
        {0.25, 1.00},
    },
})

hl.curve("dmt_decelerate", {
    type = "bezier",
    points = {
        {0.16, 1.00},
        {0.30, 1.00},
    },
})

hl.curve("dmt_workspace", {
    type = "bezier",
    points = {
        {0.40, 0.00},
        {0.20, 1.00},
    },
})

hl.curve("dmt_precision", {
    type = "bezier",
    points = {
        {0.33, 0.00},
        {0.15, 1.00},
    },
})


-- ============================================================
-- 3. HYPRLAND DECORATION
-- ============================================================

hl.config({

    general = {
        border_size = 2,

        col = {
            active_border = {
                colors = {
                    "rgba(55E6D4FF)",
                    "rgba(8860F0FF)",
                    "rgba(EA72CFFF)",
                },
                angle = 35,
            },

            inactive_border = {
                colors = {
                    "rgba(49435FFF)",
                    "rgba(29283AFF)",
                },
                angle = 35,
            },
        },
    },

    decoration = {
        rounding = 14,
        rounding_power = 3.0,

        active_opacity = 1.0,
        inactive_opacity = 0.97,

        -- Hyprimate and native wobble conflict.
        wobble = {
            enabled = false,
        },

        shadow = {
            enabled = true,
            range = 22,
            render_power = 2,
            sharp = false,
            scale = 1.0,
            offset = {0, 5},

            color = {
                colors = {
                    "rgba(633BD088)",
                    "rgba(2520A088)",
                },
                angle = 35,
            },

            color_inactive = 0x33201A40,
        },

        glow = {
            enabled = true,
            color = 0x553E9BFF,
            color_inactive = 0x221D2755,
            range = 12,
            render_power = 2,
        },

        motion_blur = {
            enabled = true,
            samples = 6,
        },

        blur = {
            enabled = true,

            size = 7,
            passes = 2,

            brightness = 0.97,
            contrast = 1.05,
            noise = 0.015,

            vibrancy = 0.34,
            vibrancy_darkness = 0.12,

            ignore_opacity = true,
            new_optimizations = true,

            popups = true,
            popups_ignorealpha = 0.2,

            special = false,
            xray = false,

            variant = "prism",

            glass = {
                refraction = 6.0,
                roughness = 0.42,
                size = 160,
            },
        },
    },

    misc = {
        animate_mouse_windowdragging = true,
        animate_manual_resizes = true,
        always_follow_on_dnd = true,
    },

    animations = {
        enabled = true,
    },

})


-- ============================================================
-- 4. HYPRIMATE
-- ============================================================

hl.config({

    plugin = {
        ["hyprimate"] = {

            window = {
                enabled = true,

                -- A structural construction effect, not a
                -- liquid, bubble or smoke material.
                style = "construction",

                during_workspace_switch = false,

                options = {
                    construction = {
                        worker_size = 0.72,
                    },
                },

                open = {
                    enabled = true,

                    options = {
                        construction = {
                            duration = 760,
                        },
                    },
                },

                close = {
                    enabled = true,

                    options = {
                        construction = {
                            duration = 680,
                        },
                    },
                },

                movement = {
                    enabled = true,
                    workspace_movement = false,

                    options = {
                        construction = {
                            variant = "crew_carry",
                        },
                    },
                },
            },

            -- Workspace transitions are handled by the
            -- native animation tree and custom shader layer.
            workspace = {
                enabled = false,
            },
        },
    },

})


-- ============================================================
-- 5. HYPRWINDOWSHADE CUSTOM WINDOW EFFECTS
-- ============================================================

-- Every rule uses the actual HyprWindowShade tag syntax.
-- The fallback tags allow later per-application overrides.

hl.window_rule({
    name = "gzml-dmt-fractal-open",
    match = { class = ".*" },
    tag = "+shader_open_default:/home/zer0/.config/hypr/shaders/gzml-dmt/open.glsl",
})

hl.window_rule({
    name = "gzml-dmt-fractal-close",
    match = { class = ".*" },
    tag = "+shader_close_default:/home/zer0/.config/hypr/shaders/gzml-dmt/close.glsl",
})

hl.window_rule({
    name = "gzml-dmt-prismatic-movement",
    match = { class = ".*" },
    tag = "+shader_move:/home/zer0/.config/hypr/shaders/gzml-dmt/move.glsl",
})

hl.window_rule({
    name = "gzml-dmt-refractive-resize",
    match = { class = ".*" },
    tag = "+shader_resize:/home/zer0/.config/hypr/shaders/gzml-dmt/resize.glsl",
})

hl.window_rule({
    name = "gzml-dmt-workspace-refraction",
    match = { class = ".*" },
    tag = "+shader_workspace:/home/zer0/.config/hypr/shaders/gzml-dmt/workspace.glsl",
})

hl.window_rule({
    name = "gzml-dmt-fullscreen-enter",
    match = { class = ".*" },
    tag = "+shader_fullscreen_enter:/home/zer0/.config/hypr/shaders/gzml-dmt/open.glsl",
})

hl.window_rule({
    name = "gzml-dmt-fullscreen-exit",
    match = { class = ".*" },
    tag = "+shader_fullscreen_exit:/home/zer0/.config/hypr/shaders/gzml-dmt/close.glsl",
})

hl.window_rule({
    name = "gzml-dmt-float",
    match = { class = ".*" },
    tag = "+shader_float:/home/zer0/.config/hypr/shaders/gzml-dmt/open.glsl",
})

hl.window_rule({
    name = "gzml-dmt-tile",
    match = { class = ".*" },
    tag = "+shader_tile:/home/zer0/.config/hypr/shaders/gzml-dmt/close.glsl",
})

hl.window_rule({
    name = "gzml-dmt-urgent",
    match = { class = ".*" },
    tag = "+shader_urgent:/home/zer0/.config/hypr/shaders/gzml-dmt/pulse.glsl",
})


-- ============================================================
-- 6. HYPRWINDOWSHADE LAYER ANIMATIONS
-- ============================================================

local function configure_layer_animations()
    local shade = hl.plugin and hl.plugin.HyprWindowShade

    if not shade then
        return
    end

    -- Wildcard fallback for layer-shell surfaces:
    -- launchers, panels, notifications, menus and tooltips.
    shade.layeropenanim(
        "*",
        shader_dir .. "/open.glsl"
    )

    shade.layercloseanim(
        "*",
        shader_dir .. "/close.glsl"
    )
end

-- Works immediately if the plugin is already loaded.
configure_layer_animations()

-- The last known build output path is used here.
-- Loading is deferred until the compositor has started.
hl.on("hyprland.start", function()
    hl.exec_cmd(
        "sh -c 'hyprctl plugin load " ..
        shade_plugin ..
        " >/dev/null 2>&1 || true; hyprctl reload'"
    )
end)


-- ============================================================
-- 7. NATIVE WINDOW ANIMATIONS
-- ============================================================

hl.animation({
    leaf = "global",
    enabled = true,
    speed = 7,
    bezier = "dmt_smooth",
})

hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 8,
    bezier = "dmt_smooth",
    style = "slide",
})

hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 8,
    bezier = "dmt_decelerate",
    style = "popin 94%",
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 7,
    bezier = "dmt_smooth",
    style = "popin 94%",
})

hl.animation({
    leaf = "windowsMove",
    enabled = true,
    speed = 5,
    bezier = "dmt_decelerate",
    style = "slide",
})


-- ============================================================
-- 8. LAYER ANIMATIONS
-- ============================================================

hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 7,
    bezier = "dmt_smooth",
    style = "fade",
})

hl.animation({
    leaf = "layersIn",
    enabled = true,
    speed = 7,
    bezier = "dmt_decelerate",
    style = "fade",
})

hl.animation({
    leaf = "layersOut",
    enabled = true,
    speed = 6,
    bezier = "dmt_smooth",
    style = "fade",
})


-- ============================================================
-- 9. FADE TREE
-- ============================================================

hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 6,
    bezier = "dmt_smooth",
})

hl.animation({
    leaf = "fadeIn",
    enabled = true,
    speed = 7,
    bezier = "dmt_decelerate",
})

hl.animation({
    leaf = "fadeOut",
    enabled = true,
    speed = 6,
    bezier = "dmt_smooth",
})

hl.animation({
    leaf = "fadeSwitch",
    enabled = true,
    speed = 4,
    bezier = "dmt_smooth",
})

hl.animation({
    leaf = "fadeShadow",
    enabled = true,
    speed = 5,
    bezier = "dmt_smooth",
})

hl.animation({
    leaf = "fadeGlow",
    enabled = true,
    speed = 6,
    bezier = "dmt_smooth",
})

hl.animation({
    leaf = "fadeDim",
    enabled = true,
    speed = 6,
    bezier = "dmt_smooth",
})

hl.animation({
    leaf = "fadeLayers",
    enabled = true,
    speed = 7,
    bezier = "dmt_smooth",
})

hl.animation({
    leaf = "fadeLayersIn",
    enabled = true,
    speed = 7,
    bezier = "dmt_decelerate",
})

hl.animation({
    leaf = "fadeLayersOut",
    enabled = true,
    speed = 6,
    bezier = "dmt_smooth",
})

hl.animation({
    leaf = "fadePopups",
    enabled = true,
    speed = 5,
    bezier = "dmt_smooth",
})

hl.animation({
    leaf = "fadePopupsIn",
    enabled = true,
    speed = 5,
    bezier = "dmt_decelerate",
})

hl.animation({
    leaf = "fadePopupsOut",
    enabled = true,
    speed = 5,
    bezier = "dmt_smooth",
})

hl.animation({
    leaf = "fadeDpms",
    enabled = true,
    speed = 8,
    bezier = "dmt_smooth",
})


-- ============================================================
-- 10. BORDER AND SHADOW ANIMATIONS
-- ============================================================

hl.animation({
    leaf = "border",
    enabled = true,
    speed = 8,
    bezier = "dmt_smooth",
})

hl.animation({
    leaf = "borderangle",
    enabled = true,
    speed = 14,
    bezier = "dmt_smooth",
    style = "once",
})

hl.animation({
    leaf = "shadowangle",
    enabled = true,
    speed = 16,
    bezier = "dmt_smooth",
    style = "once",
})


-- ============================================================
-- 11. WORKSPACE ANIMATIONS
-- ============================================================

hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 9,
    bezier = "dmt_workspace",
    style = "slidefade",
})

hl.animation({
    leaf = "workspacesIn",
    enabled = true,
    speed = 9,
    bezier = "dmt_workspace",
    style = "slidefade",
})

hl.animation({
    leaf = "workspacesOut",
    enabled = true,
    speed = 9,
    bezier = "dmt_workspace",
    style = "slidefade",
})

hl.animation({
    leaf = "specialWorkspace",
    enabled = true,
    speed = 8,
    bezier = "dmt_smooth",
    style = "slidefade",
})

hl.animation({
    leaf = "specialWorkspaceIn",
    enabled = true,
    speed = 8,
    bezier = "dmt_decelerate",
    style = "slidefade",
})

hl.animation({
    leaf = "specialWorkspaceOut",
    enabled = true,
    speed = 8,
    bezier = "dmt_smooth",
    style = "slidefade",
})


-- ============================================================
-- 12. DISPLAY AND ZOOM ANIMATIONS
-- ============================================================

hl.animation({
    leaf = "zoomFactor",
    enabled = true,
    speed = 7,
    bezier = "dmt_smooth",
})

hl.animation({
    leaf = "monitorAdded",
    enabled = true,
    speed = 10,
    bezier = "dmt_decelerate",
})
