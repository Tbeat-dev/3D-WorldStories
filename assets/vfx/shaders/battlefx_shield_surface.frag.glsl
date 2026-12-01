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
uniform bool double_noise;

float overlay(float base, float blend){
	float limit = step(0.5, base);
	return mix(2.0 * base * blend, 1.0 - 2.0 * (1.0 - base) * (1.0 - blend), limit);
}

vec2 sample_uv(vec2 uv){
	uv = uv * noise_scale + noise_scroll * uTime;
	uv.x = uv.x + uv.y * noise_twist;
	return uv;
}

float sample_noise(vec2 uv) {
	vec2 noise_uv = uv;
	float noise = texture(noise_texture, noise_uv).r;
	
	return noise;
}

void main() {
    vec3 ALBEDO = vec3(1.0);
    float ALPHA = 1.0;
    vec3 EMISSION = vec3(0.0);


	vec2 uv = sample_uv(vUv);
	
	float noise1 = sample_noise(uv);
	float noise = noise1;
	if(double_noise){
		float noise2 = sample_noise(uv * 2.0);
		noise = overlay(noise, noise2);
	}
	noise = pow(noise, noise_shape);
	
	float pass1 = pow(smoothstep(0.5, 1.0, noise), 1.0) * 0.5;
	float pass2 = pow(smoothstep(0.0, 0.5, noise), 1.5) * 0.5;
	
	float value = pass1 + pass2;
	
	float fresnel = pow(1.0 - dot(vViewDir, vNormal), 3.0);
	float wave = sin(sample_uv(vUv).x * TAU * 4.0 + uTime * 4.0) * 0.4 + 0.6;
	
	value *= wave;
	value = value + fresnel;
	
	float secondary_value = smoothstep(0.0, 0.2, value);
	float primary_value = smoothstep(0.0, 1.0, value);
	
	vec3 color = mix(tertiary_color, secondary_color, secondary_value);
	color = mix(color, primary_color, primary_value);
	
	ALBEDO = color * emission;
	
	float alpha = clamp((noise + 1.0) - (effect_decay) * 2.0, 0.0, 1.0);
	ALPHA = alpha;
	ALPHA_SCISSOR_THRESHOLD = 0.5;


    gl_FragColor = vec4(ALBEDO + EMISSION, clamp(ALPHA, 0.0, 1.0));
}
