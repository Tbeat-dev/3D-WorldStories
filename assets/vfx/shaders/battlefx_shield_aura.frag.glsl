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
uniform float emission;
uniform sampler2D noise_texture;
uniform vec2 noise_scale;
uniform vec2 noise_scroll;
uniform float noise_twist;
uniform float proximity_fade_distance;
uniform sampler2D uDepthTexture; // Original: depth_texture (Godot depth_texture)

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

	vec2 centered_uv = vUv * 2.0 - 1.0;
	float radius = length(centered_uv);
	float angle = atan(centered_uv.x, centered_uv.y);
	
	float mask = max(1.0 - abs(radius * 2.0 - 1.0), 0.0);
	mask = pow(mask, 12.0);
	
	vec2 noise_uv = vec2(angle / PI, radius) + noise_scroll * uTime;
	float noise = texture2D(noise_texture, noise_uv).r;
	
	float value = overlay(mask, noise);
	value = max(value - effect_decay, 0.0);
	
	// Proximity Fade: Enabled
	float proximity_depth_tex = texture2D(uDepthTexture, (gl_FragCoord.xy / max(uResolution, vec2(1.0))), 0.0).r;
	vec4 ndc = false ? vec4(vec3((gl_FragCoord.xy / max(uResolution, vec2(1.0))), proximity_depth_tex) * 2.0 - 1.0, 1.0) : vec4((gl_FragCoord.xy / max(uResolution, vec2(1.0))) * 2.0 - 1.0, proximity_depth_tex, 1.0);
	vec4 proximity_view_pos = uInvProjectionMatrix * ndc;
	proximity_view_pos.xyz /= proximity_view_pos.w;
	value *= clamp(1.0 - smoothstep(proximity_view_pos.z + proximity_fade_distance, proximity_view_pos.z, (-vViewPosition).z), 0.0, 1.0);
	
	value = smoothstep(0.2, 0.4, value);
	
	vec3 color = mix(secondary_color, primary_color, value);
	
	ALBEDO = color * emission;
	
	ALPHA = value;
	


    gl_FragColor = vec4(ALBEDO + EMISSION, clamp(ALPHA, 0.0, 1.0));
}
