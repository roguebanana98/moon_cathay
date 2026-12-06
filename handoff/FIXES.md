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
