// Auto-converted from Godot 4 Spatial Shader for Three.js ShaderMaterial
#define PI 3.14159265359
#define TAU 6.28318530718

uniform float uTime;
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
    vUv = uv;
    vNormal = normalize(normalMatrix * normal);
    #ifdef USE_COLOR
    vColor = vec4(color, 1.0);
    #else
    vColor = vec4(1.0);
    #endif

    vec3 transformed = position;

	float wave1 = sin(vUv.y * TAU * 5.0);
	float wave2 = sin(vUv.x * TAU * 5.0);
	
	float wave = wave1 + wave2;
	
	float mask = pow(vUv.y, 0.5);
	
	transformed += vNormal * wave * 0.05 * mask * shard_bumpyness;
	transformed.xz = transformed.xz * mix(1.0, mask, shard_sharpness);
	


    vec4 mvPosition = modelViewMatrix * vec4(transformed, 1.0);
    vViewPosition = -mvPosition.xyz;
    vViewDir = normalize(vViewPosition);
    gl_Position = projectionMatrix * mvPosition;
}
