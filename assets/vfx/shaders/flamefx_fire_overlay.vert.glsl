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
uniform float color_curve;
uniform sampler2D noise_texture;
uniform vec2 noise_scale;
uniform vec2 noise_scroll;
uniform float edge_bottom;
uniform float edge_top;
uniform float wobble_amount;
uniform float wobble_frequency;
uniform float wobble_scroll;
uniform float grow_offset;
uniform float offset_animation;
uniform float effect_amount;
uniform float speed_scale;

//uniform float flame_density;




varying vec3 world_pos;
varying vec3 world_normal;

float sample_wobble(float gradient) {
	return sin(gradient * wobble_frequency - (uTime * wobble_scroll * speed_scale));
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

	transformed += vNormal * grow_offset;
	
	world_pos = (modelMatrix * vec4(transformed, 1.0)).xyz;
	world_normal = (MODEL_NORMAL_MATRIX * vNormal).xyz;
	
	transformed += vNormal * (sample_wobble(world_pos.y) * 0.5 + 0.5) * offset_animation;


    vec4 mvPosition = modelViewMatrix * vec4(transformed, 1.0);
    vViewPosition = -mvPosition.xyz;
    vViewDir = normalize(vViewPosition);
    gl_Position = projectionMatrix * mvPosition;
}
