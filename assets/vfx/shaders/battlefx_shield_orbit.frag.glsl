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
uniform float noise_twist;
uniform float noise_shape;
uniform float edge_position;
uniform float edge_hardness;
uniform float proximity_fade_distance;
uniform sampler2D uDepthTexture; // Original: depth_texture (Godot depth_texture)
uniform float rotation_frequency;
uniform float rotation_amount;

vec2 rotate(vec2 pos, float angle)
{
	mat2 rotation = mat2(vec2(sin(angle), -cos(angle)),
						vec2(cos(angle), sin(angle)));
	
	pos = pos * rotation;
	return pos;
}

void main() {
    vec3 ALBEDO = vec3(1.0);
    float ALPHA = 1.0;
    vec3 EMISSION = vec3(0.0);

// NOTE: Original shader uses Godot depth_texture (soft particle / proximity fade).
// Bind a WebGLRenderTarget depthTexture to uDepthTexture or leave uHasDepth=false.

	float mask = smoothstep(0.0, 0.6, abs(vUv.y * 2.0 - 1.0));
	
	vec2 noise_uv = vUv * noise_scale;
	noise_uv += noise_scroll * uTime;
	noise_uv.x = noise_uv.x + noise_uv.y * noise_twist;
	float noise = texture2D(noise_texture, noise_uv * 2.0).r;
	
	float value = noise - mask;
	
	
	value = smoothstep(0.0, 0.8, value);
	value = max(value - edge_position, 0.0);
	
	vec3 color = mix(secondary_color, primary_color, value);
	color = FRONT_FACING ? color : mix(tertiary_color, secondary_color, value);
	
	ALBEDO = color * emission;
	
	float alpha = clamp(value / (1.0 - edge_hardness), 0.0, 1.0);
	alpha = max(alpha - effect_decay, 0.0);
	
	// Proximity Fade: Enabled
	float proximity_depth_tex = texture2D(uDepthTexture, (gl_FragCoord.xy / max(uResolution, vec2(1.0))), 0.0).r;
	vec4 ndc = false ? vec4(vec3((gl_FragCoord.xy / max(uResolution, vec2(1.0))), proximity_depth_tex) * 2.0 - 1.0, 1.0) : vec4((gl_FragCoord.xy / max(uResolution, vec2(1.0))) * 2.0 - 1.0, proximity_depth_tex, 1.0);
	vec4 proximity_view_pos = uInvProjectionMatrix * ndc;
	proximity_view_pos.xyz /= proximity_view_pos.w;
	alpha *= clamp(1.0 - smoothstep(proximity_view_pos.z + proximity_fade_distance, proximity_view_pos.z, (-vViewPosition).z), 0.0, 1.0);
	
	ALPHA = alpha;


    gl_FragColor = vec4(ALBEDO + EMISSION, clamp(ALPHA, 0.0, 1.0));
}
