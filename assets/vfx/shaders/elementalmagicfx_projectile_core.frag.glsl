// Auto-converted from Godot 4 Spatial Shader for Three.js ShaderMaterial
#define PI 3.14159265359
#define TAU 6.28318530718

uniform float uTime;
uniform vec2 uResolution;
uniform mat4 uInvProjectionMatrix;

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
    vec3 ALBEDO = vec3(1.0);
    float ALPHA = 1.0;
    vec3 EMISSION = vec3(0.0);


	float noise = 1.0 - texture2D(noise_texture, vUv + vec2(uTime * 0.5, 0.0)).r;
	
	float wave = wave(vUv, noise);
	wave = pow(wave, noise_curve);
	
	float fade_tail = max(((1.0 - vUv.y) + wave * 0.1) - .4, 0.0);
	fade_tail = smoothstep((1.0 - grow_amount), 0.5 + (1.0 - grow_amount) * 0.5, fade_tail);
	
	float tail_color_mix = mix(wave, floor(wave * 2.0) / 2.0, edge_hardness);
	vec3 tail_color = mix(tertiary_color, secondary_color, tail_color_mix);
	
	float color_mix = mix(pow(fade_tail, color_curve), floor(pow(fade_tail, 4.0) * 2.0) / 2.0, edge_hardness);
	vec3 color = mix(tail_color, primary_color, color_mix);
	
	ALBEDO = color * emission;
	
	float alpha = smoothstep(edge_hardness * edge_position, 1.01 - edge_hardness * (1.0 - edge_position), fade_tail);
	
	ALPHA = alpha;


    gl_FragColor = vec4(ALBEDO + EMISSION, clamp(ALPHA, 0.0, 1.0));
}
