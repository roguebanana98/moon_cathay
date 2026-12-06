R2 (06/12/2026): khởi tạo campaign state ở first tick; UI chờ `core:is_ui_created()` và callback 2 giây. Chỉ launcher tạo khi khởi động, panel tạo theo click; hủy handle/callback cũ theo vòng đời UI. Không còn XML UI tự dựng. Xem CRASH_R2.md; nguyên nhân crash và runtime vẫn chưa xác nhận.

# Hội đồng Moon — addon test đầu tiên

Phạm vi: chỉ phe `cr_cth_agents_of_the_moon`, culture `mc_aulorians`. Base vẫn là dependency read-only. Các payload private có tiền tố `mc_moon_council_`; không thay DB/Lua/model/UI của Aulorians gốc.

## Nội dung

- 11 ID ghế cố định, ghế Dạ Liên theo `mc_huyen_ve_quest_state_v25` chapter 2 thực tế và nhân vật unique; không tự spawn hoặc hoàn thành quest. Bốn cơ quan luôn có người, sáu core theo ownership trực tiếp của 19 region bindings.
- Uy tín 40/100/+2, vận động 12→15 hoặc 22→25 trong 5 lượt, cooldown 8, tối đa hai người kể cả vừa mất ghế.
- Biểu quyết đa tỉnh theo GDD: đa số tuyệt đối ghế đang tại vị; I theo từng tỉnh, lấy trị tuyệt đối lớn nhất, hòa lấy thấp hơn; OR các giới hạn chống. Phí 5 mỗi province, trả bù khi mở rộng, không hoàn, không thu lại khi resolve/load.
- Sáu policy, tối đa hai instance, một policy mỗi tỉnh; gia hạn từ hai lượt trước hết hạn, đủ điều kiện khi chốt. Snapshot phiếu và phí được lưu.
- Năm cam kết, hai suất pending/active; C chỉ phiên liên kết, cooldown sau kết thúc, deadline, chuỗi công vụ, thưởng/thất hứa/ngoại cảnh. Farm hoàn thành phải có event bắt đầu sau duyệt; sửa nhà chỉ snapshot có hư hại, tự phá nhà không được giả làm ngoại cảnh.
- Lịch sử 20 phiên/50 sự kiện; dedup command và battle, save schema 2 trong key GDD `mc_moon_council_v1`; schema không hiểu thì khóa, không tự reset.
- AI xét tập tỉnh tới hạn mức, chi phí vận động thấp nhất đủ phiếu và dự trữ 10; chỉ hứa miễn huy động/nhượng thuế hợp lệ. Utility là heuristic deterministic theo Control, tier, đe dọa và corruption; không dùng RNG/thời gian thực.
- Giao diện đủ 11 ghế, trang soạn/xem phiếu/vận động/cam kết/lịch sử; chữ card rút gọn ở viewport nhỏ, chi tiết giữ trong trang đại diện.

## Binding effect

Control/growth/cap tuyển và chống hero sao chép junction native tương ứng. Farm và cảng dùng building sets riêng. Giảm giá tuyển dùng roster professional hiện hành, gồm bộ binh/cavalry và counterpart native của quân cũ; không gồm Levy/RoR/voi/quái/pháo/nhân vật. Longma nằm trong bộ cavalry hiện hành, không dùng `war_beast` để loại cavalry vì cả Jade Lancers cũng có category đó trong DB.

Đánh đổi “thuế” dùng native modifier thu nhập công trình trong faction-province, không trừ vàng trực tiếp. Nghi lễ dùng native Untainted/corruption commandment reduction -2 tới các influence hỗ trợ; không giảm thẳng 2% corruption. Farm/magic institute đối chiếu đúng building keys: không dùng superchain “worship” để suy ra tín ngưỡng vì Cathay artillery cũng dùng nó.

Bố phòng: bundle kinh tế theo faction-province, bundle replenishment riêng đi theo CQI army có commander trên đất; refresh khi di chuyển/lên bờ/lên tàu. Các bundle được gỡ rồi tái tạo từ state, không cộng dồn, không vượt sang chủ mới.

## An toàn context và state

Không gọi getter model tại load file/UICreated, không đăng ký CharacterSelected, không ghi đè validator hoặc script gốc. Khởi tạo sau first campaign tick; input qua `CampaignUI.TriggerCampaignScriptEvent`, kiểm đúng faction CQI/lượt/sequence rồi tính lại eligibility. Không có timer thực thay đổi state chiến dịch.

Persist kết quả logic trước khi đồng bộ effect để lỗi binding không làm reload thu tiền/biểu quyết lần nữa. Lỗi binding khóa input và ghi log `[Moon Council]`; không fail-open. Các thay đổi quan trọng phải xác minh tiếp trong engine theo TEST_GUIDE.

## Build lại

Chạy Python trong `tools/build.py`; cần công cụ máy hiện tại ghi trong `tools/packlib.py`. Build sinh Lua data/effect và TSV, kiểm tra hai template UI native tồn tại (không đóng gói UI XML); chạy test; tạo pack trong build/release, roundtrip DB/loc, đọc lại payload, rồi chép sang dist. Không có bước install vào game. `tools/validate_references.py` bổ sung đối chiếu source keys/core IEE và phân loại diagnostics.
