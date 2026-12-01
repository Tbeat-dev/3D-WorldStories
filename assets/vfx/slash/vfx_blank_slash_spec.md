# vfx_blank_slash (`slash_002`)

- **Category**: `slash`
- **Source**: `assets/VFX/BattleFXFree/BattleFXFree/assets/BinbunVFX_Vol2/BattleFX/effects/slash/vfx_blank_slash.tscn` (Godot 4)
- **License**: CC0-1.0 (Binbun3D / BinbunVFX_Vol2)
- **Conversion Status**: `requires_reimplementation`
- **Recommended Three.js Stack**: THREE.Points, THREE.BufferGeometry, THREE.ShaderMaterial, THREE.Mesh, Custom Timeline/Tween Controller
- **Blending Modes**: normal, additive
- **Godot Depth Buffer (`depth_texture` / `SCREEN_UV`)**: `False`

## Components & Parameters
- **Particle Emitters**: 1
  - `Particles` (GPUParticles3D): amount=`16`, lifetime=`1.0s`, one_shot=`False`, mesh=`QuadMesh`, gravity=`Vector3(0, 0, 0)`, emission_shape=`1`, velocity=`4.0..8.0`
- **Shaders**: 2
  - `VFX/BattleFXFree/BattleFXFree/assets/BinbunVFX_Vol2/BattleFX/shader/slash.gdshader` -> `vfx/shaders/battlefx_slash.vert.glsl`, `vfx/shaders/battlefx_slash.frag.glsl` (depth_buffer=False)
  - `VFX/BattleFXFree/BattleFXFree/assets/BinbunVFX_Vol2/BattleFX/shader/attack_particles.gdshader` -> `vfx/shaders/battlefx_attack_particles.vert.glsl`, `vfx/shaders/battlefx_attack_particles.frag.glsl` (depth_buffer=False)
- **Generated Noise / Curve / Gradient LUTs**: 4
  - `procedural_noise` -> `textures/vfx/generated_luts/vfx_blank_slash_noise_1.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_blank_slash_curve_1.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_blank_slash_curve_2.png`
  - `gradient_lut` -> `textures/vfx/generated_luts/vfx_blank_slash_gradient_1.png`
- **AnimationPlayer Tracks**:
  - `Animation_ay6cf`: length=`0.001s`
  - `close`: length=`Nones`
  - `open`: length=`Nones`

## Three.js Reimplementation Notes
- Port `AnimationPlayer` uniform/scale/light keyframes to a Three.js `update(dt)` timeline controller.
- Bind generated noise/curve/gradient PNGs from `textures/vfx/generated_luts/` to `ShaderMaterial` uniforms.
