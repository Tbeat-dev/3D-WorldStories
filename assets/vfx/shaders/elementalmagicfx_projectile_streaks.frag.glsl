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
uniform float grow_amount;
uniform float streaks_width;
uniform float spiral_amount;
uniform float spiral_scale;
uniform int spiral_count;
uniform float spiral_speed;
uniform float spiral_noise;
uniform float edge_hardness;

float wobble(vec2 uv){
	float wobble = sin(uv.y * spiral_scale + (uv.x * TAU * float(spiral_count)) - uTime * spiral_speed);
	return wobble;
}

void main() {
    vec3 ALBEDO = vec3(1.0);
    float ALPHA = 1.0;
    vec3 EMISSION = vec3(0.0);


	float noise = texture2D(noise_texture, vUv * noise_scale).r;
	float spiral = wobble(vUv + noise * spiral_noise) * 0.5 + 0.5;
	float gradient = pow(vUv.y / 0.5, streaks_width);
	spiral = max(spiral - gradient, 0.0);
	
	spiral *= grow_amount;
	spiral = smoothstep(0.02 * edge_hardness, 0.1 * (1.0 - edge_hardness * 0.8) + 0.001, spiral);
	
	ALBEDO = primary_color * emission;
	ALPHA = spiral;


    gl_FragColor = vec4(ALBEDO + EMISSION, clamp(ALPHA, 0.0, 1.0));
}
