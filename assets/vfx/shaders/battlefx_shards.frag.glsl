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

uniform float effect_decay;
uniform vec3 primary_color;
uniform vec3 secondary_color;
uniform vec3 tertiary_color;
uniform float emission;
uniform bool use_tertiary;
uniform sampler2D noise_texture;
uniform vec2 noise_scale;
uniform float noise_twist;
uniform float noise_shape;
uniform float shard_bumpyness;
uniform float shard_sharpness;



void main() {
    vec3 ALBEDO = vec3(1.0);
    float ALPHA = 1.0;
    vec3 EMISSION = vec3(0.0);


	float rand_coord = vColor.r;
	float rand_value = vColor.g;
	
	vec2 noise_uv = vUv * noise_scale;
	noise_uv.x = noise_uv.x + noise_uv.y * noise_twist;
	float noise = texture2D(noise_texture, noise_uv + rand_coord).r;
	
	noise = pow(noise, noise_shape);
	
	float mask = sin(vUv.y * PI);
	
	float value = 1.0 - (1.0 - noise) * smoothstep(0.4, 1.0, mask);
	value = pow(value, 2.0);
	
	vec3 sec_color = rand_value < 0.5 ? secondary_color : tertiary_color;
	vec3 color = mix(secondary_color, primary_color, value);
	
	float alpha = clamp((noise - effect_decay * 2.0 + 1.0) - ((1.0 - vColor.a)) * 2.0, 0.0, 1.0);
	
	ALBEDO = color * emission;
	
	ALPHA = alpha;
	ALPHA_SCISSOR_THRESHOLD = 0.5;


    gl_FragColor = vec4(ALBEDO + EMISSION, clamp(ALPHA, 0.0, 1.0));
}
