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
uniform float flame_density;
uniform vec3 flame_direction;
uniform float wobble_amount;
uniform float wobble_frequency;
uniform float wobble_scroll;
uniform float edge_hardness;
uniform float edge_position;
uniform bool proximity_fade;
uniform float proximity_fade_distance;
uniform sampler2D uDepthTexture; // Original: depth_texture (Godot depth_texture)
uniform float effect_amount;
uniform float speed_scale;

varying vec3 world_pos;
varying vec3 world_normal;

float overlay(float base, float blend){
	float limit = step(0.5, base);
	return mix(2.0 * base * blend, 1.0 - 2.0 * (1.0 - base) * (1.0 - blend), limit);
}

void main() {
    vec3 ALBEDO = vec3(1.0);
    float ALPHA = 1.0;
    vec3 EMISSION = vec3(0.0);

// NOTE: Original shader uses Godot depth_texture (soft particle / proximity fade).
// Bind a WebGLRenderTarget depthTexture to uDepthTexture or leave uHasDepth=false.

	float wobble = sin(world_pos.y * wobble_frequency - (uTime * wobble_scroll * speed_scale)) * (wobble_amount * 0.1);
	
	vec2 scroll = noise_scroll * uTime * speed_scale;
	
	vec2 world_xy_uv = ((world_pos.xy * noise_scale) + vec2(wobble, 0.0) - vec2(vNormal.x * 0.3, 0.0)) * vec2(-sign(vNormal.z), 1.0);
	vec2 world_zy_uv = ((world_pos.zy * noise_scale) + vec2(wobble, 0.0) + vec2(vNormal.z * 0.3, 0.0)) * vec2(-sign(vNormal.x), 1.0);
	
	float noise_xy_offset = texture2D(noise_texture, world_xy_uv * 0.5).r * 0.1;
	float noise_zy_offset = texture2D(noise_texture, world_zy_uv * 0.5).r * 0.1;
	
	float noise_xy = texture2D(noise_texture, world_xy_uv + vec2(0.0, noise_xy_offset) - scroll).r;
	float noise_zy = texture2D(noise_texture, world_zy_uv + vec2(0.0, noise_zy_offset) - scroll).r;
	
	float noise_mix = abs(vNormal.x);
	float noise = mix(noise_xy, noise_zy, noise_mix);
	
	float mask = max((1.0 - length(vUv * 2.0 - 1.0)) - (1.0 - vColor.a), 0.0);
	float value = noise * mask;
	value += pow(mask, (1.0 - flame_density) * 8.0) * pow(vColor.a, 8.0);
	
	value -= (1.0 - effect_amount);
	value = clamp(value, 0.0, 1.0);
	
	if(proximity_fade){
		float proximity_depth_tex = texture2D(uDepthTexture, (gl_FragCoord.xy / max(uResolution, vec2(1.0))), 0.0).r;
		vec4 ndc = false ? vec4(vec3((gl_FragCoord.xy / max(uResolution, vec2(1.0))), proximity_depth_tex) * 2.0 - 1.0, 1.0) : vec4((gl_FragCoord.xy / max(uResolution, vec2(1.0))) * 2.0 - 1.0, proximity_depth_tex, 1.0);
		vec4 proximity_view_pos = uInvProjectionMatrix * ndc;
		proximity_view_pos.xyz /= proximity_view_pos.w;
		value *= clamp(1.0 - smoothstep(proximity_view_pos.z + proximity_fade_distance, proximity_view_pos.z, (-vViewPosition).z), 0.0, 1.0);
	}
	
	float r_edge = mix(1.0, edge_position + 0.01, edge_hardness);
	value = smoothstep(edge_position, r_edge, value);
	
	vec3 color = mix(primary_color, secondary_color, pow(vColor.r, color_curve));
	
	ALBEDO = color * emission * (1.0 - vColor.r);
	
	ALPHA = value;
	


    gl_FragColor = vec4(ALBEDO + EMISSION, clamp(ALPHA, 0.0, 1.0));
}
