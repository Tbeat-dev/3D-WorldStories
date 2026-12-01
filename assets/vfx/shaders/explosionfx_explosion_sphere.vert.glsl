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
uniform float emission;
uniform sampler2D noise_texture;
uniform vec2 noise_scale;
uniform vec2 noise_scroll;
uniform float noise_shape;
uniform float noise_twist;

float sample_noise(vec2 uv){
	vec2 noise_uv = uv * noise_scale + noise_scroll * uTime;
	noise_uv.x += noise_uv.y * noise_twist;
	float noise = texture(noise_texture, noise_uv).r;
	return noise;
}

void main() {
    vUv = uv;
    vNormal = normalize(normalMatrix * normal);
    #ifdef USE_COLOR
    vColor = vec4(color, 1.0);
    #else
    vColor = vec4(1.0);
    #endif

    vec3 transformed = position;

	float value = sample_noise(vUv);
	float mask = sin(vUv.y * PI);
	
	transformed += vNormal * value * 0.4 * mask + (vNormal * effect_decay);


    vec4 mvPosition = modelViewMatrix * vec4(transformed, 1.0);
    vViewPosition = -mvPosition.xyz;
    vViewDir = normalize(vViewPosition);
    gl_Position = projectionMatrix * mvPosition;
}
