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
uniform vec3 tertiary_color;
uniform float emission;
uniform float color_curve;
uniform sampler2D noise_texture;
uniform vec2 noise_scale;
uniform vec2 noise_scroll;
uniform float grow_amount;
uniform float edge_hardness;
uniform float edge_position;
uniform sampler2D gradient_texture;

float overlay(float base, float blend){
	float limit = step(0.5, base);
	return mix(2.0 * base * blend, 1.0 - 2.0 * (1.0 - base) * (1.0 - blend), limit);
}

vec2 to_polar(vec2 uv)
{
	vec2 dir = uv - 0.5;
	float radius = length(dir) * 2.0;
	float angle = atan(dir.y, dir.x) * 1.0/(3.1416 * 2.0);
	return vec2(radius, angle * 2.0);
}

void main() {
    vec3 ALBEDO = vec3(1.0);
    float ALPHA = 1.0;
    vec3 EMISSION = vec3(0.0);


	float gradient = texture2D(gradient_texture, vUv).r * grow_amount;
	gradient = max(pow(gradient, 8.0), 0.0);
	
	vec2 uv = vUv - 0.5;
	vec2 noise_uv = to_polar(vUv) - vec2(uTime * 0.2, 0.0);
	float noise = texture2D(noise_texture, noise_uv).r;
	gradient = mix(overlay(gradient, noise), gradient, 0.5);
	float value = mix(gradient, floor(gradient * 3.0) / 3.0, edge_hardness);
	
	vec3 color = mix(secondary_color, primary_color, pow(value, color_curve));
	
	ALBEDO = color * emission;
	
	float alpha = smoothstep(edge_hardness * edge_position, 1.01 - edge_hardness * (1.0 - edge_position), gradient);
	ALPHA = alpha;


    gl_FragColor = vec4(ALBEDO + EMISSION, clamp(ALPHA, 0.0, 1.0));
}
