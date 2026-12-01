# vfx_zap_lightning_01 (`lightning_002`)

- **Category**: `lightning`
- **Source**: `assets/VFX/ElectricFXFree/ElectricFXFree/assets/BinbunVFX_Vol2/ElectricFX/effects/zap/vfx_zap_lightning_01.tscn` (Godot 4)
- **License**: CC0-1.0 (Binbun3D / BinbunVFX_Vol2)
- **Conversion Status**: `requires_reimplementation`
- **Recommended Three.js Stack**: THREE.InstancedMesh, THREE.ShaderMaterial, Custom Timeline/Tween Controller, THREE.PointLight
- **Blending Modes**: normal
- **Godot Depth Buffer (`depth_texture` / `SCREEN_UV`)**: `False`

## Components & Parameters
- **Particle Emitters**: 6
  - `Zap` (GPUParticles3D): amount=`1`, lifetime=`0.6s`, one_shot=`True`, mesh=`CylinderMesh`, gravity=`Vector3(0, 0, 0)`, emission_shape=`None`, velocity=`None..None`
  - `ZapExtra` (GPUParticles3D): amount=`1`, lifetime=`0.6s`, one_shot=`True`, mesh=`CylinderMesh`, gravity=`Vector3(0, 0, 0)`, emission_shape=`None`, velocity=`None..None`
  - `ZapImpact` (GPUParticles3D): amount=`1`, lifetime=`0.4s`, one_shot=`True`, mesh=`PlaneMesh`, gravity=`Vector3(0, 0, 0)`, emission_shape=`None`, velocity=`None..None`
  - `ZapSphere` (GPUParticles3D): amount=`1`, lifetime=`0.6s`, one_shot=`True`, mesh=`SphereMesh`, gravity=`Vector3(0, 0, 0)`, emission_shape=`None`, velocity=`None..None`
  - `ZapGlow` (GPUParticles3D): amount=`1`, lifetime=`0.6s`, one_shot=`True`, mesh=`SphereMesh`, gravity=`Vector3(0, 0, 0)`, emission_shape=`None`, velocity=`None..None`
  - `ZapStreaks` (GPUParticles3D): amount=`1`, lifetime=`0.4s`, one_shot=`True`, mesh=`CylinderMesh`, gravity=`Vector3(0, 0, 0)`, emission_shape=`None`, velocity=`None..None`
- **Shaders**: 5
  - `VFX/ElectricFXFree/ElectricFXFree/assets/BinbunVFX_Vol2/ElectricFX/shader/zap.gdshader` -> `vfx/shaders/electricfx_zap.vert.glsl`, `vfx/shaders/electricfx_zap.frag.glsl` (depth_buffer=False)
  - `VFX/ElectricFXFree/ElectricFXFree/assets/BinbunVFX_Vol2/ElectricFX/shader/ground_impact.gdshader` -> `vfx/shaders/electricfx_ground_impact.vert.glsl`, `vfx/shaders/electricfx_ground_impact.frag.glsl` (depth_buffer=False)
  - `VFX/ElectricFXFree/ElectricFXFree/assets/BinbunVFX_Vol2/ElectricFX/shader/impact_sphere.gdshader` -> `vfx/shaders/electricfx_impact_sphere.vert.glsl`, `vfx/shaders/electricfx_impact_sphere.frag.glsl` (depth_buffer=False)
  - `VFX/ElectricFXFree/ElectricFXFree/assets/BinbunVFX_Vol2/ElectricFX/shader/glow.gdshader` -> `vfx/shaders/electricfx_glow.vert.glsl`, `vfx/shaders/electricfx_glow.frag.glsl` (depth_buffer=False)
  - `VFX/ElectricFXFree/ElectricFXFree/assets/BinbunVFX_Vol2/ElectricFX/shader/ground_streaks.gdshader` -> `vfx/shaders/electricfx_ground_streaks.vert.glsl`, `vfx/shaders/electricfx_ground_streaks.frag.glsl` (depth_buffer=False)
- **Generated Noise / Curve / Gradient LUTs**: 15
  - `procedural_noise` -> `textures/vfx/generated_luts/vfx_zap_lightning_01_noise_1.png`
  - `procedural_noise` -> `textures/vfx/generated_luts/vfx_zap_lightning_01_noise_2.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_zap_lightning_01_curve_1.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_zap_lightning_01_curve_2.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_zap_lightning_01_curve_3.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_zap_lightning_01_curve_4.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_zap_lightning_01_curve_5.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_zap_lightning_01_curve_6.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_zap_lightning_01_curve_7.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_zap_lightning_01_curve_8.png`
  - `gradient_lut` -> `textures/vfx/generated_luts/vfx_zap_lightning_01_gradient_1.png`
  - `gradient_lut` -> `textures/vfx/generated_luts/vfx_zap_lightning_01_gradient_2.png`
  - `gradient_lut` -> `textures/vfx/generated_luts/vfx_zap_lightning_01_gradient_3.png`
  - `gradient_lut` -> `textures/vfx/generated_luts/vfx_zap_lightning_01_gradient_4.png`
  - `gradient_lut` -> `textures/vfx/generated_luts/vfx_zap_lightning_01_gradient_5.png`
- **AnimationPlayer Tracks**:
  - `Animation_1evaf`: length=`0.001s`
  - `main`: length=`1.4s`

## Three.js Reimplementation Notes
- Port `AnimationPlayer` uniform/scale/light keyframes to a Three.js `update(dt)` timeline controller.
- Bind generated noise/curve/gradient PNGs from `textures/vfx/generated_luts/` to `ShaderMaterial` uniforms.
