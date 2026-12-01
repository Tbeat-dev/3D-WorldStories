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
uniform vec3 tertiary_color;
uniform float emission;
uniform sampler2D noise_texture;
uniform vec2 noise_scale;
uniform vec2 noise_scroll;
uniform float tail_length;
uniform float grow_amount;
uniform float edge_hardness;
uniform float edge_position;



void main() {
    vec3 ALBEDO = vec3(1.0);
    float ALPHA = 1.0;
    vec3 EMISSION = vec3(0.0);


	float noise = texture2D(noise_texture, vUv + (uTime * noise_scroll)).r;
	
	float value = noise;
	value -= (1.0 - vUv.y) * (1.0 + (1.0 - tail_length));
	value *= grow_amount;
	value = max(value, 0.0);
	value = smoothstep(0.0, 0.5, value);
	
	
	ALBEDO = mix(secondary_color, primary_color, value);
	
	float alpha = smoothstep(edge_hardness * edge_position, 1.01 - edge_hardness * (1.0 - edge_position), value);
	ALPHA = alpha;


    gl_FragColor = vec4(ALBEDO + EMISSION, clamp(ALPHA, 0.0, 1.0));
}
