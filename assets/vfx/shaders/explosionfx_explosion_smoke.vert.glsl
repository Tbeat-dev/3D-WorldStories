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
uniform bool is_particle;
uniform vec3 primary_color;
uniform vec3 secondary_color;
uniform vec3 tertiary_color;
uniform float emission;
uniform sampler2D smoke_texture;
uniform vec2 noise_scale;
uniform vec2 extra_scale;
uniform vec2 noise_scroll;
uniform bool use_stepped_shading;
uniform float shadow_steps;
uniform float displacement_amount;
uniform float pole_displacement_amount;
uniform sampler2D normal_texture;

void light() {
	float ndotl = max(dot(vNormal, LIGHT), 0.0);
	float light = ndotl * ATTENUATION;
	if(use_stepped_shading){
		light = floor(light * shadow_steps) / (shadow_steps - 1.0);
	}
	
	DIFFUSE_LIGHT += (LIGHT_COLOR) * light;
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

	float rand = vColor.r;
	vec2 noise_uv = (vUv + rand + noise_scroll * uTime) * noise_scale;
	float noise = texture(smoke_texture, noise_uv).r;
	
	float mask = sin(vUv.y * PI);
	
	transformed += vNormal * noise * displacement_amount * mask;
	transformed += (vNormal * pow(mask - 1.0, 3.0)) * pole_displacement_amount;


    vec4 mvPosition = modelViewMatrix * vec4(transformed, 1.0);
    vViewPosition = -mvPosition.xyz;
    vViewDir = normalize(vViewPosition);
    gl_Position = projectionMatrix * mvPosition;
}
