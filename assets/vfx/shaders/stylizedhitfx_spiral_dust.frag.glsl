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
uniform float streak_count;
uniform float streak_twist;
uniform float streak_exponent;
uniform float streak_scroll;
uniform sampler2D noise_texture;
uniform float noise_scroll;
uniform float noise_twist;
uniform vec2 spiral_noise_scale;
uniform float edge_hardness;
uniform float edge_position;
uniform bool proximity_fade;
uniform float proximity_fade_distance;
uniform sampler2D uDepthTexture; // Original: depth_texture (Godot depth_texture)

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

	vec2 centered_uv = vUv * 2.0 - 1.0;
	float angle = (atan(centered_uv.x, centered_uv.y));
	float radius = clamp(length(centered_uv),0.0, 1.0);
	
	vec2 noise_uv = vec2((angle + radius * noise_twist) / TAU, radius - uTime * noise_scroll);
	float noise = texture2D(noise_texture, noise_uv * spiral_noise_scale).r;
	
	float spiral = abs(sin((angle * (streak_count * 0.5) + float(id)) + (radius * streak_twist) - uTime * streak_scroll));
	spiral = pow(spiral, streak_exponent);
	
	float factor = alpha_as_factor ? vColor.a : grow_factor;
	
	float mask = 1.0 - spiral;
	mask = radius + mask * 0.05;
	mask = max(pow(1.0 - abs(mask * 2.0 - factor * 3.0), 1.0), 0.0) * (1.0 - mask);
	mask = clamp(pow(mask, 0.5), 0.0, 1.0);
	
	noise *= mask;
	
	noise *= spiral;
	noise = pow(noise, 4.0) * 10.0;
	
	float l_edge = mix(0.0, edge_position, edge_hardness);
	float r_edge = mix(1.0, edge_position + 0.01, edge_hardness);
	noise = smoothstep(l_edge,r_edge,noise);
	
	ALPHA = sqrt(noise) * vColor.a;
	
	ALBEDO = mix(secondary_color, primary_color, noise) * vColor.rgb * emission * emission_mult;
	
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
