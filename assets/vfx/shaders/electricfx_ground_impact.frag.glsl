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
uniform float impact_frequency;
uniform float grow_amount;
uniform float edge_hardness;
uniform float edge_position;



void main() {
    vec3 ALBEDO = vec3(1.0);
    float ALPHA = 1.0;
    vec3 EMISSION = vec3(0.0);


	vec2 centered_uv = vUv * 2.0 - 1.0;
	float radius = length(centered_uv);
	float angle = atan(centered_uv.x, centered_uv.y);
	
	float wave1 = (sin(angle * impact_frequency + radius + vColor.r * PI) * 0.5 + 0.5) * 2.0;
	float wave2 = (sin(angle * impact_frequency * 1.76 - radius - vColor.r * 0.5) * 0.5 + 0.5) * 1.5;
	float wave3 = sin(angle * impact_frequency * PI + radius + vColor.r * PI) * 0.5 + 0.5;
	float wave4 = (sin(angle * (impact_frequency * 10.0 + 1.0) + radius - vColor.r * 0.5) * 0.5 + 0.5) * 0.2;
	
	float wave = (wave1 + wave2 + wave3 + wave4);
	
	float factor = vColor.a;
	factor = 1.0 - factor;
	
	float value = radius + wave * 0.1;
	value -= grow_amount - factor;
	value = max(1.0 - abs(value / factor), 0.0);
	
	value = clamp((value - edge_position) / (1.0 - edge_position), 0.0, 1.0);
	float alpha = smoothstep(0.1 * edge_hardness, 1.0 - 0.9 * edge_hardness, value);
	
	value = mix(value, floor(value * 4.0) / 3.0, edge_hardness);
	
	vec3 color = mix(secondary_color, primary_color, value);
	
	ALBEDO = color * 0.5 * ((1.0 + value * emission));
	ALPHA = alpha;


    gl_FragColor = vec4(ALBEDO + EMISSION, clamp(ALPHA, 0.0, 1.0));
}
