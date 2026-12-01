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
uniform bool is_particle;
uniform vec3 primary_color;
uniform vec3 secondary_color;
uniform vec3 tertiary_color;
uniform float emission;
uniform sampler2D smoke_texture;
uniform vec2 noise_scale;
uniform vec2 extra_scale;
uniform vec2 noise_scroll;
uniform bool use_stepped_shading;
uniform float shadow_steps;
uniform float displacement_amount;
uniform float pole_displacement_amount;
uniform sampler2D normal_texture;

void light() {
	float ndotl = max(dot(vNormal, LIGHT), 0.0);
	float light = ndotl * ATTENUATION;
	if(use_stepped_shading){
		light = floor(light * shadow_steps) / (shadow_steps - 1.0);
	}
	
	DIFFUSE_LIGHT += (LIGHT_COLOR) * light;
}

void main() {
    vec3 ALBEDO = vec3(1.0);
    float ALPHA = 1.0;
    vec3 EMISSION = vec3(0.0);


	float rand = vColor.r;
	float decay = is_particle ? (1.0 - vColor.a * (1.0 - effect_decay)) : effect_decay;
	
	vec2 noise_uv = (vUv + rand + noise_scroll * uTime) * noise_scale * extra_scale;
	float noise = texture2D(smoke_texture, noise_uv).r;
	
	float noise_decay = clamp(decay * 2.0, 0.0, 1.0);
	float noise_value = 1.0 - noise;
	//noise_value = (noise_value) * (dot(vViewDir, vNormal));
	noise_value = max(noise_value - noise_decay, 0.0);
	noise_value = smoothstep(0.0, 0.5, noise_value);
	
	vec3 color = mix(tertiary_color, primary_color, noise_value);
	
	ALBEDO = color;
	EMISSION = ALBEDO * noise_value * emission;
	
	float alpha_decay = min(decay, 1.0);
	float alpha = clamp((1.0 + noise) - (alpha_decay * 2.0), 0.0, 1.0);
	
	ALPHA = alpha;
	ALPHA_SCISSOR_THRESHOLD = 0.5;
	
	vec3 normal_map = texture2D(normal_texture, noise_uv, 2.0).rgb;
	NORMAL_MAP = normal_map;
	SPECULAR = 0.0;


    gl_FragColor = vec4(ALBEDO + EMISSION, clamp(ALPHA, 0.0, 1.0));
}
