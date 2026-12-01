# vfx_blank_swing (`slash_003`)

- **Category**: `slash`
- **Source**: `assets/VFX/BattleFXFree/BattleFXFree/assets/BinbunVFX_Vol2/BattleFX/effects/swing/vfx_blank_swing.tscn` (Godot 4)
- **License**: CC0-1.0 (Binbun3D / BinbunVFX_Vol2)
- **Conversion Status**: `requires_reimplementation`
- **Recommended Three.js Stack**: THREE.Mesh, THREE.ShaderMaterial, Custom Timeline/Tween Controller
- **Blending Modes**: normal
- **Godot Depth Buffer (`depth_texture` / `SCREEN_UV`)**: `False`

## Components & Parameters
- **Particle Emitters**: 0
- **Shaders**: 1
  - `VFX/BattleFXFree/BattleFXFree/assets/BinbunVFX_Vol2/BattleFX/shader/swing.gdshader` -> `vfx/shaders/battlefx_swing.vert.glsl`, `vfx/shaders/battlefx_swing.frag.glsl` (depth_buffer=False)
- **Generated Noise / Curve / Gradient LUTs**: 1
  - `procedural_noise` -> `textures/vfx/generated_luts/vfx_blank_swing_noise_1.png`
- **AnimationPlayer Tracks**:
  - `Animation_nc3hy`: length=`0.001s`
  - `main`: length=`0.5s`
  - `stop`: length=`0.001s`

## Three.js Reimplementation Notes
- Port `AnimationPlayer` uniform/scale/light keyframes to a Three.js `update(dt)` timeline controller.
- Bind generated noise/curve/gradient PNGs from `textures/vfx/generated_luts/` to `ShaderMaterial` uniforms.
