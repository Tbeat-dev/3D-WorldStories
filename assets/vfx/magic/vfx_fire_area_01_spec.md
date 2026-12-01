# vfx_fire_area_01 (`magic_001`)

- **Category**: `magic`
- **Source**: `assets/VFX/ElementalMagicFXFree/ElementalMagicFXFree/assets/BinbunVFX_Vol2/ElementalMagicFX/effects/area/vfx_fire_area_01.tscn` (Godot 4)
- **License**: CC0-1.0 (Binbun3D / BinbunVFX_Vol2)
- **Conversion Status**: `requires_reimplementation`
- **Recommended Three.js Stack**: THREE.Points, THREE.BufferGeometry, THREE.ShaderMaterial, THREE.Mesh, Custom Timeline/Tween Controller
- **Blending Modes**: normal, additive
- **Godot Depth Buffer (`depth_texture` / `SCREEN_UV`)**: `False`

## Components & Parameters
- **Particle Emitters**: 1
  - `Particles` (GPUParticles3D): amount=`64`, lifetime=`2.0s`, one_shot=`False`, mesh=`QuadMesh`, gravity=`Vector3(0, 1, 0)`, emission_shape=`6`, velocity=`None..None`
- **Shaders**: 3
  - `VFX/ElementalMagicFXFree/ElementalMagicFXFree/assets/BinbunVFX_Vol2/ElementalMagicFX/shader/area_ground.gdshader` -> `vfx/shaders/elementalmagicfx_area_ground.vert.glsl`, `vfx/shaders/elementalmagicfx_area_ground.frag.glsl` (depth_buffer=False)
  - `VFX/ElementalMagicFXFree/ElementalMagicFXFree/assets/BinbunVFX_Vol2/ElementalMagicFX/shader/area_glow.gdshader` -> `vfx/shaders/elementalmagicfx_area_glow.vert.glsl`, `vfx/shaders/elementalmagicfx_area_glow.frag.glsl` (depth_buffer=False)
  - `VFX/ElementalMagicFXFree/ElementalMagicFXFree/assets/BinbunVFX_Vol2/ElementalMagicFX/shader/projectile_particles.gdshader` -> `vfx/shaders/elementalmagicfx_projectile_particles.vert.glsl`, `vfx/shaders/elementalmagicfx_projectile_particles.frag.glsl` (depth_buffer=False)
- **Generated Noise / Curve / Gradient LUTs**: 6
  - `procedural_noise` -> `textures/vfx/generated_luts/vfx_fire_area_01_noise_1.png`
  - `procedural_noise` -> `textures/vfx/generated_luts/vfx_fire_area_01_noise_2.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_fire_area_01_curve_1.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_fire_area_01_curve_2.png`
  - `gradient_lut` -> `textures/vfx/generated_luts/vfx_fire_area_01_gradient_1.png`
  - `gradient_lut` -> `textures/vfx/generated_luts/vfx_fire_area_01_gradient_2.png`
- **AnimationPlayer Tracks**:
  - `Animation_a7h4e`: length=`0.001s`
  - `close`: length=`0.7s`
  - `open`: length=`0.7s`

## Three.js Reimplementation Notes
- Port `AnimationPlayer` uniform/scale/light keyframes to a Three.js `update(dt)` timeline controller.
- Bind generated noise/curve/gradient PNGs from `textures/vfx/generated_luts/` to `ShaderMaterial` uniforms.
