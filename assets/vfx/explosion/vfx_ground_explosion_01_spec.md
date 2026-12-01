# vfx_ground_explosion_01 (`explosion_002`)

- **Category**: `explosion`
- **Source**: `assets/VFX/ExplosionFXFree/ExplosionFXFree/assets/BinbunVFX_Vol2/ExplosionFX/effects/ground/vfx_ground_explosion_01.tscn` (Godot 4)
- **License**: CC0-1.0 (Binbun3D / BinbunVFX_Vol2)
- **Conversion Status**: `requires_reimplementation`
- **Recommended Three.js Stack**: THREE.Points, THREE.BufferGeometry, THREE.ShaderMaterial, THREE.InstancedMesh, Custom Timeline/Tween Controller, THREE.PointLight
- **Blending Modes**: normal, additive
- **Godot Depth Buffer (`depth_texture` / `SCREEN_UV`)**: `False`

## Components & Parameters
- **Particle Emitters**: 8
  - `Core` (GPUParticles3D): amount=`1`, lifetime=`0.5s`, one_shot=`True`, mesh=`SphereMesh`, gravity=`Vector3(0, 0, 0)`, emission_shape=`None`, velocity=`None..None`
  - `Smoke` (GPUParticles3D): amount=`32`, lifetime=`2.0s`, one_shot=`True`, mesh=`SphereMesh`, gravity=`Vector3(0, 2, 0)`, emission_shape=`1`, velocity=`2.0..4.0`
  - `Rings` (GPUParticles3D): amount=`2`, lifetime=`1.0s`, one_shot=`True`, mesh=`CylinderMesh`, gravity=`Vector3(0, 1, 0)`, emission_shape=`1`, velocity=`None..1.0`
  - `Impact1` (GPUParticles3D): amount=`1`, lifetime=`1.5s`, one_shot=`True`, mesh=`CylinderMesh`, gravity=`Vector3(0, 0, 0)`, emission_shape=`None`, velocity=`None..None`
  - `Impact2` (GPUParticles3D): amount=`1`, lifetime=`0.8s`, one_shot=`True`, mesh=`CylinderMesh`, gravity=`Vector3(0, 0, 0)`, emission_shape=`None`, velocity=`None..None`
  - `Shrapnel` (GPUParticles3D): amount=`16`, lifetime=`1.0s`, one_shot=`True`, mesh=`TubeTrailMesh`, gravity=`Vector3(0, -10, 0)`, emission_shape=`None`, velocity=`15.0..30.0`
  - `Bits` (GPUParticles3D): amount=`4`, lifetime=`2.0s`, one_shot=`True`, mesh=`SphereMesh`, gravity=`None`, emission_shape=`None`, velocity=`7.0..12.0`
  - `BitsTrail` (GPUParticles3D): amount=`128`, lifetime=`0.6s`, one_shot=`False`, mesh=`QuadMesh`, gravity=`Vector3(0, 0, 0)`, emission_shape=`None`, velocity=`None..None`
- **Shaders**: 7
  - `VFX/ExplosionFXFree/ExplosionFXFree/assets/BinbunVFX_Vol2/ExplosionFX/shader/explosion_core.gdshader` -> `vfx/shaders/explosionfx_explosion_core.vert.glsl`, `vfx/shaders/explosionfx_explosion_core.frag.glsl` (depth_buffer=False)
  - `VFX/ExplosionFXFree/ExplosionFXFree/assets/BinbunVFX_Vol2/ExplosionFX/shader/explosion_smoke.gdshader` -> `vfx/shaders/explosionfx_explosion_smoke.vert.glsl`, `vfx/shaders/explosionfx_explosion_smoke.frag.glsl` (depth_buffer=False)
  - `VFX/ExplosionFXFree/ExplosionFXFree/assets/BinbunVFX_Vol2/ExplosionFX/shader/explosion_rings.gdshader` -> `vfx/shaders/explosionfx_explosion_rings.vert.glsl`, `vfx/shaders/explosionfx_explosion_rings.frag.glsl` (depth_buffer=False)
  - `VFX/ExplosionFXFree/ExplosionFXFree/assets/BinbunVFX_Vol2/ExplosionFX/shader/explosion_impact.gdshader` -> `vfx/shaders/explosionfx_explosion_impact.vert.glsl`, `vfx/shaders/explosionfx_explosion_impact.frag.glsl` (depth_buffer=False)
  - `VFX/ExplosionFXFree/ExplosionFXFree/assets/BinbunVFX_Vol2/ExplosionFX/shader/explosion_trails.gdshader` -> `vfx/shaders/explosionfx_explosion_trails.vert.glsl`, `vfx/shaders/explosionfx_explosion_trails.frag.glsl` (depth_buffer=False)
  - `VFX/ExplosionFXFree/ExplosionFXFree/assets/BinbunVFX_Vol2/ExplosionFX/shader/explosion_bits.gdshader` -> `vfx/shaders/explosionfx_explosion_bits.vert.glsl`, `vfx/shaders/explosionfx_explosion_bits.frag.glsl` (depth_buffer=False)
  - `VFX/ExplosionFXFree/ExplosionFXFree/assets/BinbunVFX_Vol2/ExplosionFX/shader/smoke_trail.gdshader` -> `vfx/shaders/explosionfx_smoke_trail.vert.glsl`, `vfx/shaders/explosionfx_smoke_trail.frag.glsl` (depth_buffer=False)
- **Generated Noise / Curve / Gradient LUTs**: 22
  - `procedural_noise` -> `textures/vfx/generated_luts/vfx_ground_explosion_01_noise_1.png`
  - `procedural_noise` -> `textures/vfx/generated_luts/vfx_ground_explosion_01_noise_2.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_ground_explosion_01_curve_1.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_ground_explosion_01_curve_2.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_ground_explosion_01_curve_3.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_ground_explosion_01_curve_4.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_ground_explosion_01_curve_5.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_ground_explosion_01_curve_6.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_ground_explosion_01_curve_7.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_ground_explosion_01_curve_8.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_ground_explosion_01_curve_9.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_ground_explosion_01_curve_10.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_ground_explosion_01_curve_11.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_ground_explosion_01_curve_12.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_ground_explosion_01_curve_13.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_ground_explosion_01_curve_14.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_ground_explosion_01_curve_15.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_ground_explosion_01_curve_16.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_ground_explosion_01_curve_17.png`
  - `gradient_lut` -> `textures/vfx/generated_luts/vfx_ground_explosion_01_gradient_1.png`
  - `gradient_lut` -> `textures/vfx/generated_luts/vfx_ground_explosion_01_gradient_2.png`
  - `gradient_lut` -> `textures/vfx/generated_luts/vfx_ground_explosion_01_gradient_3.png`
- **AnimationPlayer Tracks**:
  - `Animation_paar2`: length=`0.001s`
  - `main`: length=`2.6s`

## Three.js Reimplementation Notes
- Port `AnimationPlayer` uniform/scale/light keyframes to a Three.js `update(dt)` timeline controller.
- Bind generated noise/curve/gradient PNGs from `textures/vfx/generated_luts/` to `ShaderMaterial` uniforms.
