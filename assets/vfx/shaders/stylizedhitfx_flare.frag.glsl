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
uniform bool alpha_as_factor;
uniform float grow_factor;
uniform sampler2D flare_texture;
uniform float streaks_amount;
uniform float variance1_amplitude;
uniform float variance2_amplitude;
uniform float edge_hardness;
uniform float edge_position;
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






varying flat int id;

void main() {
    vec3 ALBEDO = vec3(1.0);
    float ALPHA = 1.0;
    vec3 EMISSION = vec3(0.0);

// NOTE: Original shader uses Godot depth_texture (soft particle / proximity fade).
// Bind a WebGLRenderTarget depthTexture to uDepthTexture or leave uHasDepth=false.

	float flare = texture2D(flare_texture, vUv).r;
	flare = pow(flare, 8.0) * 0.8;
	
	vec2 centered_uv = vUv - 0.5;
	float angle = (atan(centered_uv.x, centered_uv.y));
	
	float id_offset = float(id);
	
	float streaks = pow(cos((angle + id_offset) * streaks_amount) * 0.5 + 0.5, 16.0);
	float variance1 = sin((angle + id_offset) * variance1_amplitude) * 0.5 + 0.5;
	streaks *= variance1;
	
	float value = overlay(flare, streaks);
	value = max(value, flare*0.5);
	
	float variance2 = sin((angle + id_offset) * variance2_amplitude + id_offset) * 0.5 + 0.5;
	value *= (0.5 + variance2 * 0.5);
	
	float l_edge = mix(0.0, edge_position, edge_hardness);
	float r_edge = mix(1.0, edge_position + 0.01, edge_hardness);
	value = smoothstep(l_edge,r_edge,value);
	
	ALBEDO = (mix(secondary_color, primary_color, value) * vColor.rgb) * emission * vColor.a * emission_mult;
	
	ALPHA = value;
	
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
