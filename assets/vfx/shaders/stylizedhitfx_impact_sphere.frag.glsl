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
uniform float animation_factor;
uniform sampler2D noise_texture;
uniform vec2 scroll;
uniform float edge_hardness;
uniform float edge_position;
uniform float noise_displacement;
uniform float displacement;

float sample_noise(vec2 uv){
	float pole_mask = max(uv.y, 1.0 - uv.y) * 2.0 - 1.0;
	pole_mask = 1.0 - pow(pole_mask, 8.0);
	float noise = min(texture(noise_texture, uv + (scroll * uTime)).r, 1.0) * pole_mask;
	return noise;
}

void main() {
    vec3 ALBEDO = vec3(1.0);
    float ALPHA = 1.0;
    vec3 EMISSION = vec3(0.0);


	float noise = sample_noise(vUv);
	
	float factor = alpha_as_factor ? vColor.a : max(animation_factor, 0.0);
	
	noise += (1.0 - factor) * 2.0 - 1.0;
	float value = clamp(noise, 0.0, 1.0);
	
	float l_edge = mix(0.0, edge_position, edge_hardness);
	float r_edge = mix(1.0, edge_position + 0.01, edge_hardness);
	value = smoothstep(l_edge,r_edge,value);
	
	
	ALPHA = value;
	PREMUL_ALPHA_FACTOR = value;
	
	vec3 color = mix(secondary_color, primary_color, value) * emission * emission_mult;
	
	if(!FRONT_FACING){
		color = secondary_color;
	}
	
	ALBEDO = color * emission;


    gl_FragColor = vec4(ALBEDO + EMISSION, clamp(ALPHA, 0.0, 1.0));
}
