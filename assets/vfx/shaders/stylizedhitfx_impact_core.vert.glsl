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
uniform float grow_factor;
uniform float streak_amount;
uniform float clearance;
uniform float variance_amplitude;
uniform float variance_strength;
uniform float edge_hardness;
uniform float edge_position;
uniform bool proximity_fade;
uniform float proximity_fade_distance;
uniform sampler2D uDepthTexture; // Original: depth_texture (Godot depth_texture)
uniform bool billboard;



void main() {
    vUv = uv;
    vNormal = normalize(normalMatrix * normal);
    #ifdef USE_COLOR
    vColor = vec4(color, 1.0);
    #else
    vColor = vec4(1.0);
    #endif

    vec3 transformed = position;

	if(billboard){
		// Billboard matrix applied below
		
	}


    vec4 mvPosition = modelViewMatrix * vec4(transformed, 1.0);
    vViewPosition = -mvPosition.xyz;
    vViewDir = normalize(vViewPosition);
    gl_Position = projectionMatrix * mvPosition;
}
