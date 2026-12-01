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
uniform float emission;
uniform sampler2D noise_texture;
uniform vec2 noise_scale;
uniform vec2 noise_scroll;
uniform float noise_shape;
uniform float noise_twist;

float sample_noise(vec2 uv){
	vec2 noise_uv = uv * noise_scale + noise_scroll * uTime;
	noise_uv.x += noise_uv.y * noise_twist;
	float noise = texture(noise_texture, noise_uv).r;
	return noise;
}

void main() {
    vec3 ALBEDO = vec3(1.0);
    float ALPHA = 1.0;
    vec3 EMISSION = vec3(0.0);


	float value = sample_noise(vUv);
	
	float alpha = clamp((value) - effect_decay, 0.0, 1.0);
	
	float color_value = max(value - effect_decay, 0.0);
	vec3 color = mix(secondary_color, primary_color, color_value);
	
	ALBEDO = color * emission;
	ALPHA = alpha;
	ALPHA_SCISSOR_THRESHOLD = 0.001;


    gl_FragColor = vec4(ALBEDO + EMISSION, clamp(ALPHA, 0.0, 1.0));
}
