# Ghi chú sửa lỗi theo bản phát hành

Mỗi bản một mục `## R<n>`. Ghi rõ: sửa gì, ở đâu, như thế nào, và còn gì chưa kiểm được.
Máy 2 đọc mục này cùng checklist trong `handoff/RELEASE.json`.

## R7

Ngày: 2026-12-06. Pack `mc_agents_of_the_moon_v74_lore_flag.pack`, 3.458.210.296 byte, SHA256 `cea1bb1cb00268a10ceae7843c45b14df731e6f8b3898b8375b24e1a71f3b943`.

**Sửa gì**
- BROWSER-CARD-001 (Building Browser không hiện thẻ unit cho các công trình riêng của Aulorian): **chưa sửa**. Bản này chỉ thêm probe chẩn đoán, chỉ đọc, để biết engine lọc mất unit ở bước nào.
- Gỡ chẩn đoán D5/D6 cũ. Chẩn đoán này bọc mọi listener và gắn `AddScriptEventReporter` vào nút Building Browser, nên có thể làm hỏng tooltip.

**Ở đâu**
- Chỉ đổi 1 payload: `script/campaign/mod/zzzzzzzzzzzzzzzzzzzzzz_mc_qa_runtime_state.lua`.
- Mã nguồn: `src/script/campaign/mod/zzzzzzzzzzzzzzzzzzzzzz_mc_qa_runtime_state.lua`.
- 5.542 payload còn lại giữ nguyên từng byte.

**Như thế nào**
- Giữ nguyên quy tắc chặn CAM-001: `CharacterSelected`/`UnitCreated` không có context `Pointer<EVENT>` thì bị bỏ. Giữ cả phần sửa `is_uicomponent`. Tắt log trace của tab Fleet.
- Probe chạy khi mở Building Browser, tối đa 3 lần mỗi phiên, và ghi các dòng `[MC_BROWSER_PROBE]` vào script_log:
  - `UnitList(...).Size` cho từng công trình đang hiển thị;
  - so sánh công trình riêng với công trình gốc, unit clone với unit gốc;
  - các component `unit_list` và thẻ unit thật đang có.
- Watcher gom mỗi lần chạy probe thành một bản ghi `BROWSER_PROBE` trong `AULORIAN_BUG_STATUS.txt`.

**Chưa kiểm được**
- Chưa chạy trong engine; chỉ có fixture Lua 5.1 và kiểm tra watcher offline.
- Probe không sửa lỗi; thẻ unit vẫn sẽ thiếu.

Chi tiết: `docs/BUILDING-BROWSER-UNITLIST-PROBE-DEC06.md`.

### R7-b (2026-12-06) — test tay, cùng pack R7

Không đổi pack. Kết quả probe R7: công trình riêng đã xây (Long Vi cấp 1) vẫn hiện thẻ, còn mọi công trình quân sự riêng **chưa xây** (`mc_arb_*`, `mc_agb_*`) đều trống. Dữ liệu tĩnh không thấy khác biệt. Cần Máy 2 test tay theo checklist mới trong `handoff/RELEASE.json`:
- BC-BUILT: xây Jade Barracks I (bản Aulorian) rồi xem Building Browser có hiện thẻ không;
- BC-NATIVE: đối chứng với faction Cathay gốc, xem Jade Barracks I chưa xây có hiện thẻ không.

## R8

Ngày: 2026-12-06. Pack `mc_agents_of_the_moon_v74_lore_flag.pack` (SHA256 ghi trong `handoff/RELEASE.json`).

**Sửa gì**
- BROWSER-CARD-001 (Building Browser không hiện thẻ unit cho công trình quân sự riêng của Aulorian): **thử sửa**. Nguyên nhân chưa được chứng minh, chỉ dựa trên một tương quan rõ ràng.
- Watcher: hết cảnh báo sai "Operational pack not found" trên Máy 2, vì giờ watcher tìm cả pack trong Steam Workshop.

**Ở đâu**
- Chỉ đổi 1 payload: `db/building_culture_variants_tables/zzzzzzzzzzzzzzzzzzzzzzzzz_mc_campaign_review`, từ 17 lên 72 dòng. Bảng nguồn: `build/browser-culture-variant-r8-dec06/authored/`.
- 5.542 payload còn lại giữ nguyên từng byte. Probe R7 và guard CAM-001 không đổi.
- Watcher: `tools/AulorianWatcher.Core.psm1` (`Get-AWWorkshopPack`, `Get-AWPackInfo`).

**Như thế nào**
- Probe R7 cho thấy chỉ các công trình có variant culture `wh3_main_cth_cathay` mới hiện thẻ: chuỗi Long Vi riêng và foreign slot gốc. 63 công trình riêng có unit chỉ có variant `mc_aulorians`, và tất cả đều trống thẻ, kể cả khi đã xây (Training Camp, Corral).
- Thêm 55 dòng variant `wh3_main_cth_cathay` cho 55 công trình riêng có unit. Mỗi dòng sao chép tên, icon và mô tả từ dòng `mc_aulorians` của chính công trình đó, `disables=false`. Đây là cách chuỗi Long Vi đang làm.
- Bỏ qua 3 tiger den (`mc_af_tiger_den_01..03`) vì chúng không có variant Aulorians, theo quyết định bỏ hổ trước đây.
- Phe Cathay gốc không xây được các chuỗi này, vì chúng dùng bộ cho phép xây `wh3_main_bas_cth`, còn chuỗi riêng nằm trong `mc_v74_complete_buildings`.
- Đã kiểm: RPFM roundtrip đủ 72 dòng; mã hóa lại bảng cũ cho ra dữ liệu giống hệt, chỉ khác GUID, và payload mới giữ GUID cũ; installer đọc lại mọi payload theo SHA.

**Chưa kiểm được**
- Chưa chạy trong engine. Nếu thẻ vẫn không hiện, giả thuyết culture variant là sai.
- Cần xem Building Browser có hiện đúng tên và icon Aulorian không, vì giờ mỗi công trình có hai variant.

## R9

Ngày: 2026-12-06. Pack `mc_agents_of_the_moon_v74_lore_flag.pack` (SHA256 ghi trong `handoff/RELEASE.json`).

**Sửa gì**
- BROWSER-CARD-001: **chưa sửa**. R9 là bản **test A/B**: cho riêng phe Moon xây được chuỗi **Jade Barracks gốc của Cathay**. Mục đích là tách xem lỗi nằm ở phe Moon hay ở các công trình bản sao riêng (`mc_arb_*`/`mc_agb_*`).
- Test đối chứng R8-b cho thấy Jade Barracks gốc hiện thẻ đầy đủ khi chơi Cathay, kể cả unit Aulorian. Bản sao riêng thì trống khi chơi Moon, dù dữ liệu khớp từng trường.

**Ở đâu**
- Đổi 2 payload, chỉ thêm dòng, không sửa hay xóa dòng nào:
  - `db/building_culture_variants_tables/zzzzzzzzzzzzzzzzzzzzzzzzz_mc_campaign_review`: thêm 3 dòng `wh3_main_cth_jade_barracks_1..3`, culture `mc_aulorians`, faction `cr_cth_agents_of_the_moon`, `disables=false` (tên/icon/mô tả chép từ dòng culture cũ). Dòng culture cũ vẫn `disables=true`, nên phe Compact vẫn không xây được.
  - `db/building_chain_availability_sets_tables/zzzzzzzzzzzzzzzzzzz_mc_v74_campaign_repair`: thêm 1 dòng `wh3_main_cth_jade_barracks` → `mc_v74_complete_buildings`.
- Các payload còn lại giữ nguyên từng byte, kể cả variant R8, probe R7 và guard CAM-001.
- Mã build: `build/browser-native-jade-r9-dec06/build_r9.py`.

**Như thế nào**
- Mã hóa lại bảng cũ bằng RPFM cho ra đúng dữ liệu đang có (chỉ khác GUID). Payload mới giữ GUID cũ, RPFM roundtrip khớp số dòng. Installer đọc lại SHA từng payload.

**Chưa kiểm được / lưu ý**
- Chưa chạy trong engine. Chưa chắc dòng variant theo faction có thắng dòng theo culture không; nếu Jade Barracks gốc không hiện ra trong danh sách xây thì test này không cho kết quả.
- Đây là thay đổi tạm để test, làm Moon có thêm một chuỗi công trình. Sẽ gỡ ở bản sau.
- Unit gốc Jade Warriors vẫn bị cấm với Moon; công trình gốc chỉ nên hiện bản Aulorian (`mc_aul_wh3_main_cth_inf_jade_warriors_0`...).

## R10

Ngày: 2026-12-06. Pack `mc_agents_of_the_moon_v74_lore_flag.pack` (SHA256 ghi trong `handoff/RELEASE.json`).

**Sửa gì**
- BROWSER-CARD-001: **test A/B cho nguyên nhân tìm được ở R9**, chỉ áp cho 1 chuỗi là Corral (cavalry).
- Giả thuyết: Building Browser chỉ hiện unit mà một cấp công trình **mở thêm** so với các công trình nâng cấp lên nó. Mỗi công trình riêng có đường nâng cấp từ công trình Cathay gốc (ví dụ Cavalry I gốc → Corral I riêng). Công trình gốc đã cho tuyển đúng các unit Aulorian đó, nên công trình riêng "không thêm gì" và bị trống thẻ. Cả 35 cấp công trình riêng có unit đều rơi vào trường hợp này.

**Ở đâu**
- Đổi 1 payload: `db/building_upgrades_junction_tables/zzzzzzzzzzzzzzzzzzzzzzzzz_mc_campaign_review`. Xóa 3 dòng, từ 28 còn 25:
  - `wh3_main_cth_cavalry_1 → mc_arb_609fc7bb79da16a9ac`
  - `wh3_main_cth_cavalry_2 → mc_arb_5ec5141f9a47ab6ad7`
  - `wh3_main_cth_cavalry_3 → mc_arb_e3285d3c354a36fb98`
- Giữ nguyên đường nâng cấp trong chính chuỗi Corral riêng (I → II → III), cũng như mọi chuỗi khác. Jade Barracks gốc của R9 vẫn còn.
- Mã build: `build/browser-upgrade-edge-r10-dec06/build_r10.py`.

**Như thế nào**
- Mã hóa lại bảng cũ bằng RPFM khớp dữ liệu đang có (chỉ khác GUID). Payload mới giữ GUID cũ; RPFM roundtrip đủ 25 dòng; installer đọc lại SHA từng payload.

**Chưa kiểm được / lưu ý**
- Chưa chạy trong engine.
- Nếu Corral hiện thẻ, nguyên nhân được xác nhận; khi đó sẽ sửa toàn bộ 54 đường nâng cấp, kèm script đổi các công trình gốc còn sót.
- Trong lúc test: một Cavalry gốc còn sót trong vùng của Moon (ở save cũ) sẽ không nâng cấp sang Corral riêng được nữa.

## R11

Ngày: 2026-12-07. Pack `mc_agents_of_the_moon_v74_lore_flag.pack` (SHA256 ghi trong `handoff/RELEASE.json`).

**Sửa gì**
- BROWSER-CARD-001: **sửa** cho các chuỗi quân sự riêng. Nguyên nhân đã được R10 xác nhận: Building Browser chỉ hiện unit mà một cấp công trình mở thêm so với các công trình nâng cấp lên nó, và đường nâng cấp từ công trình Cathay gốc làm mọi công trình riêng "không mở thêm gì".
- Gỡ phần test R9: Moon không xây được Jade Barracks gốc nữa.

**Ở đâu** (chỉ xóa dòng)
- `db/building_upgrades_junction_tables/zzzzzzzzzzzzzzzzzzzzzzzzz_mc_campaign_review`: xóa 12 đường nâng cấp gốc → riêng (Barracks/Jade Barracks, Gunners, Artillery, Celestial, Terracotta Road). Còn 13 dòng.
- `db/building_upgrades_junction_tables/zzzzzzzzzzzzzzzzzzz_mc_v74_migration`: xóa 3 đường nâng cấp Magic Tower gốc → tháp riêng. Còn 33 dòng.
- `db/building_culture_variants_tables/zzzzzzzzzzzzzzzzzzzzzzzzz_mc_campaign_review`: bỏ 3 dòng R9. Payload trở lại đúng từng byte như R8.
- `db/building_chain_availability_sets_tables/zzzzzzzzzzzzzzzzzzz_mc_v74_campaign_repair`: bỏ 1 dòng R9. Trở lại đúng bản trước R9.
- Corral đã sửa từ R10. Các payload khác giữ nguyên từng byte. Mã build: `build/browser-upgrade-edge-r11-dec07/build_r11.py`.

**Cố ý giữ lại**
- Đường nâng cấp từ công trình **chính** của thành (settlement major/minor, bastion, Wei-Jin) và từ **ruin**. Công trình chính không phá được, và chuỗi gốc bị khóa với Aulorian. Bỏ đường này có thể làm thành của Moon kẹt cấp, hoặc không xây lại được ruin.
  Hệ quả: cấp công trình chính riêng vẫn có thể không hiện thẻ. Long Vi cấp 1 vẫn hiện như cũ.
- Đường nâng cấp vào các công trình không cho unit (phòng thủ, tường, mỏ đá quý, allied outpost): bỏ đi cũng không giúp hiện thẻ.

**Như thế nào**
- Mã hóa lại từng bảng cũ bằng RPFM khớp dữ liệu đang có (chỉ khác GUID). Payload mới giữ GUID cũ; RPFM roundtrip khớp số dòng; installer đọc lại SHA từng payload.

**Chưa kiểm được / lưu ý**
- Chưa chạy trong engine.
- Công trình gốc còn sót ở vùng Moon (Barracks, Gunners, Artillery, Celestial, Magic Tower...) vẫn hoạt động và tuyển quân được, nhưng không nâng cấp sang bản riêng được nữa; muốn có bản riêng thì phá rồi xây lại.
- Nếu save cũ đang có Jade Barracks gốc xây từ lúc test R9, công trình đó vẫn còn trong save.

## R12

Ngày: 2026-12-07. Pack `mc_agents_of_the_moon_v74_lore_flag.pack` (SHA256 ghi trong `handoff/RELEASE.json`). Nội dung gameplay giống hệt R11; R12 chỉ giảm dung lượng.

**Sửa gì**
- PACK-SIZE-001 (nhóm A): bỏ 380 file / 628.4 MB model cũ đã bị thay hẳn. Pack giảm từ 3.458 GB xuống khoảng 2.83 GB.

**Ở đâu** (chỉ xóa payload, thư mục `variantmeshes/wh_variantmodels/`)
- `mc_da_lien/` 55 file, 236.8 MB: Đa Liên bản Neferata cũ. Đa Liên hiện dùng `mc_four_models/da_lien`.
- `edh/` 106 file, 104.4 MB: Heinrich/Sariwa cũ. Heinrich dùng `mc_compact_thieu_uy`, Sariwa dùng `mc_da_lien_v40`.
- `mc_mooncourt_lord/` 101 file, 97.6 MB: Zhao/Magister cũ. Hiện dùng `mc_four_models`.
- `mc_da_anh_v39/` 52 file, 81.8 MB và `mc_da_anh/` 25 file, 47.6 MB: Dạ Anh hiện dùng `mc_da_lien_soboro`.
- `mc_moonshadow_assassin/` 39 file, 60.1 MB: Moonshadow Assassin hiện dùng `mc_four_models`.
- `mc_zhao_v36/` 2 file, 0.09 MB: wsmodel mồ côi chỉ trỏ vào `mc_mooncourt_lord`.

**Như thế nào**
- Đối chiếu VMD hiện hành: không VMD nào trỏ vào các thư mục trên. Đồ thị tham chiếu (audit 06/12) xếp cả 380 file vào nhóm không tới được.
- Quét byte toàn bộ 2939 payload còn lại (DB, loc, Lua, XML, material, wsmodel, VMD, RMV2...), cả ASCII và UTF-16, `/` và `\`, không phân biệt hoa thường: 0 tham chiếu tới 7 thư mục. Không file nào trùng đường dẫn với file gốc của game hoặc dependency.
- Công cụ `tools/Install-Aulorian-Pack-Prune.py`: sao lưu đủ R11, chỉ viết lại index, chép nguyên từng byte mọi payload còn lại, đọc lại SHA từng payload, kiểm cú pháp Lua 5.1. Báo cáo `build/pack-prune-r12-dec07/verify.json` + `installation.json`.

**Chưa kiểm được / lưu ý**
- Chưa chạy trong engine. "Không có tham chiếu" là kết quả phân tích tĩnh: nếu có đường dẫn được ghép động lúc chạy thì sẽ lộ ra dưới dạng model vô hình, T-pose hoặc thiếu texture.
- Checklist R11-b (Compact và Cathay không tuyển được unit Aulorian) chưa test, nên được gộp vào R12.
- Nhóm B (biến thể Moonveil không chọn, texture Araby cũ của voi...) và nhóm C (texture trùng) chưa làm.
- Mọi người chơi multiplayer phải tải bản mới.
