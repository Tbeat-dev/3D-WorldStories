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
uniform float pinch_amount;
uniform bool alpha_as_factor;
uniform float animation_factor;
uniform sampler2D noise_texture;
uniform vec2 noise_scale;
uniform float edge_hardness;
uniform bool proximity_fade;
uniform float proximity_fade_distance;
uniform sampler2D uDepthTexture; // Original: depth_texture (Godot depth_texture)

varying flat int id;

void main() {
    vec3 ALBEDO = vec3(1.0);
    float ALPHA = 1.0;
    vec3 EMISSION = vec3(0.0);

// NOTE: Original shader uses Godot depth_texture (soft particle / proximity fade).
// Bind a WebGLRenderTarget depthTexture to uDepthTexture or leave uHasDepth=false.

	float factor = alpha_as_factor ? vColor.a : animation_factor;
	
	vec2 scaled_uv = (1.0 - vUv - vec2(0.5, 0.0)) * vec2(2.0, 1.0);
	float r = length(scaled_uv);
	float gradient = pow(1.0 - vUv.y, 0.5) * 2.0;
	r /= (1.0 - pinch_amount) + gradient * pinch_amount;
	
	float id_offset = float(id) / PI;
	
	vec2 noise_uv = (vUv + vec2(0.0, factor * 1.0) + id_offset) * noise_scale;
	float noise = texture2D(noise_texture, noise_uv).r;
	
	float shape = (r - noise * 0.5) * 2.0;
	
	float wave_offset = (factor * 4.0) - 1.0;
	float value = 1.0 - abs(shape * 2.0 - wave_offset);
	float mask = clamp(1.0 - (shape * shape * shape), 0.0, 1.0) * gradient ;
	value *= mask;
	value *= pow(factor, 0.1);
	value *= min((vUv.y) * 8.0, 1.0);
	
	float l_edge = mix(0.0, 0.2 - 0.01, edge_hardness);
	float r_edge = mix(1.0, 0.2, edge_hardness);
	value = smoothstep(l_edge,r_edge,value);
	
	ALBEDO = (mix(secondary_color, primary_color, value) * vColor.rgb) * emission * emission_mult;
	ALPHA = value;
	
	if(proximity_fade){
		float proximity_depth_tex = texture2D(uDepthTexture, (gl_FragCoord.xy / max(uResolution, vec2(1.0))), 0.0).r;
		vec4 ndc = false ? vec4(vec3((gl_FragCoord.xy / max(uResolution, vec2(1.0))), proximity_depth_tex) * 2.0 - 1.0, 1.0) : vec4((gl_FragCoord.xy / max(uResolution, vec2(1.0))) * 2.0 - 1.0, proximity_depth_tex, 1.0);
		vec4 proximity_view_pos = uInvProjectionMatrix * ndc;
		proximity_view_pos.xyz /= proximity_view_pos.w;
		ALPHA *= clamp(1.0 - smoothstep(proximity_view_pos.z + proximity_fade_distance, proximity_view_pos.z, (-vViewPosition).z), 0.0, 1.0);
	}


    gl_FragColor = vec4(ALBEDO + EMISSION, clamp(ALPHA, 0.0, 1.0));
}
