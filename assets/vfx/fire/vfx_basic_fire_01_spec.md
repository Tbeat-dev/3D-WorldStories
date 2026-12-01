# vfx_basic_fire_01 (`fire_001`)

- **Category**: `fire`
- **Source**: `assets/VFX/FlameFXFree/FlameFXFree/assets/BinbunVFX_Vol2/FlameFX/effects/fire/vfx_basic_fire_01.tscn` (Godot 4)
- **License**: CC0-1.0 (Binbun3D / BinbunVFX_Vol2)
- **Conversion Status**: `requires_reimplementation`
- **Recommended Three.js Stack**: THREE.Points, THREE.BufferGeometry, THREE.ShaderMaterial, THREE.Mesh, Custom Timeline/Tween Controller, THREE.PointLight
- **Blending Modes**: alpha_mix
- **Godot Depth Buffer (`depth_texture` / `SCREEN_UV`)**: `True`

## Components & Parameters
- **Particle Emitters**: 1
  - `Particles` (GPUParticles3D): amount=`32`, lifetime=`1.0s`, one_shot=`False`, mesh=`QuadMesh`, gravity=`Vector3(0, 4, 0)`, emission_shape=`None`, velocity=`None..None`
- **Shaders**: 2
  - `VFX/FlameFXFree/FlameFXFree/assets/BinbunVFX_Vol2/FlameFX/shader/fire_particle.gdshader` -> `vfx/shaders/flamefx_fire_particle.vert.glsl`, `vfx/shaders/flamefx_fire_particle.frag.glsl` (depth_buffer=True)
  - `VFX/FlameFXFree/FlameFXFree/assets/BinbunVFX_Vol2/FlameFX/shader/fire_core.gdshader` -> `vfx/shaders/flamefx_fire_core.vert.glsl`, `vfx/shaders/flamefx_fire_core.frag.glsl` (depth_buffer=True)
- **Generated Noise / Curve / Gradient LUTs**: 6
  - `procedural_noise` -> `textures/vfx/generated_luts/vfx_basic_fire_01_noise_1.png`
  - `procedural_noise` -> `textures/vfx/generated_luts/vfx_basic_fire_01_noise_2.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_basic_fire_01_curve_1.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_basic_fire_01_curve_2.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_basic_fire_01_curve_3.png`
  - `gradient_lut` -> `textures/vfx/generated_luts/vfx_basic_fire_01_gradient_1.png`
- **AnimationPlayer Tracks**:
  - `Animation_exy6d`: length=`0.001s`
  - `close`: length=`0.5s`
  - `open`: length=`0.4s`

## Three.js Reimplementation Notes
- Port `AnimationPlayer` uniform/scale/light keyframes to a Three.js `update(dt)` timeline controller.
- Bind generated noise/curve/gradient PNGs from `textures/vfx/generated_luts/` to `ShaderMaterial` uniforms.
- Soft-particle proximity fade (`depth_texture`) requires rendering scene depth to a `WebGLRenderTarget` and binding `uDepthTexture` + `uInvProjectionMatrix`, or disabling `proximity_fade`.
