# vfx_blank_charge (`aura_001`)

- **Category**: `aura`
- **Source**: `assets/VFX/BattleFXFree/BattleFXFree/assets/BinbunVFX_Vol2/BattleFX/effects/charge/vfx_blank_charge.tscn` (Godot 4)
- **License**: CC0-1.0 (Binbun3D / BinbunVFX_Vol2)
- **Conversion Status**: `requires_reimplementation`
- **Recommended Three.js Stack**: THREE.Points, THREE.BufferGeometry, THREE.ShaderMaterial, THREE.Mesh, Custom Timeline/Tween Controller
- **Blending Modes**: additive, normal
- **Godot Depth Buffer (`depth_texture` / `SCREEN_UV`)**: `False`

## Components & Parameters
- **Particle Emitters**: 1
  - `Particles` (GPUParticles3D): amount=`64`, lifetime=`1.0s`, one_shot=`True`, mesh=`QuadMesh`, gravity=`Vector3(0, 0, 0)`, emission_shape=`2`, velocity=`None..None`
- **Shaders**: 2
  - `VFX/BattleFXFree/BattleFXFree/assets/BinbunVFX_Vol2/BattleFX/shader/attack_particles.gdshader` -> `vfx/shaders/battlefx_attack_particles.vert.glsl`, `vfx/shaders/battlefx_attack_particles.frag.glsl` (depth_buffer=False)
  - `VFX/BattleFXFree/BattleFXFree/assets/BinbunVFX_Vol2/BattleFX/shader/shield_surface.gdshader` -> `vfx/shaders/battlefx_shield_surface.vert.glsl`, `vfx/shaders/battlefx_shield_surface.frag.glsl` (depth_buffer=False)
- **Generated Noise / Curve / Gradient LUTs**: 4
  - `procedural_noise` -> `textures/vfx/generated_luts/vfx_blank_charge_noise_1.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_blank_charge_curve_1.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_blank_charge_curve_2.png`
  - `gradient_lut` -> `textures/vfx/generated_luts/vfx_blank_charge_gradient_1.png`
- **AnimationPlayer Tracks**:
  - `Animation_omgd4`: length=`0.001s`
  - `main`: length=`2.4s`
  - `stop`: length=`0.001s`

## Three.js Reimplementation Notes
- Port `AnimationPlayer` uniform/scale/light keyframes to a Three.js `update(dt)` timeline controller.
- Bind generated noise/curve/gradient PNGs from `textures/vfx/generated_luts/` to `ShaderMaterial` uniforms.
