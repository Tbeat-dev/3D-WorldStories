# vfx_nuke_explosion_01 (`explosion_003`)

- **Category**: `explosion`
- **Source**: `assets/VFX/ExplosionFXFree/ExplosionFXFree/assets/BinbunVFX_Vol2/ExplosionFX/effects/nuke/vfx_nuke_explosion_01.tscn` (Godot 4)
- **License**: CC0-1.0 (Binbun3D / BinbunVFX_Vol2)
- **Conversion Status**: `requires_reimplementation`
- **Recommended Three.js Stack**: THREE.InstancedMesh, THREE.ShaderMaterial, THREE.Mesh, Custom Timeline/Tween Controller, THREE.PointLight
- **Blending Modes**: normal, additive
- **Godot Depth Buffer (`depth_texture` / `SCREEN_UV`)**: `False`

## Components & Parameters
- **Particle Emitters**: 5
  - `Core` (GPUParticles3D): amount=`1`, lifetime=`1.0s`, one_shot=`True`, mesh=`SphereMesh`, gravity=`Vector3(0, 0, 0)`, emission_shape=`None`, velocity=`None..None`
  - `GPUParticles3D` (GPUParticles3D): amount=`128`, lifetime=`1.5s`, one_shot=`False`, mesh=`SphereMesh`, gravity=`Vector3(0, 0, 0)`, emission_shape=`6`, velocity=`None..None`
  - `Rings` (GPUParticles3D): amount=`4`, lifetime=`1.0s`, one_shot=`True`, mesh=`CylinderMesh`, gravity=`Vector3(0, 1, 0)`, emission_shape=`1`, velocity=`None..1.0`
  - `Impact2` (GPUParticles3D): amount=`1`, lifetime=`0.8s`, one_shot=`True`, mesh=`CylinderMesh`, gravity=`Vector3(0, 0, 0)`, emission_shape=`None`, velocity=`None..None`
  - `Shrapnel` (GPUParticles3D): amount=`64`, lifetime=`1.0s`, one_shot=`True`, mesh=`TubeTrailMesh`, gravity=`Vector3(0, -10, 0)`, emission_shape=`None`, velocity=`10.0..30.0`
- **Shaders**: 5
  - `VFX/ExplosionFXFree/ExplosionFXFree/assets/BinbunVFX_Vol2/ExplosionFX/shader/explosion_smoke.gdshader` -> `vfx/shaders/explosionfx_explosion_smoke.vert.glsl`, `vfx/shaders/explosionfx_explosion_smoke.frag.glsl` (depth_buffer=False)
  - `VFX/ExplosionFXFree/ExplosionFXFree/assets/BinbunVFX_Vol2/ExplosionFX/shader/explosion_core.gdshader` -> `vfx/shaders/explosionfx_explosion_core.vert.glsl`, `vfx/shaders/explosionfx_explosion_core.frag.glsl` (depth_buffer=False)
  - `VFX/ExplosionFXFree/ExplosionFXFree/assets/BinbunVFX_Vol2/ExplosionFX/shader/explosion_rings.gdshader` -> `vfx/shaders/explosionfx_explosion_rings.vert.glsl`, `vfx/shaders/explosionfx_explosion_rings.frag.glsl` (depth_buffer=False)
  - `VFX/ExplosionFXFree/ExplosionFXFree/assets/BinbunVFX_Vol2/ExplosionFX/shader/explosion_impact.gdshader` -> `vfx/shaders/explosionfx_explosion_impact.vert.glsl`, `vfx/shaders/explosionfx_explosion_impact.frag.glsl` (depth_buffer=False)
  - `VFX/ExplosionFXFree/ExplosionFXFree/assets/BinbunVFX_Vol2/ExplosionFX/shader/explosion_trails.gdshader` -> `vfx/shaders/explosionfx_explosion_trails.vert.glsl`, `vfx/shaders/explosionfx_explosion_trails.frag.glsl` (depth_buffer=False)
- **Generated Noise / Curve / Gradient LUTs**: 16
  - `procedural_noise` -> `textures/vfx/generated_luts/vfx_nuke_explosion_01_noise_1.png`
  - `procedural_noise` -> `textures/vfx/generated_luts/vfx_nuke_explosion_01_noise_2.png`
  - `procedural_noise` -> `textures/vfx/generated_luts/vfx_nuke_explosion_01_noise_3.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_nuke_explosion_01_curve_1.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_nuke_explosion_01_curve_2.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_nuke_explosion_01_curve_3.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_nuke_explosion_01_curve_4.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_nuke_explosion_01_curve_5.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_nuke_explosion_01_curve_6.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_nuke_explosion_01_curve_7.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_nuke_explosion_01_curve_8.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_nuke_explosion_01_curve_9.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_nuke_explosion_01_curve_10.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_nuke_explosion_01_curve_11.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_nuke_explosion_01_curve_12.png`
  - `gradient_lut` -> `textures/vfx/generated_luts/vfx_nuke_explosion_01_gradient_1.png`
- **AnimationPlayer Tracks**:
  - `Animation_hd7cn`: length=`0.001s`
  - `main`: length=`4.0s`
  - `stop`: length=`0.001s`

## Three.js Reimplementation Notes
- Port `AnimationPlayer` uniform/scale/light keyframes to a Three.js `update(dt)` timeline controller.
- Bind generated noise/curve/gradient PNGs from `textures/vfx/generated_luts/` to `ShaderMaterial` uniforms.
