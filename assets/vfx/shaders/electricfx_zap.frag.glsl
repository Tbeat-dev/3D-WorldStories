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
uniform sampler2D noise_texture;
uniform vec2 noise_scale;
uniform float noise_strength;
uniform float frequency;
uniform float amplitude;
uniform int zap_shape;

float sample_wave(float y, float freq, float offset) {
	float wave = abs(fract(y * freq + offset) * 2.0 - 1.0) - 0.5;
	if (zap_shape == 1){
		return wave;
	} else if (zap_shape == 2) {
		return wave * wave * wave * 6.0;
	} else {
		return wave * wave * wave * wave * wave * 30.0;
	}
}

float sample_noise(vec2 uv) {
	return texture(noise_texture, uv * noise_scale).r;
}

void main() {
    vec3 ALBEDO = vec3(1.0);
    float ALPHA = 1.0;
    vec3 EMISSION = vec3(0.0);


	float fresnel = pow(dot(vViewDir, vNormal), 2.0);
	
	float noise = sample_noise(vec2(vUv.x, vUv.y * 2.0));
	
	float alpha = step(1.0 - vColor.a, noise);
	
	alpha = clamp(alpha * (vUv.y * 4.0), 0.0, 1.0);
	
	float value = step(0.5, fresnel);
	
	vec3 color = mix(secondary_color, primary_color, value);
	
	ALBEDO = color * 3.0;
	
	ALPHA = alpha;


    gl_FragColor = vec4(ALBEDO + EMISSION, clamp(ALPHA, 0.0, 1.0));
}
