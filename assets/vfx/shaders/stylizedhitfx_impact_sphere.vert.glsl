// Auto-converted from Godot 4 Spatial Shader for Three.js ShaderMaterial
#define PI 3.14159265359
#define TAU 6.28318530718

uniform float uTime;
varying vec2 vUv;
varying vec3 vNormal;
varying vec4 vColor;
varying vec3 vViewPosition;
varying vec3 vViewDir;

uniform vec3 primary_color;
uniform vec3 secondary_color;
uniform float emission;
uniform float emission_mult;
uniform bool alpha_as_factor;
uniform float animation_factor;
uniform sampler2D noise_texture;
uniform vec2 scroll;
uniform float edge_hardness;
uniform float edge_position;
uniform float noise_displacement;
uniform float displacement;

float sample_noise(vec2 uv){
	float pole_mask = max(uv.y, 1.0 - uv.y) * 2.0 - 1.0;
	pole_mask = 1.0 - pow(pole_mask, 8.0);
	float noise = min(texture(noise_texture, uv + (scroll * uTime)).r, 1.0) * pole_mask;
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

	float factor = alpha_as_factor ? vColor.a : max(animation_factor, 0.0);
	transformed += (vNormal * sample_noise(vUv) * noise_displacement) * factor;
	transformed += vNormal * displacement * factor;


    vec4 mvPosition = modelViewMatrix * vec4(transformed, 1.0);
    vViewPosition = -mvPosition.xyz;
    vViewDir = normalize(vViewPosition);
    gl_Position = projectionMatrix * mvPosition;
}
