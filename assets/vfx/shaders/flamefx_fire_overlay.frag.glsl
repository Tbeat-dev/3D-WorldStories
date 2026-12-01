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
uniform float emission;
uniform float color_curve;
uniform sampler2D noise_texture;
uniform vec2 noise_scale;
uniform vec2 noise_scroll;
uniform float edge_bottom;
uniform float edge_top;
uniform float wobble_amount;
uniform float wobble_frequency;
uniform float wobble_scroll;
uniform float grow_offset;
uniform float offset_animation;
uniform float effect_amount;
uniform float speed_scale;

//uniform float flame_density;




varying vec3 world_pos;
varying vec3 world_normal;

float sample_wobble(float gradient) {
	return sin(gradient * wobble_frequency - (uTime * wobble_scroll * speed_scale));
}

void main() {
    vec3 ALBEDO = vec3(1.0);
    float ALPHA = 1.0;
    vec3 EMISSION = vec3(0.0);


	float wobble = sample_wobble(world_pos.y) * (wobble_amount * 0.1);
	
	vec2 scroll = noise_scroll * uTime * speed_scale;
	
	vec2 world_xy_uv = (world_pos.xy * noise_scale) + vec2(wobble, 0.0);
	vec2 world_zy_uv = (world_pos.zy * noise_scale) + vec2(wobble, 0.0);
	
	float noise_xy = texture2D(noise_texture, world_xy_uv - scroll).r;
	float noise_zy = texture2D(noise_texture, world_zy_uv - scroll).r;
	
	float noise_mix = abs(world_normal.x);
	float noise = mix(noise_xy, noise_zy, noise_mix);
	noise = max(noise_xy * abs(world_normal.z), noise_zy * abs(world_normal.x));
	
	float mask = world_normal.y * 0.5 + 0.5;
	mask = smoothstep(edge_bottom, edge_top, mask);
	
	noise = max(noise - mask, 0.0) + pow(1.0 - mask, 16.0) * 0.2;
	
	noise = smoothstep(0.1, 0.2, noise);
	
	float value = max(noise, (1.0 - mask) * 0.3);
	
	vec3 color = mix(secondary_color, primary_color, pow(1.0 - mask, color_curve));
	
	ALBEDO = color * emission;
	ALPHA = value * max(pow(dot(vNormal, vViewDir), 0.5),0.0);


    gl_FragColor = vec4(ALBEDO + EMISSION, clamp(ALPHA, 0.0, 1.0));
}
