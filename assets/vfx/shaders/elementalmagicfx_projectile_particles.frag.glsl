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
uniform sampler2D noise_texture;
uniform vec2 noise_scale;
uniform bool use_icon;
uniform sampler2D icon_texture;

varying flat int id;

float overlay(float base, float blend){
	float limit = step(0.5, base);
	return mix(2.0 * base * blend, 1.0 - 2.0 * (1.0 - base) * (1.0 - blend), limit);
}

void main() {
    vec3 ALBEDO = vec3(1.0);
    float ALPHA = 1.0;
    vec3 EMISSION = vec3(0.0);


	float value = 1.0;
	if(!use_icon){
		float id_offset = float(id) / TAU;
		
		float noise = texture2D(noise_texture, vUv * noise_scale * 0.3 + id_offset).r;
		float gradient = max(1.0 - length(vUv * 2.0 - 1.0), 0.0);
		
		value = overlay(gradient, noise) - (1.0 - vColor.a);
		
		value = smoothstep(0.6, 0.8, value);
	} else {
		vec4 icon = texture2D(icon_texture, vUv);
		
		value = icon.a * vColor.a;
	}
	
	vec3 color = mix(secondary_color, tertiary_color, vColor.r);
	
	ALBEDO = color * 2.0;
	ALPHA = value;


    gl_FragColor = vec4(ALBEDO + EMISSION, clamp(ALPHA, 0.0, 1.0));
}
