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
uniform sampler2D noise_texture;
uniform vec2 noise_scale;
uniform float frequency;
uniform float amplitude;
uniform float edge_hardness;
uniform float edge_position;

float sample_wave(float y, float freq, float offset) {
	float wave = abs(fract(y * freq + offset) * 2.0 - 1.0) - 0.5;
	return wave;
}

float sample_noise(vec2 uv) {
	return texture(noise_texture, uv * noise_scale).r;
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

	float mask = 1.0 - abs(vUv.y * 4.0 - 1.0);
	
	float motion = uTime * 0.1;
	
	float rand = vColor.r;
	
	float wave1 = sample_wave(vUv.y * 2.0, frequency, 0.0 + motion + rand);
	float wave2 = sample_wave(vUv.y * 2.0, frequency, PI  + motion - rand);
	
	vec2 wave = vec2(wave1, wave2);
	
	transformed.xz *= mask;
	
	transformed.xz += wave * amplitude;


    vec4 mvPosition = modelViewMatrix * vec4(transformed, 1.0);
    vViewPosition = -mvPosition.xyz;
    vViewDir = normalize(vViewPosition);
    gl_Position = projectionMatrix * mvPosition;
}
