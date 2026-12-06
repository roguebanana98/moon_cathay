# Hội đồng Moon — bản R2 xử lý hướng nghi vấn UI

Người dùng báo bản R1 crash ngay khi vào bản đồ chiến dịch trên máy khác. Không có log/dump của lần crash đó. Chưa xác nhận nguyên nhân, chưa coi lỗi đã giải quyết.

## Bản dùng để test

`H:\moon_council\dist\mc_moon_council_dev.pack`

R2 thay phần khởi tạo UI: bỏ toàn bộ ba XML tự dựng, dùng template native có trong game, đợi UI được tạo và callback trễ 2 giây. Ban đầu chỉ tạo nút; panel chỉ tạo khi bấm. UI bị hủy sẽ xóa handle lưu và hủy hiệu lực callback cũ. Thời gian xuất hiện thực tế phụ thuộc lịch callback của engine.

1. Tắt game trên máy test. Thay addon cũ bằng file R2 trên; chỉ bật **một bản Hội đồng**, cùng mod tổng Aulorians và dependency của nó.
2. Vào campaign Agents of the Moon bằng save test riêng. Kiểm tra vào được bản đồ chưa; đợi khoảng 2 giây xem nút Hội đồng Moon xuất hiện.
3. Bấm nút, kiểm tra panel mở được và biểu quyết thử. Phân biệt rõ crash trước khi có nút, sau khi có nút, hay khi bấm mở.
4. Nếu R2 vẫn crash khi vào bản đồ: tắt R2, dùng **chỉ** `H:\moon_council\dist\diagnostics\mc_moon_council_diag_no_ui.pack` cùng base. Không bật hai addon Hội đồng cùng lúc. Bản chẩn đoán không có nút/panel là đúng thiết kế; nó vẫn chạy backend/effects/DB giống R2.

Nếu bản không UI vào được bản đồ còn R2 không vào được, nhánh UI tiếp tục là nghi vấn. Nếu cả hai cùng crash, cần điều tra backend/DB/khởi tạo hoặc tương tác base; chưa thể quy lỗi cho UI. Sau thử nghiệm dùng lại save trước test khi đổi biến thể; không lưu đè campaign chính.

## Phạm vi và bằng chứng

101 hàng DB/loc tương đương R1; ba Lua data/effects/model giữ nguyên từng byte. Chỉ hai script campaign startup/UI thay đổi; ba XML bỏ khỏi pack. Chi phí 5 Uy tín mỗi tỉnh và mọi số GDD V1.3 giữ nguyên.

Lua 5.1: 163 kiểm tra model, 792 oracle biểu quyết, 210 fixture UI/lifecycle và 18 fixture backend không UI đã qua. Các fixture không mô phỏng bộ nạp UI hay native engine và không chứng minh hết crash. Build/readback/checksum đã qua; xem `build/build-report.json`, `build/crash-r2/scope-verification.json`, `build/crash-r2/diagnostic-pack.json`.

R1 được giữ trong `build/crash-r2/backup/mc_moon_council_r1_reported_crash.pack`. Không chép addon vào data máy này, không sửa mod tổng, không tích hợp hoặc upload Steam. Upload mod tổng vẫn tạm dừng theo yêu cầu trước đó.
