#version 460 core
#include <flutter/runtime_effect.glsl>

// Moon TV liquid glass lens.
//
// A backdrop image filter (dart:ui ImageFilter.shader, Impeller only). It
// runs over the already blurred backdrop of one glass pane and does the two
// things a plain blur cannot:
//
//  1. Lensing at the rim. Apple: Liquid Glass "dynamically bends, shapes and
//     concentrates light" and lensing "is the primary way Liquid Glass
//     visually defines itself" (WWDC25 219). Inside a band of uLens.y pixels
//     from the edge the sample point is pulled inward along the rim normal,
//     so the backdrop appears magnified and bent round the edge, strongest at
//     the edge and gone at the band's inner limit.
//  2. Luminosity adaptation. Apple: the regular variant "blurs and adjusts
//     the luminosity of background content". Bright backdrop pixels are
//     compressed toward a ceiling so white text on the pane stays legible
//     over a bright picture, and dark pixels are left alone.
//
// It is intentionally cheap: one texture read per pixel (two when the rim is
// tinted), no loops, no second pass. The specular highlight, hairline and
// shadow are drawn in Dart on top so they work on every tier and are
// testable without a GPU.
//
// Uniform contract (dart:ui ImageFilter.shader): the first uniform must be a
// vec2 that the engine fills with the bound texture size, and the first
// sampler is the filter input.

precision mediump float;

uniform vec2 uSize;    // texture size in physical pixels (set by the engine)
uniform vec4 uLens;    // x: corner radius px, y: band width px,
                       // z: lens strength 0..1, w: luminosity compression 0..1
uniform vec4 uLight;   // x,y: light direction (unit, pointing from light),
                       // z: rim tint strength 0..1, w: unused

uniform sampler2D uBackdrop;

out vec4 fragColor;

// Signed distance to a rounded rectangle centred on the origin.
float roundRect(vec2 p, vec2 ext, float r) {
  vec2 q = abs(p) - ext + r;
  return length(max(q, 0.0)) + min(max(q.x, q.y), 0.0) - r;
}

void main() {
  vec2 p = FlutterFragCoord().xy;
  vec2 ext = uSize * 0.5;
  vec2 c = p - ext;
  float radius = min(uLens.x, min(ext.x, ext.y));
  float d = roundRect(c, ext, radius);

  // Outward normal from the distance field (central difference).
  const float e = 1.0;
  vec2 n = vec2(
    roundRect(c + vec2(e, 0.0), ext, radius) - roundRect(c - vec2(e, 0.0), ext, radius),
    roundRect(c + vec2(0.0, e), ext, radius) - roundRect(c - vec2(0.0, e), ext, radius)
  );
  float nl = length(n);
  n = nl > 1e-4 ? n / nl : vec2(0.0, -1.0);

  // 0 deep inside the pane, 1 at the edge; eased so the band reads as a
  // curved lip and not a hard ring.
  float band = max(uLens.y, 1.0);
  float t = clamp(1.0 + d / band, 0.0, 1.0);
  t = t * t * (3.0 - 2.0 * t);

  // Pull the sample inward along the normal: the backdrop is magnified and
  // bent round the rim, which is what lensing looks like on a real edge.
  vec2 shift = -n * (t * uLens.z * band);
  vec2 uv = clamp((p + shift) / uSize, vec2(0.0), vec2(1.0));
  vec4 col = texture(uBackdrop, uv);

  // Luminosity adaptation: compress the bright end so the pane never goes
  // near white behind its text. k = 0 leaves the picture alone.
  float luma = dot(col.rgb, vec3(0.2126, 0.7152, 0.0722));
  float bright = smoothstep(0.55, 1.0, luma);
  col.rgb *= 1.0 - uLens.w * 0.45 * bright;

  // A faint light-facing rim, so the lens edge catches the same light the
  // Dart specular layer uses. Kept weak: the highlight proper is drawn above.
  float facing = max(dot(n, -uLight.xy), 0.0);
  float rim = t * (0.25 + 0.75 * facing) * uLight.z;
  col.rgb += rim * 0.35;

  fragColor = col;
}
