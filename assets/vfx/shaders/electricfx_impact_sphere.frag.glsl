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
uniform float emission;
uniform sampler2D noise_texture;
uniform vec2 noise_scale;
uniform float edge_hardness;



void main() {
    vec3 ALBEDO = vec3(1.0);
    float ALPHA = 1.0;
    vec3 EMISSION = vec3(0.0);


	float noise = texture2D(noise_texture, vUv * noise_scale).r;
	float alpha = noise;
	alpha = smoothstep(1.0 - vColor.a, 1.0, alpha);
	alpha = smoothstep(0.5 * edge_hardness, 1.0 - 0.5 * edge_hardness, alpha);
	
	ALBEDO = primary_color * emission;
	
	ALPHA = alpha;


    gl_FragColor = vec4(ALBEDO + EMISSION, clamp(ALPHA, 0.0, 1.0));
}
