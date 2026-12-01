// Auto-converted from Godot 4 Spatial Shader for Three.js ShaderMaterial
#define PI 3.14159265359
#define TAU 6.28318530718

uniform float uTime;
varying vec2 vUv;
varying vec3 vNormal;
varying vec4 vColor;
varying vec3 vViewPosition;
varying vec3 vViewDir;

uniform vec3 primary_color;
uniform vec3 secondary_color;
uniform vec3 tertiary_color;
uniform float emission;
uniform float color_curve;
uniform sampler2D noise_texture;
uniform vec2 noise_scale;
uniform vec2 noise_scroll;
uniform float noise_curve;
uniform float grow_amount;
uniform float wave_scale;
uniform float wave_offset;
uniform float wave_speed;
uniform float wave_noise;
uniform float wave_detail;
uniform float wave_twist;
uniform float spiral_amount;
uniform float spiral_scale;
uniform int spiral_count;
uniform float spiral_speed;
uniform float edge_hardness;
uniform float edge_position;

float overlay(float base, float blend){
	float limit = step(0.5, base);
	return mix(2.0 * base * blend, 1.0 - 2.0 * (1.0 - base) * (1.0 - blend), limit);
}

float wave(vec2 uv, float offset) {
	float x_wave = sin(uv.x * TAU * wave_detail + (uv.y * TAU * wave_twist)) * 0.2;
	float tiled_y = fract((uv.y * 2.0 - uTime * wave_speed) * wave_scale + offset * wave_noise + x_wave);
	float front = tiled_y / wave_offset;
	float back = (1.0 - tiled_y) / (1.0 - wave_offset);
	
	return min(front, back);
}

void main() {
    vUv = uv;
    vNormal = normalize(normalMatrix * normal);
    #ifdef USE_COLOR
    vColor = vec4(color, 1.0);
    #else
    vColor = vec4(1.0);
    #endif

    vec3 transformed = position;

	float noise = texture(noise_texture, vUv * noise_scale + (uTime * noise_scroll)).r;
	float wave = wave(vUv, noise);
	
	transformed += vNormal * pow(wave, 0.4) * 0.1 * (vUv.y);
	
	float spiral = sin(vUv.y * spiral_scale + (vUv.x * TAU * float(spiral_count)) - uTime * spiral_speed) * smoothstep(0.2, 0.4, vUv.y);
	
	transformed += vNormal * spiral * 0.1 * spiral_amount;


    vec4 mvPosition = modelViewMatrix * vec4(transformed, 1.0);
    vViewPosition = -mvPosition.xyz;
    vViewDir = normalize(vViewPosition);
    gl_Position = projectionMatrix * mvPosition;
}
