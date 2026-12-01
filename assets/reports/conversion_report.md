# Asset Pipeline & Conversion Report

## Summary Metrics
- **Total Files Scanned (`Desktop/game/assets/`)**: 3738
- **Ready-to-Use Runtime Files Copied**: 1093
- **Invalid / Incomplete Dependency Files**: 5 (3 `__MACOSX/._*.png` AppleDouble files + 2 showcase `.tscn` with missing PRO-tier refs)
- **Excluded due to Unknown License**: 118
- **3D Models in `threejs_assets/models/`**: 458 (10 rigged `.glb` characters/enemies + 448 `.gltf` environment/prop models)
- **Deduplicated Textures in `threejs_assets/textures/`**: 35 source textures/HDR + 208 generated procedural noise/curve/gradient PNGs
- **Animation Packs in `threejs_assets/animations/`**: 2 `.glb` packs (26 total `AnimationMixer` clips)
- **Audio Files in `threejs_assets/audio/`**: 400 validated WAV PCM files (`282` SFX, `7` Ambient, `111` Music/Stingers — organized from `400 Sounds Pack`; license unverified until `license.txt` is provided)
- **Font Files**: 0 (none present in source `assets/`)
- **VFX Effects**: 21 Godot VFX effects/materials analyzed (`1` convertible, `20` requires_reimplementation)

## Engineering Decisions
- **Format Selection**: Rigged characters & animations remain self-contained `.glb`. Shared-atlas environment & prop packs (`404+` `.gltf` models) preserve `.gltf` + `.bin` with deduplicated shared textures in `textures/` and rewritten relative URIs, avoiding ~350+ MB of duplicated texture blobs.
- **Deduplication**: Eliminated 516 exact duplicate source files (`.png`, `.mtl`, `.glb` animations, shared VFX assets) and skipped redundant `.fbx`/`.obj`/`.mtl`, marketing `samples/`/`Preview_*.jpg` renders, `.psd` source, and Godot `.import`/`.uid` cache files.
