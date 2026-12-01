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
uniform sampler2D noise_texture;
uniform vec2 noise_scale;
uniform float noise_strength;
uniform float frequency;
uniform float amplitude;
uniform int zap_shape;

float sample_wave(float y, float freq, float offset) {
	float wave = abs(fract(y * freq + offset) * 2.0 - 1.0) - 0.5;
	if (zap_shape == 1){
		return wave;
	} else if (zap_shape == 2) {
		return wave * wave * wave * 6.0;
	} else {
		return wave * wave * wave * wave * wave * 30.0;
	}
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

	float y = (modelMatrix * vec4(transformed, 1.0)).y;
	
	float motion = uTime * 0.1;
	
	float rand = vColor.r;
	
	float wave1 = sample_wave(y, frequency, 0.0 + motion + rand);
	float wave2 = sample_wave(y, frequency * 1.5, PI - motion - rand);
	float wave3 = sample_wave(y, frequency, -PI + motion + rand);
	float wave4 = sample_wave(y, frequency * 1.5, -TAU - motion - rand);
	
	vec2 offset = vec2(wave1 + wave2, wave3 + wave4);
	
	float mask = pow(1.0 - (vUv.y * 2.0), 0.5);
	
	transformed.xz += offset * amplitude * mask * (1.0 + (1.0 - vColor.a));
	
	float detail = sample_noise(vec2(vUv.x, y)) * noise_strength * mask;
	
	transformed.xz += vNormal.xz * detail * offset;


    vec4 mvPosition = modelViewMatrix * vec4(transformed, 1.0);
    vViewPosition = -mvPosition.xyz;
    vViewDir = normalize(vViewPosition);
    gl_Position = projectionMatrix * mvPosition;
}
