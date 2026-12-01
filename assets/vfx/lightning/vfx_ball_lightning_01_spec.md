# vfx_ball_lightning_01 (`lightning_001`)

- **Category**: `lightning`
- **Source**: `assets/VFX/ElectricFXFree/ElectricFXFree/assets/BinbunVFX_Vol2/ElectricFX/effects/ball/vfx_ball_lightning_01.tscn` (Godot 4)
- **License**: CC0-1.0 (Binbun3D / BinbunVFX_Vol2)
- **Conversion Status**: `requires_reimplementation`
- **Recommended Three.js Stack**: THREE.Points, THREE.BufferGeometry, THREE.ShaderMaterial, THREE.InstancedMesh, Custom Timeline/Tween Controller, THREE.PointLight
- **Blending Modes**: normal, additive
- **Godot Depth Buffer (`depth_texture` / `SCREEN_UV`)**: `True`

## Components & Parameters
- **Particle Emitters**: 4
  - `Zaps` (GPUParticles3D): amount=`None`, lifetime=`0.2s`, one_shot=`False`, mesh=`CylinderMesh`, gravity=`Vector3(0, -0.02, 0)`, emission_shape=`2`, velocity=`None..None`
  - `ZapsExtra` (GPUParticles3D): amount=`None`, lifetime=`0.2s`, one_shot=`False`, mesh=`CylinderMesh`, gravity=`Vector3(0, -0.02, 0)`, emission_shape=`2`, velocity=`None..None`
  - `Glow` (GPUParticles3D): amount=`None`, lifetime=`0.4s`, one_shot=`False`, mesh=`SphereMesh`, gravity=`Vector3(0, 0, 0)`, emission_shape=`None`, velocity=`None..None`
  - `Star` (GPUParticles3D): amount=`4`, lifetime=`0.1s`, one_shot=`False`, mesh=`QuadMesh`, gravity=`Vector3(0, 0, 0)`, emission_shape=`None`, velocity=`-0.01..0.01`
- **Shaders**: 3
  - `VFX/ElectricFXFree/ElectricFXFree/assets/BinbunVFX_Vol2/ElectricFX/shader/electric_particle.gdshader` -> `vfx/shaders/electricfx_electric_particle.vert.glsl`, `vfx/shaders/electricfx_electric_particle.frag.glsl` (depth_buffer=False)
  - `VFX/ElectricFXFree/ElectricFXFree/assets/BinbunVFX_Vol2/ElectricFX/shader/glow.gdshader` -> `vfx/shaders/electricfx_glow.vert.glsl`, `vfx/shaders/electricfx_glow.frag.glsl` (depth_buffer=False)
  - `VFX/ElectricFXFree/ElectricFXFree/assets/BinbunVFX_Vol2/ElectricFX/shader/four_point_star.gdshader` -> `vfx/shaders/electricfx_four_point_star.vert.glsl`, `vfx/shaders/electricfx_four_point_star.frag.glsl` (depth_buffer=True)
- **Generated Noise / Curve / Gradient LUTs**: 10
  - `procedural_noise` -> `textures/vfx/generated_luts/vfx_ball_lightning_01_noise_1.png`
  - `procedural_noise` -> `textures/vfx/generated_luts/vfx_ball_lightning_01_noise_2.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_ball_lightning_01_curve_1.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_ball_lightning_01_curve_2.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_ball_lightning_01_curve_3.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_ball_lightning_01_curve_4.png`
  - `gradient_lut` -> `textures/vfx/generated_luts/vfx_ball_lightning_01_gradient_1.png`
  - `gradient_lut` -> `textures/vfx/generated_luts/vfx_ball_lightning_01_gradient_2.png`
  - `gradient_lut` -> `textures/vfx/generated_luts/vfx_ball_lightning_01_gradient_3.png`
  - `gradient_lut` -> `textures/vfx/generated_luts/vfx_ball_lightning_01_gradient_4.png`
- **AnimationPlayer Tracks**:
  - `Animation_3trir`: length=`0.001s`
  - `close`: length=`Nones`
  - `main`: length=`1.4s`

## Three.js Reimplementation Notes
- Port `AnimationPlayer` uniform/scale/light keyframes to a Three.js `update(dt)` timeline controller.
- Bind generated noise/curve/gradient PNGs from `textures/vfx/generated_luts/` to `ShaderMaterial` uniforms.
- Soft-particle proximity fade (`depth_texture`) requires rendering scene depth to a `WebGLRenderTarget` and binding `uDepthTexture` + `uInvProjectionMatrix`, or disabling `proximity_fade`.
