#version 460 core
#include <flutter/runtime_effect.glsl>

uniform sampler2D uTexture;
uniform vec2 uSize;
uniform vec2 uImageSize;
uniform vec3 bg;
uniform float offsetY;

out vec4 fragColor;

void main() {
    vec2 uv = FlutterFragCoord().xy / uSize;

    float canvasAspect = uSize.x / uSize.y;
    float imageAspect = uImageSize.x / uImageSize.y;
    float ratio = canvasAspect / imageAspect;

    vec2 s = (ratio > 1.0)
    ? vec2(1.0, 1.0 / ratio)
    : vec2(ratio, 1.0);

    vec2 imageUv = (uv - 0.5) * s + 0.5;

    imageUv.y += offsetY;
    uv.y += offsetY;
    vec4 color = texture(uTexture, imageUv);

    vec3 finalColor = mix(color.rgb, bg, clamp(uv.y * 1.8 - 0.5, 0.0, 1.0));
    if (uv.y > 1.0){
        finalColor = bg;
    }
    fragColor = vec4(finalColor, color.a);
}
