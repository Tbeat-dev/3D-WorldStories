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
uniform float emission;
uniform float color_curve;
uniform sampler2D noise_texture;
uniform vec2 noise_scale;
uniform vec2 noise_scroll;
uniform float shape_curve;
uniform float grow_amount;
uniform float edge_hardness;
uniform float edge_position;



void main() {
    vec3 ALBEDO = vec3(1.0);
    float ALPHA = 1.0;
    vec3 EMISSION = vec3(0.0);


	vec2 scroll = uTime * noise_scroll;
	float noise = texture2D(noise_texture, vUv * noise_scale + scroll).r;
	noise = pow(noise, shape_curve);
	
	float fade_gradient = max(vUv.y * 4.0 - 3.0, 0.0);
	
	float wave = sin((fade_gradient + (grow_amount - 0.5) * 2.0) * PI);
	wave = max(wave * fade_gradient, 0.0);
	
	float value = noise * wave;
	value = smoothstep(0.2, 0.8, value);
	
	float mask = cos(vUv.x * TAU * 4.0) * 0.5 + 0.5;
	value *= mask;
	
	float glow = pow(max((vUv.y - 0.8) / 0.2, 0.0), 2.0);
	glow *= max(sin(grow_amount * PI * 1.5),0.0);
	
	vec3 color = mix(secondary_color, primary_color, pow(value, color_curve));
	color += primary_color * min(glow * 20.0, 1.0);
	
	ALBEDO = color * emission;
	
	float alpha = min(value + glow, 1.0);
	alpha = smoothstep(edge_hardness * edge_position, 1.01 - edge_hardness * (1.0 - edge_position), alpha);
	ALPHA = alpha;


    gl_FragColor = vec4(ALBEDO + EMISSION, clamp(ALPHA, 0.0, 1.0));
}
