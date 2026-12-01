# PROMPT: WORLDSTORIES - GAME 3D MMORPG (THREE.JS) - BẢN HOÀN CHỈNH

> Dán toàn bộ nội dung bên dưới (từ "VAI TRÒ" đến "ĐẦU RA MỖI GIAI ĐOẠN") vào AI. Có thể sửa dòng bối cảnh theo ý bạn. Phần "Hướng dẫn sử dụng" ở cuối file không cần dán.

---

# VAI TRÒ

Bạn là lập trình viên game senior (Three.js) kiêm biên kịch game. Hãy xây dựng game 3D MMORPG chạy trên trình duyệt tên **"WorldStories"**, thể loại/bối cảnh: **fantasy châu Âu thơ mộng, một thành bang tự do trên đồi bên hồ, đồng cỏ gió lộng, văn hóa gắn với gió và tự do; mối đe dọa là một lời nguyền lạnh giá lan từ dãy núi tuyết phía bắc**. Bối cảnh, tên riêng, địa danh và nhân vật phải hoàn toàn NGUYÊN BẢN (không dùng tên, nhân vật, asset hay nhạc của bất kỳ game có sẵn nào).

# CÁCH LÀM VIỆC (quan trọng nhất)

Làm theo GIAI ĐOẠN. Mỗi lượt chỉ làm đúng 1 giai đoạn rồi DỪNG và chờ tôi duyệt:

- **GĐ0**: Viết Story Bible (chỉ văn bản, chưa code) → tôi chốt
- **GĐ1**: Nền tảng (nhân vật, camera, terrain, texture, asset, loading, debug)
- **GĐ2**: Chiến đấu (quái, AI, kỹ năng, VFX, chỉ số, cấp độ)
- **GĐ3**: Tiến trình (item, loot, NPC, shop, quest, hội thoại)
- **GĐ4**: Chiều sâu (talent, chế tạo, dungeon, danh tiếng, nhiều kết thúc)
- **GĐ5**: Online (multiplayer, chat, party)
- **GĐ6**: Hoàn thiện (lưu game, UI, tối ưu, credits)

Quy tắc:

- Không viết lại phần đã chạy tốt. Khi sửa chỉ đụng đúng hàm liên quan và nêu rõ file/hàm đã đổi.
- Tuân thủ Story Bible, không tự đổi lore.
- Cuối mỗi giai đoạn: liệt kê "cách tự kiểm tra" (checklist 5-8 mục) và các giới hạn đã biết.
- Nếu một giai đoạn quá lớn cho một lượt, tự đề xuất chia nhỏ (VD GĐ2a, GĐ2b) và hỏi tôi.

# CÔNG NGHỆ

- Three.js (ES modules) + GLTFLoader + SkeletonUtils. HTML/CSS overlay cho UI.
- Chạy được khi mở trực tiếp trên trình duyệt hoặc dán vào Google AI Studio.
- Nếu bắt buộc một file duy nhất: chia code thành các class/section có tiêu đề rõ ràng theo module bên dưới. Nếu được nhiều file: tách theo module.
- Multiplayer: Firebase Realtime Database (từ GĐ5).
- Không dùng thư viện nặng khác.

# KIẾN TRÚC

- Module: Assets, Player, World, NPC, Combat, Skills, VFX, Inventory, Quest, Dialogue, Story, Network, UI, Save.
- Game loop dùng delta time; mỗi hệ thống có `update(dt)`.
- Event bus để module giao tiếp (VD `emit("enemyKilled", {id})` → Quest, Loot, EXP tự lắng nghe), không gọi chéo trực tiếp.
- Mọi dữ liệu (item, quest, skill, quái, hội thoại, lore, VFX) nằm trong file/object config riêng. Thêm nội dung không cần sửa logic.
- Lưu game có `saveVersion` để nâng cấp sau này không hỏng save cũ.
- Comment tiếng Việt ở phần quan trọng.

# ASSET (import từ GitHub)

- Model `.glb/.gltf` qua GLTFLoader; texture và âm thanh cũng từ GitHub.
- Dùng jsDelivr: `https://cdn.jsdelivr.net/gh/{user}/{repo}@{tag-hoặc-commit}/{path}`
- BẮT BUỘC ghim tag/commit, không dùng `@main`.
- Một file `assets.config.js` là bảng tra duy nhất, ví dụ:

```js
export const ASSETS = {
  base: "https://cdn.jsdelivr.net/gh/USER/REPO@v1.0",
  models: {
    warrior: { path: "/models/warrior.glb", height: 1.8, rotationOffset: 0 },
    wolf:    { path: "/models/wolf.glb",    height: 0.9, rotationOffset: Math.PI }
  },
  textures: { grass: "/tex/grass.jpg" },
  audio: { bgm_town: "/audio/town.mp3" },
  animMap: { warrior: { idle: "Idle", walk: "Walk", attack: "Slash", die: "Death" } },
  sockets: { warrior: { hand_R: "mixamorigRightHand", head: "mixamorigHead" } }
};
```

- AssetManager: preload có thanh tiến trình, cache, dùng `clone()` (SkeletonUtils cho model có xương) hoặc InstancedMesh cho cây/quái số lượng lớn.
- Fallback: load lỗi → thay bằng hình khối cùng kích thước + `console.warn`, game vẫn chạy.
- AnimationMixer, map tên clip qua `animMap` vì mỗi model đặt tên khác nhau.
- Màn hình Credits đọc từ config: tên asset, tác giả, license (CC0/CC-BY).

# PHONG CÁCH THIẾT KẾ MAP (lấy cảm hứng Mondstadt trong Genshin Impact, làm bản NGUYÊN BẢN)

Mục tiêu: cảm giác một thành bang châu Âu trung cổ thơ mộng, rộng thoáng, nhiều gió, sáng và ấm áp, đi bộ khám phá vui mắt. Chỉ mượn **tinh thần và bố cục**, không sao chép tên, bản đồ chính xác, công trình đặc trưng hay asset của game gốc.

## 1. Phong cách hình ảnh (anime / hand-painted)

- Shading dạng toon: `MeshToonMaterial` với `gradientMap` 3-4 bậc sáng (hoặc ShaderMaterial tương đương), bóng đổ mềm màu xanh tím nhạt thay vì đen.
- Viền (outline) mảnh cho nhân vật/quái bằng kỹ thuật inverted hull (mesh nhân bản, mặt lật, scale nhẹ, màu tối). Không viền cho địa hình và cây xa.
- Texture vẽ tay, độ tương phản vừa phải, màu tươi nhưng không gắt: cỏ xanh lục tươi, trời xanh nhạt pha trắng, mái ngói cam/đỏ gạch, tường kem, đá xám ấm.
- Ánh sáng: DirectionalLight ấm + HemisphereLight trời xanh/đất xanh lá; sương mù xa mỏng, màu xanh nhạt tạo chiều sâu; god-rays/bloom nhẹ vào lúc bình minh và hoàng hôn.
- Bầu trời nhiều mây dạng sprite/shader trôi chậm; ban đêm có sao và trăng lớn.
- Dùng asset low-poly/stylized (VD các pack CC0 như Quaternius, Kenney); không dùng asset ripped từ game khác.

## 2. Bố cục thế giới (3 vùng, độ khó tăng dần)

| Vùng | Bối cảnh | Cấp | Đặc điểm |
|---|---|---|---|
| **A. Thành bang tự do + đồng cỏ** | Thành phố trên đồi cạnh hồ, đồng cỏ rộng bao quanh | 1-15 | Safe zone ở trung tâm, quái hiền, nhiều NPC, hướng dẫn người chơi |
| **B. Rừng, hồ, vách đá, tàn tích** | Rừng thưa, bờ hồ, cầu đá, tháp canh đổ nát, hang động | 15-30 | Dungeon đầu tiên, phe phái tranh chấp, lore cổ |
| **C. Dãy núi tuyết** | Sườn núi phủ băng, rừng thông, đền đá cổ | 30-50 | Nơi phát ra lời nguyền, boss cuối, thời tiết bão tuyết |

- Bản đồ khoảng 1.5-2 km mỗi chiều, người chơi đi từ A tới C trong 20-30 phút chạy bộ.
- Mỗi điểm cao (đồi, tháp, đỉnh vách) phải nhìn thấy một **địa danh lớn ở xa** làm điểm định hướng; luôn có lý do để leo lên (rương, cảnh đẹp, lore).

## 3. Thiết kế thành bang (khu trung tâm, safe zone)

- Thành xây trên một ngọn đồi, đường lát đá uốn lượn lên dốc, bậc thang và cầu thang đá nối các tầng.
- Công trình kiểu châu Âu trung cổ: nhà khung gỗ tường kem, mái cam/đỏ gạch, ống khói, ban công hoa; **nhà thờ/đại sảnh trung tâm** có tháp cao nhìn thấy từ xa; quảng trường có đài phun nước và tượng.
- **Cối xay gió** và cờ/biểu ngữ phất phơ ở nhiều điểm (chủ đề "gió" của thành bang), cánh quạt quay theo gió.
- Có quán rượu, chợ, xưởng rèn, thư viện, bến thuyền bên hồ, tường thành và cổng.
- Cây cổ thụ lớn đặc biệt bên rìa thành làm biểu tượng của thế giới.
- Mỗi công trình có chỗ đứng cho NPC (thợ rèn, thương nhân, người gác quest), hoa/chậu cây/thùng gỗ/lồng đèn rải ngẫu nhiên để thành có hồn.

## 4. Địa hình & thiên nhiên

- Đồi lăn nhẹ nối tiếp bằng noise nhiều tầng (low-frequency cho đồi, high-frequency nhỏ cho độ gồ ghề), vách đá dựng đứng quanh hồ và thung lũng.
- Cỏ dày bằng InstancedMesh, **lay động theo gió** bằng vertex shader (uniform `uTime`, biên độ theo độ cao ngọn cỏ); hoa dại rải thành mảng màu.
- Cây lá rộng và thông, tán dạng khối low-poly bo tròn, lay nhẹ theo gió.
- Hồ lớn có bờ cát, đá, cây lau; sông nhỏ chảy ra từ vách; thác nhỏ ở vách đá.
- Vùng tuyết: texture tuyết/băng, hạt tuyết rơi, sương mù đặc hơn, thời tiết đổi theo cao độ.

## 5. Hệ thống "gió" (điểm nhấn nhận diện)

- Biến gió toàn cục `Wind.dir`, `Wind.strength` đổi chậm theo thời gian; mọi thứ dùng chung: cỏ, cây, cờ, vải, tóc/áo nhân vật, cối xay.
- Hạt lá/cánh hoa bay theo chiều gió quanh người chơi (pool, tối đa vài trăm hạt).
- Âm thanh môi trường: tiếng gió thay đổi theo độ cao, chuông nhà thờ, tiếng suối/hồ, chim hót ban ngày, dế ban đêm.
- Tùy chọn (làm ở GĐ4 nếu thích): cơ chế lướt/nhảy cao nhờ gió từ các **luồng gió** đặt sẵn trên bản đồ, dẫn đến khu vực ẩn.

## 6. Điểm tham quan & khám phá

- Mỗi vùng có ít nhất: 3 tàn tích có lore, 5 rương/kho báu giấu, 2 điểm ngắm cảnh, 1 hang/dungeon nhỏ, vài NPC kể chuyện ngẫu nhiên.
- Các điểm này cũng là "điểm dịch chuyển nhanh" (waypoint) mở khóa khi tới lần đầu; có minimap/bản đồ lớn hiện các điểm đã khám phá.
- Âm nhạc theo vùng và theo thời gian trong ngày (sáng, trưa, đêm), nhẹ nhàng, nhạc cụ acoustic (đàn dây, sáo, accordion); dùng nhạc CC0/được cấp phép, không dùng nhạc từ game khác.

# ĐỒ HỌA: TEXTURE, WORLD MESH, VFX (bắt buộc chính xác)

## 1. Nguyên tắc chống lệch (áp dụng cho MỌI hệ thống)

- **Một nguồn sự thật về độ cao**: hàm `World.getHeightAt(x, z)` (từ heightmap/noise). Terrain, cây, nhà, NPC, quái, người chơi, loot, VFX chạm đất ĐỀU đặt `y` bằng hàm này. Cấm hardcode `y`.
- **Một đơn vị duy nhất**: 1 đơn vị Three.js = 1 mét. Nhân vật cao ~1.8, cửa ~2.2.
- Mọi model sau khi load phải chuẩn hóa: scale theo chiều cao mục tiêu trong config, đưa pivot về chân (Box3: `min.y = 0`), xoay đúng hướng nhìn theo một quy ước duy nhất, có tham số `rotationOffset` cho model lệch hướng.
- Hitbox/va chạm tính từ Box3 đã chuẩn hóa, không dùng số cố định.
- **Chế độ debug (phím F3)**: hiện AxesHelper, Box3Helper, vị trí socket VFX, bán kính aggro/skill, lưới ô terrain, FPS, số draw call.

## 2. Texture (không mờ, không sai màu, không giãn)

- Color/albedo: `texture.colorSpace = THREE.SRGBColorSpace`. Normal/roughness/metalness/AO/height: để linear (`NoColorSpace`).
- `renderer.outputColorSpace = SRGBColorSpace`, bật `ACESFilmicToneMapping`.
- `wrapS = wrapT = RepeatWrapping` cho texture lặp; `texture.repeat` tính theo kích thước thực (VD 1 tile = 4m → repeat = kích thước / 4).
- `anisotropy = renderer.capabilities.getMaxAnisotropy()`, bật mipmap.
- Kích thước texture là lũy thừa của 2 (512/1024/2048), tránh lớn hơn 2048.
- PBR đầy đủ nếu có: map, normalMap, roughnessMap, aoMap (cần UV2/UV1 cho aoMap).
- Model GLB đã có material: giữ nguyên, chỉ chỉnh `envMapIntensity`, không thay texture.
- Texture lỗi/không load: dùng texture caro (checker) làm fallback, log cảnh báo.

## 3. World mesh (địa hình và môi trường liền mạch)

- **Terrain**: PlaneGeometry chia lưới (VD 256x256), dịch đỉnh theo heightmap, gọi `computeVertexNormals()` sau khi dịch.
- Phủ texture theo độ cao/độ dốc bằng splat blending (ShaderMaterial hoặc `onBeforeCompile`): cỏ, đất, đá, cát/tuyết; đường mòn quanh thị trấn.
- **Chia chunk** (VD 64x64m), chỉ render chunk gần camera. Các chunk dùng chung `getHeightAt` nên mép chunk KHÔNG hở, KHÔNG lệch (đỉnh biên trùng nhau).
- **Nước**: mặt phẳng có shader/animated normal, trong suốt, ở `y` = mực nước cố định; bờ nước có texture ướt; nhân vật bơi/đi chậm khi dưới mực nước.
- **Cây/đá/cỏ**: InstancedMesh, đặt bằng `getHeightAt`, xoay và scale ngẫu nhiên nhẹ, tránh mọc trên nước, đường, nhà (dùng mask).
- **Công trình**: pivot ở chân, nền san phẳng terrain quanh chân công trình.
- **Bầu trời**: skybox/gradient shader + mặt trời/mặt trăng theo chu kỳ ngày đêm; DirectionalLight xoay theo giờ; fog đổi màu theo khu vực.
- **Bóng**: shadow map chỉ quanh người chơi (shadow camera bám theo), chỉnh `bias/normalBias` để không răng cưa hoặc "peter-panning" (bóng tách khỏi vật).
- **Khu vực**: 3 vùng A/B/C và thành bang safe zone theo mục "PHONG CÁCH THIẾT KẾ MAP"; ranh giới theo config tọa độ, đổi nhạc + fog + màu khi vào.
- **Phong cách VFX**: dạng anime (hạt sáng, vệt kiếm mềm, vòng phép phát sáng), dùng màu bão hòa vừa phải theo hệ nguyên tố/lớp nhân vật, nhất quán với phong cách toon của map.

## 4. VFX (đúng vị trí, đúng kích thước, đúng thời điểm)

- Gắn VFX vào **socket**, không gắn vào tọa độ cố định: tạo Object3D "socket" làm con của xương bằng `model.getObjectByName(tênXương)`, tên xương lấy từ `sockets` trong config. Skill bắn ra từ socket tay/vũ khí; hiệu ứng trúng đòn ở điểm va chạm của mục tiêu.
- Hiệu ứng theo nhân vật (buff, aura): thêm làm con của model (local space). Hiệu ứng thả trong thế giới (nổ, khói, vùng AoE): world space, `y = getHeightAt(x, z) + offset nhỏ`.
- Kích thước VFX nhân với hệ số scale của model đã chuẩn hóa.
- Particle: dùng Points hoặc InstancedMesh + **object pool** (tái sử dụng, không `new` trong update); sprite luôn billboard về camera.
- Vật liệu VFX: `transparent = true`, `depthWrite = false`, `AdditiveBlending` cho lửa/phép, `NormalBlending` cho khói; `renderOrder` cao hơn vật thể thường để không nhấp nháy/xuyên sai.
- Vùng AoE hình tròn: decal/vòng nằm sát đất, bám độ cao terrain (nâng 0.02m + `polygonOffset`, hoặc chia lưới vòng và áp `getHeightAt`).
- Đạn/phép bay: di chuyển bằng delta time, hướng từ socket tới điểm đích đã khóa; hết thời gian sống hoặc trúng mục tiêu → trả về pool.
- Đồng bộ với animation: kích hoạt VFX bằng mốc thời gian của clip (VD tại 40% clip attack). Config: `{ clip, triggerAt, vfx, socket }`.
- Multiplayer: chỉ gửi "sự kiện" (skillId, vị trí, hướng), mỗi client tự dựng VFX; không đồng bộ từng hạt.
- VFX luôn có thời gian sống + dispose; giới hạn tổng số hạt (VD 2000).

# CỐT TRUYỆN (GĐ0: Story Bible, ngắn gọn)

- Bối cảnh + xung đột cốt lõi (1 đoạn).
- Lịch sử/lore: 3-5 sự kiện lớn định hình thế giới.
- 3 phe phái: mỗi phe có mục tiêu, lý tưởng, điểm mù (không phe nào tuyệt đối tốt/xấu).
- Phản diện chính: động cơ dễ hiểu, có lúc người chơi đồng cảm.
- Cốt truyện 3 hồi:
  - Hồi 1 (cấp 1-15): biến cố cá nhân, lộ mối đe dọa.
  - Hồi 2 (cấp 15-30): lật ngược tình thế, sự thật, phản bội.
  - Hồi 3 (cấp 30-50): đối đầu cuối, lựa chọn quyết định.
- Mỗi lớp có chuyện khởi đầu riêng, hội tụ về cốt truyện chính.
- 5 địa danh chính, 8-10 NPC then chốt (tên, tính cách, vai trò).
- Plot twist chính và 3 kết thúc, mỗi kết thúc gắn điều kiện cụ thể (danh tiếng phe / lựa chọn then chốt).

# HỆ THỐNG KỂ CHUYỆN

- Hội thoại dạng cây lựa chọn (dialogue tree), dữ liệu trong config.
- Story flags lưu vào save: thế giới nhớ lựa chọn của người chơi.
- Danh tiếng 3 phe: ảnh hưởng giá shop, quest mở khóa, thái độ NPC, kết thúc.
- Cutscene nhẹ: camera chuyển cảnh + hộp thoại + đổi nhạc (cho boss, plot twist), có nút bỏ qua.
- Lore rải trong thế giới (sách, nhật ký, bia đá) đọc bằng phím E; sưu tập đủ bộ mở khóa phần thưởng/hầm bí mật.
- Kể chuyện bằng môi trường: làng bỏ hoang, chiến trường cũ, dấu vết sự kiện.
- Quest 3 loại: Chính tuyến / Phe phái / Phụ (mỗi quest phụ có ít nhất 1 tình huống đạo đức hoặc bất ngờ).
- 2-3 companion: tính cách riêng, bình luận theo bối cảnh, có quest riêng, có thể rời đi nếu bị phản bội.

# HỆ THỐNG CỐT LÕI

1. **Nhân vật**: WASD, chuột xoay camera góc nhìn thứ ba, nhảy, chạy nhanh (stamina).
2. **3 lớp**: Chiến binh / Pháp sư / Cung thủ, khác chỉ số + kỹ năng + chuyện khởi đầu.
3. **Chiến đấu**: click chọn mục tiêu (target lock), đánh thường, 4 kỹ năng (phím 1-4), cooldown, mana/stamina, thanh máu trên đầu mục tiêu, số damage bay lên.
4. **Chỉ số/cấp độ**: HP, MP, ATK, DEF, Crit; EXP, lên cấp (tối đa 50), điểm cộng chỉ số.
5. **Quái + AI**: spawn theo vùng, idle → chase → attack → return, respawn sau X giây, elite và boss có kỹ năng riêng, boss nhiều giai đoạn.
6. **Vật phẩm/trang bị**: túi đồ (grid), kéo thả, 6 ô trang bị, độ hiếm (thường/hiếm/sử thi).
7. **Loot**: quái chết rơi đồ theo tỉ lệ, nhặt bằng phím F.
8. **NPC + kinh tế**: thương nhân, vàng, mua/bán.
9. **Thế giới**: theo mục "PHONG CÁCH THIẾT KẾ MAP" và "ĐỒ HỌA" (thành bang trên đồi, đồng cỏ gió lộng, rừng-hồ-tàn tích, núi tuyết; terrain chunk, nước, cây, ngày đêm, safe zone).
10. **Chiều sâu**:
    - Cây talent (3 nhánh/lớp, mỗi nhánh đổi lối chơi rõ rệt).
    - Nghề phụ: thu thập + chế tạo (item chế tạo có thể mạnh hơn rơi đồ).
    - Dungeon có cơ chế (câu đố, bẫy, boss nhiều giai đoạn).
    - Sự kiện thế giới ngẫu nhiên (quái tấn công thị trấn, thương đoàn bị cướp, thời tiết).
    - Thế giới phản ứng: giết thủ lĩnh phe nào thì lính phe đó truy đuổi; thị trấn đổi theo tiến độ truyện.
    - Thành tựu gắn với khám phá/lựa chọn/lore; endgame (dungeon khó, boss thế giới).
11. **Multiplayer**: thấy người chơi khác (tên + thanh máu), chat thế giới, đồng bộ vị trí/hoạt ảnh bằng nội suy; gửi vị trí ~10 lần/giây và chỉ khi thay đổi; mỗi phòng tối đa 12-20 người; xóa dữ liệu người chơi khi rời.
12. **Xã hội**: bạn bè, party (chia EXP).
13. **Lưu game**: tự lưu nhân vật, túi đồ, quest, story flags, danh tiếng lên Firebase (và localStorage khi offline).
14. **UI/HUD**: HP/MP/EXP, thanh kỹ năng, minimap, bảng nhân vật, túi đồ, nhật ký quest + lore, cửa sổ chat, menu cài đặt (âm lượng, đồ họa).

# HIỆU NĂNG

- Mục tiêu 60 FPS trên laptop thường.
- Instancing cho cây/quái; giới hạn draw call; LOD hoặc ẩn vật thể xa.
- Không tạo object mới trong vòng update (dùng pool).
- Dispose geometry/material/texture khi bỏ.

# CHECKLIST KIỂM TRA ĐỒ HỌA (bắt buộc cuối mỗi giai đoạn có liên quan)

- [ ] Chân nhân vật/quái/NPC chạm đúng mặt đất trên đồi, dốc, bậc thang
- [ ] Cây, đá, nhà không lơ lửng hay chìm xuống đất
- [ ] Mép giữa các chunk terrain không có khe hở, texture không lệch đường nối
- [ ] Texture không bị kéo giãn, không ám tím/xám, không rỗ (moiré) ở xa
- [ ] VFX phát ra đúng tay/vũ khí khi đánh, theo sát khi nhân vật chạy
- [ ] AoE nằm sát mặt đất đồi, không chìm hoặc lơ lửng
- [ ] Bóng đổ dính chân vật thể, không bị tách ra
- [ ] Bật F3: hitbox và socket khớp với model thật
- [ ] Giữ từ 60 FPS khi nhiều VFX cùng lúc
- [ ] Shading toon và viền nhân vật đồng nhất, không viền lỗi/đứt nét
- [ ] Cỏ, cây, cờ, cối xay lay động cùng một hướng gió
- [ ] Từ thành bang nhìn thấy được địa danh lớn ở xa (tháp, cối xay, núi tuyết)
- [ ] Đường lát đá, bậc thang trong thành không bị chìm/lơ lửng so với terrain
- [ ] Tên riêng, địa danh, asset, nhạc đều nguyên bản hoặc có license rõ ràng

# ĐẦU RA MỖI GIAI ĐOẠN

1. Code chạy được.
2. Tóm tắt đã làm gì.
3. Checklist tự kiểm tra.
4. Giới hạn đã biết.
5. Hỏi tôi duyệt trước khi sang giai đoạn kế.

**Bây giờ hãy bắt đầu với GĐ0 (Story Bible).**

---

# HƯỚNG DẪN SỬ DỤNG (không cần dán)

## Quy trình

1. Dán prompt (đã điền sẵn tên WorldStories và bối cảnh, bạn có thể sửa) → AI viết Story Bible (GĐ0). Đọc, chỉnh, chốt.
2. Nhắn: *"Chốt Story Bible. Làm GĐ1."* Test theo checklist, sửa lỗi rồi mới sang GĐ2.
3. Mỗi giai đoạn sau nhắc lại: *"Giữ nguyên phần đã chạy, tuân thủ Story Bible."*

## Mẫu sửa lỗi (ngắn, đúng chỗ)

- *"Quái chìm nửa người khi lên đồi. Chỉ sửa chỗ đặt y của quái, dùng getHeightAt, không đụng phần khác."*
- *"Lửa của skill bắn ra từ rốn thay vì tay phải. Chỉ sửa socket hand_R trong config."*
- *"Thêm 5 quest mới vào file config quest, không sửa logic."*

## Lưu ý

- Chọn asset nhẹ (mỗi file `.glb` nên dưới ~10MB), test link jsDelivr trên trình duyệt trước khi ghi vào config.
- Mở file `.glb` bằng gltf viewer để lấy đúng tên xương và tên animation, rồi điền `sockets` và `animMap`.
- Fork repo asset về tài khoản của bạn và ghim tag, để repo gốc bị xóa cũng không hỏng game.
- Kiểm tra license (CC0/CC-BY) của asset và ghi credit.
- Firebase Realtime Database không có server xác thực nên có thể bị gian lận. Chấp nhận được cho game vui/thi, không phù hợp cho kinh tế thật.
