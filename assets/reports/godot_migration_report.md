# Godot VFX Migration Report

- **Source VFX Packs**: 6 (`BattleFXFree`, `ElectricFXFree`, `ElementalMagicFXFree`, `ExplosionFXFree`, `FlameFXFree`, `HitFXFree` — all `BinbunVFX_Vol2`, CC0-1.0)
- **Total Godot Scenes & Materials Scanned**: 30 (20 effect `.tscn` + 1 `.tres` material + 7 showcase `.tscn` + 2 `scene_empty.tscn`)
- **Individual Effects / Materials Analyzed**: 21
- **Direct Convertible (`convertible`)**: 1
- **Requires Reimplementation (`requires_reimplementation`)**: 20
- **Converted GLSL Shader Pairs**: 42 (in `vfx/shaders/`)

## Individual Effects Breakdown

| ID | Name | Category | Status | Emitters | Shaders | Depth Buffer | Three.js Stack |
|---|---|---|---|---:|---:|:---:|---|
| `aura_001` | vfx_blank_charge | `aura` | `requires_reimplementation` | 1 | 2 | No | THREE.Points, THREE.BufferGeometry, THREE.ShaderMaterial, THREE.Mesh, Custom Timeline/Tween Controller |
| `slash_001` | vfx_blank_claw | `slash` | `requires_reimplementation` | 0 | 2 | No | THREE.Mesh, THREE.ShaderMaterial, Custom Timeline/Tween Controller |
| `aura_002` | vfx_blank_shield_01 | `aura` | `requires_reimplementation` | 1 | 4 | Yes | THREE.InstancedMesh, THREE.ShaderMaterial, THREE.Mesh, Custom Timeline/Tween Controller |
| `slash_002` | vfx_blank_slash | `slash` | `requires_reimplementation` | 1 | 2 | No | THREE.Points, THREE.BufferGeometry, THREE.ShaderMaterial, THREE.Mesh, Custom Timeline/Tween Controller |
| `slash_003` | vfx_blank_swing | `slash` | `requires_reimplementation` | 0 | 1 | No | THREE.Mesh, THREE.ShaderMaterial, Custom Timeline/Tween Controller |
| `lightning_001` | vfx_ball_lightning_01 | `lightning` | `requires_reimplementation` | 4 | 3 | Yes | THREE.Points, THREE.BufferGeometry, THREE.ShaderMaterial, THREE.InstancedMesh, Custom Timeline/Tween Controller, THREE.PointLight |
| `lightning_002` | vfx_zap_lightning_01 | `lightning` | `requires_reimplementation` | 6 | 5 | No | THREE.InstancedMesh, THREE.ShaderMaterial, Custom Timeline/Tween Controller, THREE.PointLight |
| `magic_001` | vfx_fire_area_01 | `magic` | `requires_reimplementation` | 1 | 3 | No | THREE.Points, THREE.BufferGeometry, THREE.ShaderMaterial, THREE.Mesh, Custom Timeline/Tween Controller |
| `magic_002` | vfx_fire_cast_01 | `magic` | `requires_reimplementation` | 0 | 1 | No | THREE.Mesh, THREE.ShaderMaterial, Custom Timeline/Tween Controller |
| `magic_003` | vfx_fire_projectile_01 | `magic` | `requires_reimplementation` | 1 | 4 | No | THREE.Points, THREE.BufferGeometry, THREE.ShaderMaterial, THREE.Mesh, Custom Timeline/Tween Controller, THREE.PointLight |
| `explosion_001` | vfx_air_explosion_01 | `explosion` | `requires_reimplementation` | 8 | 7 | No | THREE.Points, THREE.BufferGeometry, THREE.ShaderMaterial, THREE.InstancedMesh, Custom Timeline/Tween Controller, THREE.PointLight |
| `explosion_002` | vfx_ground_explosion_01 | `explosion` | `requires_reimplementation` | 8 | 7 | No | THREE.Points, THREE.BufferGeometry, THREE.ShaderMaterial, THREE.InstancedMesh, Custom Timeline/Tween Controller, THREE.PointLight |
| `explosion_003` | vfx_nuke_explosion_01 | `explosion` | `requires_reimplementation` | 5 | 5 | No | THREE.InstancedMesh, THREE.ShaderMaterial, THREE.Mesh, Custom Timeline/Tween Controller, THREE.PointLight |
| `fire_001` | vfx_basic_fire_01 | `fire` | `requires_reimplementation` | 1 | 2 | Yes | THREE.Points, THREE.BufferGeometry, THREE.ShaderMaterial, THREE.Mesh, Custom Timeline/Tween Controller, THREE.PointLight |
| `fire_002` | basic_fire_overlay_material | `fire` | `convertible` | 0 | 1 | No | THREE.Mesh, THREE.ShaderMaterial |
| `impact_001` | vfx_big_impact_01 | `impact` | `requires_reimplementation` | 5 | 5 | Yes | THREE.Points, THREE.BufferGeometry, THREE.ShaderMaterial, THREE.InstancedMesh, THREE.Mesh, Custom Timeline/Tween Controller, THREE.PointLight |
| `impact_002` | vfx_big_impact_02 | `impact` | `requires_reimplementation` | 5 | 4 | Yes | THREE.Points, THREE.BufferGeometry, THREE.ShaderMaterial, THREE.InstancedMesh, THREE.Mesh, Custom Timeline/Tween Controller, THREE.PointLight |
| `impact_003` | vfx_hit_01 | `impact` | `requires_reimplementation` | 3 | 4 | Yes | THREE.Points, THREE.BufferGeometry, THREE.ShaderMaterial, THREE.Mesh, Custom Timeline/Tween Controller, THREE.PointLight |
| `impact_004` | vfx_hit_02 | `impact` | `requires_reimplementation` | 3 | 3 | Yes | THREE.Points, THREE.BufferGeometry, THREE.ShaderMaterial, THREE.InstancedMesh, THREE.Mesh, Custom Timeline/Tween Controller, THREE.PointLight |
| `impact_005` | vfx_impact_01 | `impact` | `requires_reimplementation` | 5 | 4 | Yes | THREE.Points, THREE.BufferGeometry, THREE.ShaderMaterial, THREE.InstancedMesh, THREE.Mesh, Custom Timeline/Tween Controller, THREE.PointLight |
| `impact_006` | vfx_impact_02 | `impact` | `requires_reimplementation` | 5 | 4 | Yes | THREE.Points, THREE.BufferGeometry, THREE.ShaderMaterial, THREE.InstancedMesh, THREE.Mesh, Custom Timeline/Tween Controller, THREE.PointLight |

## Missing Dependencies Detected in Showcase Scenes
Showcase scenes reference PRO-tier effects excluded from the FREE packs; individual effect scenes have **0 missing dependencies**:
- `BattleFXFree/BattleFXFree/assets/BinbunVFX_Vol2/BattleFX/battle_fx_scene_free.tscn`: 1 missing PRO references (e.g., `res://assets/BinbunVFX_Vol2/BattleFX/effects/shield/vfx_blank_shield_02.tscn`)
- `ElectricFXFree/ElectricFXFree/assets/BinbunVFX_Vol2/ElectricFX/electric_scene_full.tscn`: 16 missing PRO references (e.g., `res://assets/BinbunVFX_Vol2/ElectricFX/effects/zap/vfx_zap_lightning_02.tscn`)
