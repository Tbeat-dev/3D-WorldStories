# vfx_blank_shield_01 (`aura_002`)

- **Category**: `aura`
- **Source**: `assets/VFX/BattleFXFree/BattleFXFree/assets/BinbunVFX_Vol2/BattleFX/effects/shield/vfx_blank_shield_01.tscn` (Godot 4)
- **License**: CC0-1.0 (Binbun3D / BinbunVFX_Vol2)
- **Conversion Status**: `requires_reimplementation`
- **Recommended Three.js Stack**: THREE.InstancedMesh, THREE.ShaderMaterial, THREE.Mesh, Custom Timeline/Tween Controller
- **Blending Modes**: normal, additive
- **Godot Depth Buffer (`depth_texture` / `SCREEN_UV`)**: `True`

## Components & Parameters
- **Particle Emitters**: 1
  - `Shards` (GPUParticles3D): amount=`64`, lifetime=`2.0s`, one_shot=`False`, mesh=`SphereMesh`, gravity=`Vector3(0, 0, 0)`, emission_shape=`6`, velocity=`0.01..0.02`
- **Shaders**: 4
  - `VFX/BattleFXFree/BattleFXFree/assets/BinbunVFX_Vol2/BattleFX/shader/shield_surface.gdshader` -> `vfx/shaders/battlefx_shield_surface.vert.glsl`, `vfx/shaders/battlefx_shield_surface.frag.glsl` (depth_buffer=False)
  - `VFX/BattleFXFree/BattleFXFree/assets/BinbunVFX_Vol2/BattleFX/shader/shield_aura.gdshader` -> `vfx/shaders/battlefx_shield_aura.vert.glsl`, `vfx/shaders/battlefx_shield_aura.frag.glsl` (depth_buffer=True)
  - `VFX/BattleFXFree/BattleFXFree/assets/BinbunVFX_Vol2/BattleFX/shader/shield_orbit.gdshader` -> `vfx/shaders/battlefx_shield_orbit.vert.glsl`, `vfx/shaders/battlefx_shield_orbit.frag.glsl` (depth_buffer=True)
  - `VFX/BattleFXFree/BattleFXFree/assets/BinbunVFX_Vol2/BattleFX/shader/shards.gdshader` -> `vfx/shaders/battlefx_shards.vert.glsl`, `vfx/shaders/battlefx_shards.frag.glsl` (depth_buffer=False)
- **Generated Noise / Curve / Gradient LUTs**: 4
  - `procedural_noise` -> `textures/vfx/generated_luts/vfx_blank_shield_01_noise_1.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_blank_shield_01_curve_1.png`
  - `curve_lut` -> `textures/vfx/generated_luts/vfx_blank_shield_01_curve_2.png`
  - `gradient_lut` -> `textures/vfx/generated_luts/vfx_blank_shield_01_gradient_1.png`
- **AnimationPlayer Tracks**:
  - `Animation_witvp`: length=`0.001s`
  - `close`: length=`Nones`
  - `open`: length=`Nones`

## Three.js Reimplementation Notes
- Port `AnimationPlayer` uniform/scale/light keyframes to a Three.js `update(dt)` timeline controller.
- Bind generated noise/curve/gradient PNGs from `textures/vfx/generated_luts/` to `ShaderMaterial` uniforms.
- Soft-particle proximity fade (`depth_texture`) requires rendering scene depth to a `WebGLRenderTarget` and binding `uDepthTexture` + `uInvProjectionMatrix`, or disabling `proximity_fade`.
