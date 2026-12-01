# License Audit Report

Strict rule enforced: assets without a verifiable license file are **excluded** from `Ready To Use` (`threejs_assets/ui/`).

| License Type | Files | Ready To Use Allowed | Source Packs |
|---|---:|:---:|---|
| `CC0-1.0` | 3063 | Yes | Enviroment/Stylized Nature MegaKit[Standard] (1), Player/KayKit_Adventurers_2.0_FREE, VFX/BattleFXFree, VFX/ElectricFXFree, VFX/ElementalMagicFXFree, VFX/ExplosionFXFree, VFX/FlameFXFree, VFX/HitFXFree, enemies/KayKit_Skeletons_1.1_FREE, resource/KayKit_Dungeon_Pack_1.1_FREE, resource/KayKit_RPGToolsBits_1.0_FREE, resource/KayKit_ResourceBits_1.0_FREE |
| `Craftpix Free License` | 154 | Yes | SkillIcon/Free 50 Aeromancer Skills, SkillIcon/Free Warlock Skills, SkillIcon/Free-RPG-Night-Elf-Skill-Icons |
| `missing_license_file` | 521 | No (Excluded) | 400 Sounds Pack/Card and Board, 400 Sounds Pack/Combat and Gore, 400 Sounds Pack/Environment, 400 Sounds Pack/Footsteps, 400 Sounds Pack/Human, 400 Sounds Pack/Items, 400 Sounds Pack/Machines, 400 Sounds Pack/Match Three, 400 Sounds Pack/Materials, 400 Sounds Pack/Musical Effects, 400 Sounds Pack/Other, 400 Sounds Pack/Retro, 400 Sounds Pack/UI, 400 Sounds Pack/Weapons, SkillIcon/BloodMage_Free, SkillIcon/EarthMage_Free, SkillIcon/FrostMage_Free, SkillIcon/Hunter_Free (1), UI/MedievalFantasyFree |

## Excluded / Unverified License Packs (Missing License File)
- `UI/MedievalFantasyFree` (3 PNGs — excluded from `ui/`)
- `SkillIcon/BloodMage_Free` (25 PNGs — excluded from `ui/`)
- `SkillIcon/EarthMage_Free` (25 PNGs — excluded from `ui/`)
- `SkillIcon/FrostMage_Free` (25 PNGs — excluded from `ui/`)
- `SkillIcon/Hunter_Free (1)` (25 PNGs — excluded from `ui/`)
- `400 Sounds Pack` (400 WAVs — organized into `audio/` per user request, flagged as `missing_license_file` in `metadata/audio_manifest.json` pending license verification)
