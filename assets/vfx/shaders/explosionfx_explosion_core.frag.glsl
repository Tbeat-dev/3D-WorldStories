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
uniform vec2 noise_scroll;
uniform float noise_shape;



void main() {
    vec3 ALBEDO = vec3(1.0);
    float ALPHA = 1.0;
    vec3 EMISSION = vec3(0.0);


	float noise = texture2D(noise_texture, vUv * 2.0 * noise_scale + uTime * noise_scroll).r;
	noise = pow(noise, noise_shape);
	
	
	float alpha = clamp((noise + 1.0) - ((1.0 - vColor.a) * 2.0), 0.0, 1.0);
	
	ALBEDO = primary_color * 20.0;
	
	ALPHA = alpha;
	ALPHA_SCISSOR_THRESHOLD = 0.1;


    gl_FragColor = vec4(ALBEDO + EMISSION, clamp(ALPHA, 0.0, 1.0));
}
