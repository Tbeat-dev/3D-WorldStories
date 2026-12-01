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

uniform float effect_decay;
uniform vec3 primary_color;
uniform vec3 secondary_color;
uniform vec3 tertiary_color;
uniform float emission;
uniform sampler2D noise_texture;
uniform vec2 noise_scale;
uniform vec2 noise_scroll;
uniform float noise_shape;
uniform float pulse_frequency;
uniform float pulse_amount;
uniform float edge_position;
uniform float edge_hardness;



void main() {
    vec3 ALBEDO = vec3(1.0);
    float ALPHA = 1.0;
    vec3 EMISSION = vec3(0.0);


	float radius = length(vUv * 2.0 - 1.0);
	
	float circle_mask = step(radius, 1.0);
	float slash = circle_mask * (pow(vUv.x, 6.0) - (1.0 - radius) * 0.5);
	slash = clamp(slash, 0.0, 1.0);
	slash = smoothstep(0.0, 0.6, slash);
	
	float wave = sin(radius * TAU * pulse_frequency + (uTime * noise_scroll.x * TAU * pulse_frequency));
	wave = wave * circle_mask * max(vUv.x * 2.0 - (2.0 - pulse_amount), 0.0);
	slash += abs(wave);
	
	float noise_mask = max(circle_mask, step(vUv.x, 0.5));
	noise_mask = pow((noise_mask - pow(abs(vUv.y * 2.0 - 1.0), 4.0)) * vUv.x, 0.6);
	
	
	vec2 noise_uv = vUv * noise_scale + noise_scroll * uTime;
	float noise = texture2D(noise_texture, noise_uv).r;
	noise = pow(noise, noise_shape);
	
	float value = clamp(noise - (1.0 - noise_mask) + slash, 0.0, 1.0);
	value = max(value - effect_decay - edge_position, 0.0);
	
	float gradient = clamp(circle_mask + step(vUv.x, 0.5), 0.0, 1.0) * pow(vUv.x, 4.0);
	gradient = max(gradient - effect_decay, 0.0);
	
	vec3 color = mix(secondary_color, primary_color, value);
	color = max(color, tertiary_color);
	
	ALBEDO = color * emission;
	
	float alpha = max(value, gradient * 0.2);
	alpha = clamp(alpha / (1.0 - edge_hardness), 0.0, 1.0);
	alpha = max(alpha - effect_decay, 0.0);
	
	ALPHA = alpha;


    gl_FragColor = vec4(ALBEDO + EMISSION, clamp(ALPHA, 0.0, 1.0));
}
