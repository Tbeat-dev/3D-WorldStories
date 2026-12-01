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
uniform vec2 noise_scroll;

float overlay(float base, float blend){
	float limit = step(0.5, base);
	return mix(2.0 * base * blend, 1.0 - 2.0 * (1.0 - base) * (1.0 - blend), limit);
}

void main() {
    vec3 ALBEDO = vec3(1.0);
    float ALPHA = 1.0;
    vec3 EMISSION = vec3(0.0);


	float decay = 1.0 - vColor.a;
	
	float noise = texture2D(noise_texture, vUv).r;
	
	float y = vUv.y * 2.0;
	
	float value = overlay(1.0 - y, noise);
	
	float alpha = max(value - decay, 0.0);
	
	ALPHA = alpha;
	ALPHA_SCISSOR_THRESHOLD = 0.2;
	
	float glow_value = smoothstep(0.0, 1.0, value);
	vec3 color = mix(secondary_color, primary_color, glow_value);
	
	ALBEDO = color * emission;


    gl_FragColor = vec4(ALBEDO + EMISSION, clamp(ALPHA, 0.0, 1.0));
}
