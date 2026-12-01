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
uniform float claw_factor;

float sample_mask(vec2 uv) {
	float mask = -sin(uv.x * TAU);
	
	float factor = 1.0 - max((uv.x - 0.5) / 0.5 + (claw_factor * 2.0 - 1.0), 0.0);
	factor = 1.0 - abs(factor * 2.0 - 1.0);
	
	mask *= factor;
	
	return clamp(mask, 0.0, 1.0);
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

	float mask = sample_mask(vUv);
	
	transformed -= vNormal * (1.0 - mask) * 0.1;


    vec4 mvPosition = modelViewMatrix * vec4(transformed, 1.0);
    vViewPosition = -mvPosition.xyz;
    vViewDir = normalize(vViewPosition);
    gl_Position = projectionMatrix * mvPosition;
}
