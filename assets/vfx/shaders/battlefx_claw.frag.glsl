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
uniform float claw_factor;

float sample_mask(vec2 uv) {
	float mask = -sin(uv.x * TAU);
	
	float factor = 1.0 - max((uv.x - 0.5) / 0.5 + (claw_factor * 2.0 - 1.0), 0.0);
	factor = 1.0 - abs(factor * 2.0 - 1.0);
	
	mask *= factor;
	
	return clamp(mask, 0.0, 1.0);
}

void main() {
    vec3 ALBEDO = vec3(1.0);
    float ALPHA = 1.0;
    vec3 EMISSION = vec3(0.0);


	float mask = sample_mask(vUv);
	
	vec3 color = mix(primary_color, secondary_color, (vUv.x - 0.5) * 2.0);
	
	ALBEDO = color * emission;
	
	ALPHA = step(0.01, mask);
	ALPHA_SCISSOR_THRESHOLD = 0.5;


    gl_FragColor = vec4(ALBEDO + EMISSION, clamp(ALPHA, 0.0, 1.0));
}
