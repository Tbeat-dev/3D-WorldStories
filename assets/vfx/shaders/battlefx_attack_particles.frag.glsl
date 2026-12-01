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
uniform sampler2D noise_texture;
uniform vec2 noise_scale;
uniform vec2 noise_scroll;
uniform float noise_shape;
uniform bool align_noise;
uniform bool use_icon;
uniform sampler2D icon_texture;
uniform float edge_position;
uniform float edge_hardness;



void main() {
    vec3 ALBEDO = vec3(1.0);
    float ALPHA = 1.0;
    vec3 EMISSION = vec3(0.0);


	float value = 0.0;
	
	if(!use_icon){
		vec2 centered_uv = vUv * 2.0 - 1.0;
		
		float radius = length(centered_uv);
		
		vec2 scroll = align_noise ? uTime * vec2(noise_scroll.y, noise_scroll.x) : uTime * noise_scroll;
		vec2 scale = align_noise ? vec2(noise_scale.y, noise_scale.x) : noise_scale;
		
		vec2 noise_uv = vUv * 0.5 * scale + vColor.r;
		noise_uv += scroll * 0.5;
		float noise = texture2D(noise_texture, noise_uv).r;
		noise = pow(noise, noise_shape);
		
		value = max(noise - radius - (1.0 - vColor.a), 0.0);
		
	} else {
		vec4 icon = texture2D(icon_texture, vUv);
		
		value = icon.a * vColor.a;
	}
	
	value = max(value - edge_position, 0.0);
	
	vec3 color = mix(secondary_color, primary_color, value);
	color = mix(tertiary_color, color, vColor.a);
	
	ALBEDO = color;
	
	float alpha = clamp(value / (1.0 - edge_hardness), 0.0, 1.0);
	
	ALPHA = alpha;


    gl_FragColor = vec4(ALBEDO + EMISSION, clamp(ALPHA, 0.0, 1.0));
}
