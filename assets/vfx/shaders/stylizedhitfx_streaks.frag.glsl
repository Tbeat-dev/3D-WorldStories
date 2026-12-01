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
uniform float emission_mult;
uniform float streaks1_count;
uniform float streaks2_count;
uniform float streaks_fade;
uniform float streaks_thickness;
uniform float center_radius;
uniform float fade_radius;
uniform bool proximity_fade;
uniform float proximity_fade_distance;
uniform sampler2D uDepthTexture; // Original: depth_texture (Godot depth_texture)
uniform bool billboard;

// --- Included from util/blend_util.gdshaderinc ---
float overlay(float base, float blend){
	float limit = step(0.5, base);
	return mix(2.0 * base * blend, 1.0 - 2.0 * (1.0 - base) * (1.0 - blend), limit);
}

// --- End include ---

void main() {
    vec3 ALBEDO = vec3(1.0);
    float ALPHA = 1.0;
    vec3 EMISSION = vec3(0.0);

// NOTE: Original shader uses Godot depth_texture (soft particle / proximity fade).
// Bind a WebGLRenderTarget depthTexture to uDepthTexture or leave uHasDepth=false.

	vec2 centered_uv = vUv - 0.5;
	float angle = (atan(centered_uv.x, centered_uv.y));
	float radius = length(centered_uv) * 2.0;
	
	float view_offset = (vNormal.x) * 0.5 + 0.5;
	
	if(vNormal.z > 0.0) {
		view_offset = 1.0 - view_offset;
	}
	
	view_offset *= TAU;
	
	float streaks1 = sin((angle) * streaks1_count + view_offset + uTime);
	float streaks2 = sin((angle) * streaks2_count - view_offset - uTime);
	
	float value = overlay(streaks1, streaks2);
	
	value -= (1.0 - radius) * streaks_fade;
	value *= 1.0 - (radius - value * streaks_thickness);
	
	float mask = max(1.0 - radius, 0.0);
	value *= mask;
	value = min(value, mask);
	
	value = smoothstep(0.1, 1.0, value);
	value *= pow(clamp((radius - center_radius) / (fade_radius - center_radius), 0.0, 1.0), 4.0);
	
	ALBEDO = mix(secondary_color, primary_color, value) * vColor.rgb * emission * emission_mult;
	
	ALPHA = value * vColor.a;
	
	// Proximity Fade
	if(proximity_fade){
		float proximity_depth_tex = texture2D(uDepthTexture, (gl_FragCoord.xy / max(uResolution, vec2(1.0))), 0.0).r;
		vec4 ndc = false ? vec4(vec3((gl_FragCoord.xy / max(uResolution, vec2(1.0))), proximity_depth_tex) * 2.0 - 1.0, 1.0) : vec4((gl_FragCoord.xy / max(uResolution, vec2(1.0))) * 2.0 - 1.0, proximity_depth_tex, 1.0);
		vec4 proximity_view_pos = uInvProjectionMatrix * ndc;
		proximity_view_pos.xyz /= proximity_view_pos.w;
		ALPHA *= clamp(1.0 - smoothstep(proximity_view_pos.z + proximity_fade_distance, proximity_view_pos.z, (-vViewPosition).z), 0.0, 1.0);
	}


    gl_FragColor = vec4(ALBEDO + EMISSION, clamp(ALPHA, 0.0, 1.0));
}
