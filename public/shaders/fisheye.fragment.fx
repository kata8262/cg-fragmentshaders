#version 300 es
precision mediump float;

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;

// Output
out vec4 FragColor;

void main() {
    vec2 cordinates = model_uv * 2.0 - 1.0; //nromalize cordiante system

    float theta = atan(cordinates.y, cordinates.x);
    float radius = pow(length(cordinates), 1.5);

    vec2 fisheye = vec2(radius*cos(theta), radius * sin(theta)); 
    vec2 final_uv = 0.5 * (fisheye + 1.0);  // rescales textures cords [0.0, 1.0]

    FragColor = texture(image, final_uv);
}
