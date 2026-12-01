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
uniform float streaks_frequency;
uniform float edge_hardness;
uniform float edge_position;



void main() {
    vec3 ALBEDO = vec3(1.0);
    float ALPHA = 1.0;
    vec3 EMISSION = vec3(0.0);


	float y = vUv.y * 1.0;
	
	float wave1 = (sin(vUv.x * TAU * streaks_frequency + uTime) * 0.5 + 0.5) * 2.0;
	float wave2 = (sin(vUv.x * TAU * (streaks_frequency + 1.0) - uTime) * 0.5 + 0.5) * 2.0;;
	float wave3 = sin(vUv.x * TAU * (streaks_frequency * 8.0) + uTime) * 0.5 + 0.5;;
	
	float wave = wave1 + wave2 + wave3;
	
	float value = clamp(y - wave * 0.1, 0.0, 1.0);
	value = min(value, y);
	
	float edge_pos = pow(edge_position, 3.0);
	
	value = clamp((value - edge_pos) / (1.0 - edge_pos), 0.0, 1.0);
	float alpha = smoothstep(0.009 * edge_hardness, 1.0 - 0.99 * edge_hardness, value);
	
	ALBEDO = primary_color * emission * 2.0;
	ALPHA = alpha * vColor.a;


    gl_FragColor = vec4(ALBEDO + EMISSION, clamp(ALPHA, 0.0, 1.0));
}
