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
uniform sampler2D noise_texture;
uniform vec2 noise_scale;
uniform vec2 noise_scroll;
uniform float noise_shape;
uniform float swing_center;
uniform float edge_position;
uniform float edge_hardness;
uniform float swing_factor;

float overlay(float base, float blend){
	float limit = step(0.5, base);
	return mix(2.0 * base * blend, 1.0 - 2.0 * (1.0 - base) * (1.0 - blend), limit);
}

void main() {
    vec3 ALBEDO = vec3(1.0);
    float ALPHA = 1.0;
    vec3 EMISSION = vec3(0.0);


	vec2 centered_uv = vUv * 2.0 - 1.0;
	
	float radius = length(centered_uv);
	float angle = atan(centered_uv.x, centered_uv.y);
	
	float factor = swing_factor * TAU - PI;
	float shape_mask = max(sin(angle + factor), 0.0);
	float base_mask = max(sin(angle), 0.0);
	float color_mask = (1.0 - sin(angle / 2.0 + factor / 2.0)) * 3.0;
	
	float shape = clamp((radius - 0.2) / (0.8 - (1.0 - swing_center)), 0.0, 1.0) - clamp((radius - swing_center) / (1.0 - swing_center), 0.0, 1.0);
	float wave = (sin((radius * TAU - uTime) * 6.0) * 0.5 + 0.5);
	shape = max(shape - wave * 0.1, 0.0);
	shape = pow(shape, 3.0);
	
	vec2 noise_uv = vec2(angle / TAU, radius * 0.5) * noise_scale;
	noise_uv += noise_scroll * uTime;
	float noise = texture2D(noise_texture, noise_uv).r;
	noise = pow(noise, noise_shape);
	
	float value = overlay(shape, noise);
	value = (value - (1.0 - shape_mask) * 0.5) * shape_mask;
	value *= base_mask;
	value = clamp(value - edge_position, 0.0, 1.0);
	
	
	vec3 color = mix(secondary_color, primary_color, value);
	color = mix(tertiary_color, color, color_mask);
	
	ALBEDO = color * emission;
	
	float alpha = clamp(value / (1.0 - edge_hardness), 0.0, 1.0);
	ALPHA = alpha;


    gl_FragColor = vec4(ALBEDO + EMISSION, clamp(ALPHA, 0.0, 1.0));
}
