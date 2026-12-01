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
uniform float noise_shape;



void main() {
    vec3 ALBEDO = vec3(1.0);
    float ALPHA = 1.0;
    vec3 EMISSION = vec3(0.0);


	float decay = 1.0 - vColor.a;
	
	float mask = 1.0 - abs(vUv.y * 4.0 - 1.0);
	
	vec2 noise_uv = (vUv * vec2(2.0, 1.0) * noise_scale) + noise_scroll * uTime;
	float noise = texture2D(noise_texture, noise_uv).r;
	noise = pow(noise, noise_shape);
	
	float value = mask - (1.0 - noise);
	value = max(value - decay, 0.0);
	
	vec3 color = mix(secondary_color, primary_color, value);
	color = FRONT_FACING ? primary_color : secondary_color;
	
	ALBEDO = color * emission;
	
	ALPHA = value;
	ALPHA_SCISSOR_THRESHOLD = 0.2;


    gl_FragColor = vec4(ALBEDO + EMISSION, clamp(ALPHA, 0.0, 1.0));
}
