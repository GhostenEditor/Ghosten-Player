#version 460 core
#include <flutter/runtime_effect.glsl>

uniform sampler2D uTexture;
uniform vec2 uSize;
uniform vec2 uImageSize;
uniform vec2 uDirection;
uniform float uSigma;

out vec4 fragColor;

float gaussianPdf(float x, float sigma) {
    return exp(-0.5 * x * x / (sigma * sigma));
}

void main() {
    vec2 uv = FlutterFragCoord().xy / uSize;

    float canvasAspect = uSize.x / uSize.y;
    float imageAspect = uImageSize.x / uImageSize.y;
    float ratio = canvasAspect / imageAspect;
    vec2 s = (ratio > 1.0) ? vec2(1.0, 1.0 / ratio) : vec2(ratio, 1.0);
    uv = (uv - 0.5) * s + 0.5;

    float texelsPerPixel = (uDirection.x > 0.5)
    ? s.x * uImageSize.x / uSize.x
    : s.y * uImageSize.y / uSize.y;
    float sigmaTexel = max(uSigma * texelsPerPixel, 0.01);

    if (sigmaTexel < 0.01) {
        fragColor = texture(uTexture, uv);
    } else {
        vec2 texelCoord = uv * uImageSize;
        vec2 centerTexel = floor(texelCoord) + 0.5;

        float w0 = gaussianPdf(0.0, sigmaTexel);
        vec4  sum = texture(uTexture, centerTexel / uImageSize) * w0;
        float weightSum = w0;

        vec2 dir = uDirection;
        const int MAX_RADIUS = 10;

        for (int i = 1; i < MAX_RADIUS; i += 2) {
            float w1 = gaussianPdf(float(i), sigmaTexel);
            float w2 = gaussianPdf(float(i + 1), sigmaTexel);
            float wPair = w1 + w2;

            float t = float(i) + w2 / wPair;

            vec2 posUV = (centerTexel + dir * t) / uImageSize;
            vec2 negUV = (centerTexel - dir * t) / uImageSize;

            sum += texture(uTexture, posUV) * wPair;
            sum += texture(uTexture, negUV) * wPair;
            weightSum += 2.0 * wPair;
        }

        fragColor = sum / weightSum;
    }
}
