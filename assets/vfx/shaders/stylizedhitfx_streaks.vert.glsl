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
uniform float streaks1_count;
uniform float streaks2_count;
uniform float streaks_fade;
uniform float streaks_thickness;
uniform float center_radius;
uniform float fade_radius;
uniform bool proximity_fade;
uniform float proximity_fade_distance;
uniform sampler2D uDepthTexture; // Original: depth_texture (Godot depth_texture)
uniform bool billboard;

// --- Included from util/blend_util.gdshaderinc ---
float overlay(float base, float blend){
	float limit = step(0.5, base);
	return mix(2.0 * base * blend, 1.0 - 2.0 * (1.0 - base) * (1.0 - blend), limit);
}

// --- End include ---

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
