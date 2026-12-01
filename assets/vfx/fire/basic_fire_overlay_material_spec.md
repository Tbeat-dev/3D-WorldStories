# basic_fire_overlay_material (`fire_002`)

- **Category**: `fire`
- **Source**: `assets/VFX/FlameFXFree/FlameFXFree/assets/BinbunVFX_Vol2/FlameFX/effects/overlay/basic_fire_overlay_material.tres` (Godot 4)
- **License**: CC0-1.0 (Binbun3D / BinbunVFX_Vol2)
- **Conversion Status**: `convertible`
- **Recommended Three.js Stack**: THREE.Mesh, THREE.ShaderMaterial
- **Blending Modes**: normal
- **Godot Depth Buffer (`depth_texture` / `SCREEN_UV`)**: `False`

## Components & Parameters
- **Particle Emitters**: 0
- **Shaders**: 1
  - `VFX/FlameFXFree/FlameFXFree/assets/BinbunVFX_Vol2/FlameFX/shader/fire_overlay.gdshader` -> `vfx/shaders/flamefx_fire_overlay.vert.glsl`, `vfx/shaders/flamefx_fire_overlay.frag.glsl` (depth_buffer=False)
- **Generated Noise / Curve / Gradient LUTs**: 1
  - `procedural_noise` -> `textures/vfx/generated_luts/basic_fire_overlay_material_noise_1.png`
