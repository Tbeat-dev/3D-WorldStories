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
uniform sampler2D noise_texture;
uniform vec2 noise_scale;
uniform float frequency;
uniform float amplitude;
uniform float edge_hardness;
uniform float edge_position;

float sample_wave(float y, float freq, float offset) {
	float wave = abs(fract(y * freq + offset) * 2.0 - 1.0) - 0.5;
	return wave;
}

float sample_noise(vec2 uv) {
	return texture(noise_texture, uv * noise_scale).r;
}

void main() {
    vec3 ALBEDO = vec3(1.0);
    float ALPHA = 1.0;
    vec3 EMISSION = vec3(0.0);


	float fresnel = pow(dot(vViewDir, vNormal), 2.0);
	
	float noise = sample_noise(vUv);
	noise -= 1.0 - vColor.a;
	noise *= fresnel;
	
	noise -= edge_position;
	float alpha = smoothstep(0.0, 1.0 * (1.0 - edge_hardness), noise);
	
	float value = mix(fresnel, step(0.6, fresnel), edge_hardness);
	
	vec3 color = mix(secondary_color, primary_color, value);
	
	ALBEDO = color * emission;
	ALPHA = alpha;


    gl_FragColor = vec4(ALBEDO + EMISSION, clamp(ALPHA, 0.0, 1.0));
}
