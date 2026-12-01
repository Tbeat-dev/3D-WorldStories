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
uniform float exponent;



void main() {
    vec3 ALBEDO = vec3(1.0);
    float ALPHA = 1.0;
    vec3 EMISSION = vec3(0.0);


	float fresnel = clamp(pow(dot(vViewDir, vNormal), exponent), 0.0, 1.0);
	
	vec3 color = mix(secondary_color, primary_color, fresnel);
	
	ALBEDO = color * emission;
	
	ALPHA = fresnel * vColor.a;


    gl_FragColor = vec4(ALBEDO + EMISSION, clamp(ALPHA, 0.0, 1.0));
}
