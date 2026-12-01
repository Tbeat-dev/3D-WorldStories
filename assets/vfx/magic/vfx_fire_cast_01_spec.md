# vfx_fire_cast_01 (`magic_002`)

- **Category**: `magic`
- **Source**: `assets/VFX/ElementalMagicFXFree/ElementalMagicFXFree/assets/BinbunVFX_Vol2/ElementalMagicFX/effects/cast/vfx_fire_cast_01.tscn` (Godot 4)
- **License**: CC0-1.0 (Binbun3D / BinbunVFX_Vol2)
- **Conversion Status**: `requires_reimplementation`
- **Recommended Three.js Stack**: THREE.Mesh, THREE.ShaderMaterial, Custom Timeline/Tween Controller
- **Blending Modes**: additive
- **Godot Depth Buffer (`depth_texture` / `SCREEN_UV`)**: `False`

## Components & Parameters
- **Particle Emitters**: 0
- **Shaders**: 1
  - `VFX/ElementalMagicFXFree/ElementalMagicFXFree/assets/BinbunVFX_Vol2/ElementalMagicFX/shader/cast_flare.gdshader` -> `vfx/shaders/elementalmagicfx_cast_flare.vert.glsl`, `vfx/shaders/elementalmagicfx_cast_flare.frag.glsl` (depth_buffer=False)
- **Generated Noise / Curve / Gradient LUTs**: 2
  - `procedural_noise` -> `textures/vfx/generated_luts/vfx_fire_cast_01_noise_1.png`
  - `procedural_noise` -> `textures/vfx/generated_luts/vfx_fire_cast_01_noise_2.png`
- **AnimationPlayer Tracks**:
  - `Animation_5b247`: length=`0.001s`
  - `main`: length=`0.8s`
  - `stop`: length=`0.8s`

## Three.js Reimplementation Notes
- Port `AnimationPlayer` uniform/scale/light keyframes to a Three.js `update(dt)` timeline controller.
- Bind generated noise/curve/gradient PNGs from `textures/vfx/generated_luts/` to `ShaderMaterial` uniforms.
