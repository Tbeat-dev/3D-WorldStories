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
uniform float shape_curve;
uniform float grow_amount;
uniform float stepped_animation;
uniform float animation_steps;
uniform float edge_hardness;
uniform float edge_position;

float overlay(float base, float blend){
	float limit = step(0.5, base);
	return mix(2.0 * base * blend, 1.0 - 2.0 * (1.0 - base) * (1.0 - blend), limit);
}

void main() {
    vec3 ALBEDO = vec3(1.0);
    float ALPHA = 1.0;
    vec3 EMISSION = vec3(0.0);


	float wave_x = sin((vUv.x + uTime * 0.1) * PI * 12.0) * 0.5 + 0.5;
	
	vec2 scroll = mix(uTime * noise_scroll, floor(uTime * noise_scroll * animation_steps) / animation_steps, stepped_animation);
	vec2 noise_uv = vUv * noise_scale + scroll;
	
	float noise = texture2D(noise_texture, noise_uv).r;
	float noise2 = texture2D(noise_texture, noise_uv * 2.0).r;
	
	noise = overlay(noise, noise2);
	noise = pow(noise, shape_curve);
	
	float gradient = (vUv.y * 2.0) - (1.0 - grow_amount);
	
	float noise_mask1 = (gradient - (wave_x * 0.1)) * 2.0 - 1.0;
	float noise_wave1 = sin(noise_mask1 * 8.0 + uTime * 20.0) * 0.5 + 0.5;
	float value1 = overlay(noise_mask1, max(noise - (noise_wave1 * wave_x * 0.5), 0.0));
	value1 = smoothstep(0.2, 1.0, value1);
	value1 = mix(value1, floor(value1 * 3.0) / 2.0, edge_hardness);
	
	
	float noise_mask2 = (gradient - (wave_x * 0.1)) * 2.0 - 0.6;
	float noise_wave2 = sin(noise_mask2 * 8.0 + uTime * 20.0) * 0.5 + 0.5;
	float value2 = overlay(noise_mask2, max(noise - (noise_wave2 * wave_x * 0.5), 0.0));
	value2 = smoothstep(0.2, 1.0, value2);
	value2 = mix(value2, floor(value2 * 3.0) / 2.0, edge_hardness);
	
	float alpha = max(max(value1, value2), pow(gradient, 3.0));
	alpha = smoothstep(edge_hardness * edge_position, 1.01 - edge_hardness * (1.0 - edge_position), alpha);
	ALPHA = alpha;
	
	vec3 layer1_color = mix(secondary_color, primary_color, value1);
	vec3 layer2_color = mix(tertiary_color, secondary_color, pow(value2, color_curve));
	vec3 base_color = mix(layer2_color, layer1_color, value1);
	
	ALBEDO = base_color * emission;


    gl_FragColor = vec4(ALBEDO + EMISSION, clamp(ALPHA, 0.0, 1.0));
}
