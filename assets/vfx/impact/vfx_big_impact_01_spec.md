# vfx_big_impact_01 (`impact_001`)

- **Category**: `impact`
- **Source**: `assets/VFX/HitFXFree/HitFXFree/assets/BinbunVFX_Vol2/StylizedHitFX/effects/big_impact/vfx_big_impact_01.tscn` (Godot 4)
- **License**: CC0-1.0 (Binbun3D / BinbunVFX_Vol2)
- **Conversion Status**: `requires_reimplementation`
- **Recommended Three.js Stack**: THREE.Points, THREE.BufferGeometry, THREE.ShaderMaterial, THREE.InstancedMesh, THREE.Mesh, Custom Timeline/Tween Controller, THREE.PointLight
- **Blending Modes**: additive, normal
- **Godot Depth Buffer (`depth_texture` / `SCREEN_UV`)**: `True`

## Components & Parameters
- **Particle Emitters**: 5
  - `Flashes_01` (GPUParticles3D): amount=`24`, lifetime=`1.0s`, one_shot=`True`, mesh=`QuadMesh`, gravity=`Vector3(0, 0, 0)`, emission_shape=`None`, velocity=`2.0..3.0`
  - `ImpactSphere` (GPUParticles3D): amount=`1`, lifetime=`0.6s`, one_shot=`True`, mesh=`SphereMesh`, gravity=`Vector3(0, 0, 0)`, emission_shape=`None`, velocity=`None..None`
  - `Spikes` (GPUParticles3D): amount=`1`, lifetime=`0.6s`, one_shot=`True`, mesh=`QuadMesh`, gravity=`Vector3(0, 0, 0)`, emission_shape=`None`, velocity=`None..None`
  - `Sparks` (GPUParticles3D): amount=`None`, lifetime=`0.5s`, one_shot=`True`, mesh=`SphereMesh`, gravity=`Vector3(0, -10, 0)`, emission_shape=`None`, velocity=`-10.0..10.0`
  - `GPUParticles3D2` (GPUParticles3D): amount=`2`, lifetime=`0.5s`, one_shot=`True`, mesh=`QuadMesh`, gravity=`Vector3(0, 0, 0)`, emission_shape=`2`, velocity=`-0.01..0.01`
- **Shaders**: 5
  - `VFX/HitFXFree/HitFXFree/assets/BinbunVFX_Vol2/StylizedHitFX/shader/impact_sphere.gdshader` -> `vfx/shaders/stylizedhitfx_impact_sphere.vert.glsl`, `vfx/shaders/stylizedhitfx_impact_sphere.frag.glsl` (depth_buffer=False)
  - `VFX/HitFXFree/HitFXFree/assets/BinbunVFX_Vol2/StylizedHitFX/shader/impact_slash.gdshader` -> `vfx/shaders/stylizedhitfx_impact_slash.vert.glsl`, `vfx/shaders/stylizedhitfx_impact_slash.frag.glsl` (depth_buffer=True)
  - `VFX/HitFXFree/HitFXFree/assets/BinbunVFX_Vol2/StylizedHitFX/shader/impact_core.gdshader` -> `vfx/shaders/stylizedhitfx_impact_core.vert.glsl`, `vfx/shaders/stylizedhitfx_impact_core.frag.glsl` (depth_buffer=True)
  - `VFX/HitFXFree/HitFXFree/assets/BinbunVFX_Vol2/StylizedHitFX/shader/glow.gdshader` -> `vfx/shaders/stylizedhitfx_glow.vert.glsl`, `vfx/shaders/stylizedhitfx_glow.frag.glsl` (depth_buffer=False)
  - `VFX/HitFXFree/HitFXFree/assets/BinbunVFX_Vol2/StylizedHitFX/shader/flare.gdshader` -> `vfx/shaders/stylizedhitfx_flare.vert.glsl`, `vfx/shaders/stylizedhitfx_flare.frag.glsl` (depth_buffer=True)
- **Generated Noise / Curve / Gradient LUTs**: 17
  - `procedural_noise` -> `textures/vfx/generated_luts/vfx_big_impact_01_noise_1.png`
  - `procedural_noise` -> `textures/vfx/generated_luts/vfx_big_impact_01_noise_2.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_big_impact_01_curve_1.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_big_impact_01_curve_2.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_big_impact_01_curve_3.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_big_impact_01_curve_4.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_big_impact_01_curve_5.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_big_impact_01_curve_6.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_big_impact_01_curve_7.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_big_impact_01_curve_8.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_big_impact_01_curve_9.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_big_impact_01_curve_10.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_big_impact_01_curve_11.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_big_impact_01_curve_12.png`
  - `gradient_lut` -> `textures/vfx/generated_luts/vfx_big_impact_01_gradient_1.png`
  - `gradient_lut` -> `textures/vfx/generated_luts/vfx_big_impact_01_gradient_2.png`
  - `gradient_lut` -> `textures/vfx/generated_luts/vfx_big_impact_01_gradient_3.png`
- **AnimationPlayer Tracks**:
  - `Animation_ip3vt`: length=`0.001s`
  - `main`: length=`2.0s`
  - `stop`: length=`0.001s`

## Three.js Reimplementation Notes
- Port `AnimationPlayer` uniform/scale/light keyframes to a Three.js `update(dt)` timeline controller.
- Bind generated noise/curve/gradient PNGs from `textures/vfx/generated_luts/` to `ShaderMaterial` uniforms.
- Soft-particle proximity fade (`depth_texture`) requires rendering scene depth to a `WebGLRenderTarget` and binding `uDepthTexture` + `uInvProjectionMatrix`, or disabling `proximity_fade`.
