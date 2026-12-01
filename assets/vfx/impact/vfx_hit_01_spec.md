# vfx_hit_01 (`impact_003`)

- **Category**: `impact`
- **Source**: `assets/VFX/HitFXFree/HitFXFree/assets/BinbunVFX_Vol2/StylizedHitFX/effects/hit/vfx_hit_01.tscn` (Godot 4)
- **License**: CC0-1.0 (Binbun3D / BinbunVFX_Vol2)
- **Conversion Status**: `requires_reimplementation`
- **Recommended Three.js Stack**: THREE.Points, THREE.BufferGeometry, THREE.ShaderMaterial, THREE.Mesh, Custom Timeline/Tween Controller, THREE.PointLight
- **Blending Modes**: additive
- **Godot Depth Buffer (`depth_texture` / `SCREEN_UV`)**: `True`

## Components & Parameters
- **Particle Emitters**: 3
  - `GPUParticles3D2` (GPUParticles3D): amount=`1`, lifetime=`0.3s`, one_shot=`True`, mesh=`QuadMesh`, gravity=`Vector3(0, 0, 0)`, emission_shape=`None`, velocity=`None..None`
  - `GPUParticles3D3` (GPUParticles3D): amount=`2`, lifetime=`0.7s`, one_shot=`True`, mesh=`QuadMesh`, gravity=`Vector3(0, 0, 0)`, emission_shape=`None`, velocity=`None..None`
  - `HitCore` (GPUParticles3D): amount=`2`, lifetime=`0.6s`, one_shot=`True`, mesh=`QuadMesh`, gravity=`Vector3(0, 0, 0)`, emission_shape=`None`, velocity=`0.01..0.01`
- **Shaders**: 4
  - `VFX/HitFXFree/HitFXFree/assets/BinbunVFX_Vol2/StylizedHitFX/shader/glow.gdshader` -> `vfx/shaders/stylizedhitfx_glow.vert.glsl`, `vfx/shaders/stylizedhitfx_glow.frag.glsl` (depth_buffer=False)
  - `VFX/HitFXFree/HitFXFree/assets/BinbunVFX_Vol2/StylizedHitFX/shader/streaks.gdshader` -> `vfx/shaders/stylizedhitfx_streaks.vert.glsl`, `vfx/shaders/stylizedhitfx_streaks.frag.glsl` (depth_buffer=True)
  - `VFX/HitFXFree/HitFXFree/assets/BinbunVFX_Vol2/StylizedHitFX/shader/flare.gdshader` -> `vfx/shaders/stylizedhitfx_flare.vert.glsl`, `vfx/shaders/stylizedhitfx_flare.frag.glsl` (depth_buffer=True)
  - `VFX/HitFXFree/HitFXFree/assets/BinbunVFX_Vol2/StylizedHitFX/shader/four_point_star.gdshader` -> `vfx/shaders/stylizedhitfx_four_point_star.vert.glsl`, `vfx/shaders/stylizedhitfx_four_point_star.frag.glsl` (depth_buffer=True)
- **Generated Noise / Curve / Gradient LUTs**: 7
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_hit_01_curve_1.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_hit_01_curve_2.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_hit_01_curve_3.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_hit_01_curve_4.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_hit_01_curve_5.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_hit_01_curve_6.png`
  - `gradient_lut` -> `textures/vfx/generated_luts/vfx_hit_01_gradient_1.png`
- **AnimationPlayer Tracks**:
  - `Animation_ffe1e`: length=`0.001s`
  - `main`: length=`1.6s`
  - `stop`: length=`0.001s`

## Three.js Reimplementation Notes
- Port `AnimationPlayer` uniform/scale/light keyframes to a Three.js `update(dt)` timeline controller.
- Bind generated noise/curve/gradient PNGs from `textures/vfx/generated_luts/` to `ShaderMaterial` uniforms.
- Soft-particle proximity fade (`depth_texture`) requires rendering scene depth to a `WebGLRenderTarget` and binding `uDepthTexture` + `uInvProjectionMatrix`, or disabling `proximity_fade`.
