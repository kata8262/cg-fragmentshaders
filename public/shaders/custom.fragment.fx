#version 300 es
precision mediump float;

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;
uniform float time;

// Output
out vec4 FragColor;

void main() {
    float strengthMultiplier = 0.2;

    // Center texture coordinates
    vec2 coordinates = model_uv * 2.0 - 1.0;
    float radius = length(coordinates);

    // increase distortion per tiem elaped
    float strength = 1.0 + time * strengthMultiplier;

    // Stretch image from center
    vec2 stretched = coordinates / (1.0 + strength * radius);

    // Convert back to texture coordinates
    vec2 final_uv = 0.5 * (stretched + 1.0);

    // Color
    FragColor = texture(image, final_uv);
}
