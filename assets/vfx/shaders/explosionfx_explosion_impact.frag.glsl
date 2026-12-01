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
uniform float effect_decay;
uniform vec2 noise_scale;
uniform vec2 noise_scroll;
uniform float noise_shape;
uniform float streak_amount;
uniform sampler2D noise_texture;



void main() {
    vec3 ALBEDO = vec3(1.0);
    float ALPHA = 1.0;
    vec3 EMISSION = vec3(0.0);


	vec2 noise_uv = vUv * vec2(2.0, 2.0) * noise_scale + uTime * noise_scroll;
	float noise = texture2D(noise_texture, noise_uv).r;
	noise = pow(noise, noise_shape);
	
	
	float wave = sin(vUv.x * TAU * streak_amount);
	
	float decay = 1.0 - vColor.a;
	float mask = sin(vUv.y * 2.0 * PI);
	float y = vUv.y * 4.0 - 1.0;
	
	float shape = 1.0 - abs((y - ((1.0 - decay) - 0.25)) + wave * 0.25 * decay);
	shape = (shape - 0.75) / 0.25;
	
	float value = shape;
	value -= (2.0 - noise) * (0.2 + pow(decay, 2.0) * 0.8);
	
	ALPHA = max(value, 0.0);
	ALPHA_SCISSOR_THRESHOLD = 0.2;
	
	ALBEDO = primary_color * emission;


    gl_FragColor = vec4(ALBEDO + EMISSION, clamp(ALPHA, 0.0, 1.0));
}
