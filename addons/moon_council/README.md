Bản hiện hành **R2**: xử lý hướng nghi vấn UI sau báo cáo crash khi vào bản đồ. **Chưa xác nhận hết crash trong game.** Thay addon cũ bằng bản mới tại `dist/mc_moon_council_dev.pack`; xem [hướng dẫn R2](docs/CRASH_R2.md). Không đổi số liệu GDD hoặc tích hợp vào mod tổng.

# Moon Council

Project addon riêng cho **cơ chế Hội đồng Moon**, chạy cùng mod Aulorians. Không tách race, quân, lord/hero, Hải Thương hoặc toàn bộ mod gốc.

Đã triển khai DB/Lua/UI theo GDD V1.3 và build addon test tại **`dist/mc_moon_council_dev.pack`**. **Chưa cài vào game, chưa tích hợp vào mod gốc, chưa test trong engine.**

Đọc [hướng dẫn test](docs/TEST_GUIDE.md) trước khi bật để chọn một bản Aulorians tổng đúng phiên bản. Đọc [chi tiết triển khai](docs/IMPLEMENTATION.md) và `build/build-report.json` để xem phạm vi và kiểm chứng.

- `config/addon.json`: phạm vi, dependency và tên pack dự kiến.
- `config/reference-base.lock.json`: manifest/checksum của base Workshop đã xác minh; không sao chép pack lớn vào addon.
- `config/local.json`: đường dẫn base trên máy hiện tại, được gitignore.
- `config/design.json`: tham số, đại diện, lập trường, chính sách và core bindings từ GDD; được compile thành Lua data khi build.
- `docs/GDD_V1_3_snapshot.json`: 21 tab GDD, bao gồm công thức mô phỏng dạng văn bản. Đây là snapshot tài liệu, không phải workbook tự tính lại.
- `docs/INTEGRATION.md`: quy tắc phát triển riêng và tích hợp sau.
- `BUILD_STATUS.json`: trạng thái triển khai thực tế.

Pack test: `mc_moon_council_dev.pack`, dưới 1 MB, cần bật cùng Aulorians. Chưa khởi tạo Git/LFS hoặc đẩy lên remote.

Phí đề xuất là **5 Uy tín mỗi tỉnh**. Năm ghế cố định, sáu core, sáu chính sách, vận động, năm cam kết và biểu quyết nhiều tỉnh được đưa vào bản test theo yêu cầu triển khai GDD. Không có thay đổi gameplay nào được ghi vào pack gốc.

## Lấy R2 từ Git trên máy khác

Tải [pack R2](dist/mc_moon_council_dev.pack) bằng nút **Download raw file** trên GitHub, hoặc lấy file sau khi `git pull`. Đây là file pack thật, không phải LFS pointer; không cần build lại.

Khi game đã tắt, thay addon cũ bằng pack này và bật cùng mod tổng Aulorians. Chỉ bật một addon Hội đồng. Đợi khoảng 2 giây sau khi vào bản đồ rồi mở nút Hội đồng Moon. Chưa xác nhận hết crash trong engine.

Nếu vẫn crash ngay khi vào bản đồ, tắt R2 và dùng riêng [bản chẩn đoán không UI](dist/diagnostics/mc_moon_council_diag_no_ui.pack). Không có nút Hội đồng ở bản chẩn đoán là dự kiến. Xem [quy trình test](docs/CRASH_R2.md) và [checksum](dist/CHECKSUMS.sha256).

Source/build tools giữ cấu hình đường dẫn của máy phát triển; máy khác cần chỉnh đường dẫn tooling và tạo `config/local.json` nếu muốn build lại. Không cần những bước đó để test pack có sẵn.
