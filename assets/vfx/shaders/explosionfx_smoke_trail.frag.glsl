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

uniform vec3 tertiary_color;
uniform sampler2D noise_texture;



void main() {
    vec3 ALBEDO = vec3(1.0);
    float ALPHA = 1.0;
    vec3 EMISSION = vec3(0.0);


	float rand = vColor.r;
	float radius = length(vUv * 2.0 - 1.0);
	float noise = texture2D(noise_texture, vUv * 0.5 + rand).r;
	
	float value = noise - (1.0 - vColor.a);
	value -= pow(radius, 4.0);
	
	float alpha = clamp(value, 0.0, 1.0);
	
	ALBEDO = tertiary_color;
	
	ALPHA = alpha;
	ALPHA_SCISSOR_THRESHOLD = 0.1;


    gl_FragColor = vec4(ALBEDO + EMISSION, clamp(ALPHA, 0.0, 1.0));
}
