# vfx_fire_projectile_01 (`magic_003`)

- **Category**: `magic`
- **Source**: `assets/VFX/ElementalMagicFXFree/ElementalMagicFXFree/assets/BinbunVFX_Vol2/ElementalMagicFX/effects/projectile/vfx_fire_projectile_01.tscn` (Godot 4)
- **License**: CC0-1.0 (Binbun3D / BinbunVFX_Vol2)
- **Conversion Status**: `requires_reimplementation`
- **Recommended Three.js Stack**: THREE.Points, THREE.BufferGeometry, THREE.ShaderMaterial, THREE.Mesh, Custom Timeline/Tween Controller, THREE.PointLight
- **Blending Modes**: additive
- **Godot Depth Buffer (`depth_texture` / `SCREEN_UV`)**: `False`

## Components & Parameters
- **Particle Emitters**: 1
  - `Sparks` (GPUParticles3D): amount=`64`, lifetime=`1.0s`, one_shot=`False`, mesh=`QuadMesh`, gravity=`Vector3(0, 0, 0)`, emission_shape=`2`, velocity=`1.0..3.0`
- **Shaders**: 4
  - `VFX/ElementalMagicFXFree/ElementalMagicFXFree/assets/BinbunVFX_Vol2/ElementalMagicFX/shader/projectile_core.gdshader` -> `vfx/shaders/elementalmagicfx_projectile_core.vert.glsl`, `vfx/shaders/elementalmagicfx_projectile_core.frag.glsl` (depth_buffer=False)
  - `VFX/ElementalMagicFXFree/ElementalMagicFXFree/assets/BinbunVFX_Vol2/ElementalMagicFX/shader/projectile_tail.gdshader` -> `vfx/shaders/elementalmagicfx_projectile_tail.vert.glsl`, `vfx/shaders/elementalmagicfx_projectile_tail.frag.glsl` (depth_buffer=False)
  - `VFX/ElementalMagicFXFree/ElementalMagicFXFree/assets/BinbunVFX_Vol2/ElementalMagicFX/shader/projectile_streaks.gdshader` -> `vfx/shaders/elementalmagicfx_projectile_streaks.vert.glsl`, `vfx/shaders/elementalmagicfx_projectile_streaks.frag.glsl` (depth_buffer=False)
  - `VFX/ElementalMagicFXFree/ElementalMagicFXFree/assets/BinbunVFX_Vol2/ElementalMagicFX/shader/projectile_particles.gdshader` -> `vfx/shaders/elementalmagicfx_projectile_particles.vert.glsl`, `vfx/shaders/elementalmagicfx_projectile_particles.frag.glsl` (depth_buffer=False)
- **Generated Noise / Curve / Gradient LUTs**: 5
  - `procedural_noise` -> `textures/vfx/generated_luts/vfx_fire_projectile_01_noise_1.png`
  - `procedural_noise` -> `textures/vfx/generated_luts/vfx_fire_projectile_01_noise_2.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_fire_projectile_01_curve_1.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_fire_projectile_01_curve_2.png`
  - `gradient_lut` -> `textures/vfx/generated_luts/vfx_fire_projectile_01_gradient_1.png`
- **AnimationPlayer Tracks**:
  - `Animation_vu0ob`: length=`0.001s`
  - `close`: length=`0.5s`
  - `open`: length=`0.5s`

## Three.js Reimplementation Notes
- Port `AnimationPlayer` uniform/scale/light keyframes to a Three.js `update(dt)` timeline controller.
- Bind generated noise/curve/gradient PNGs from `textures/vfx/generated_luts/` to `ShaderMaterial` uniforms.
