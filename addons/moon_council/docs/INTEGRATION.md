# Phát triển riêng, tích hợp sau

Trạng thái 06/12/2026: đã triển khai addon và build pack test riêng, xem BUILD_STATUS.json. Chưa tích hợp/cài vào mod gốc; các bước tích hợp dưới đây vẫn là công việc về sau. Các mô tả snapshot GDD “chưa có code” phản ánh thời điểm chụp tài liệu, không phải trạng thái hiện tại của addon.

Quyết định ngày 06/12/2026: chỉ Hội đồng Moon được tách thành addon. Các đoạn trong GDD V1.3 nói sửa trực tiếp pack tổng hoặc không tạo addon là lịch sử và bị quyết định này thay thế về kiến trúc triển khai. Thiết kế số không thay đổi; chưa sửa bản GDD online trong bước tạo project này.

Addon cần mod Aulorians gốc cùng các dependency của nó. Bản Workshop đã pin là tài liệu tham chiếu read-only; đường dẫn máy nằm trong config/local.json, manifest/checksum nằm trong reference-base.lock.json. Không đóng gói lại toàn bộ asset của mod gốc.

Khi triển khai: dùng namespace riêng, một bộ listener duy nhất và state versioned; guard đúng Moon và chiến dịch hợp lệ trước khi gọi campaign API. Không tự suy ra event/subtype Dạ Liên từ tên/model. Xác minh bằng dữ liệu thực. Giữ nguyên các cơ chế và bonus khác.

Trước release cần kiểm tra bật/tắt addon, chỉ Moon nhận cơ chế, ownership, Dạ Liên về/khuyết ghế, phí 5 mỗi tỉnh, sửa đề xuất, biểu quyết đa tỉnh, hết hạn, save/load, effect scope và multiplayer. Mô phỏng GDD không thay thế kiểm thử trong game. Tắt addon trong save có state/effects cần thử và có cleanup/migration; không hứa an toàn save khi chưa kiểm chứng.

Khi người dùng yêu cầu tích hợp: chuyển các payload private và hooks sang mod tổng, giữ/migrate state, bảo đảm không nạp trùng listener/bundle. Gỡ hoặc tắt addon riêng trước khi dùng bản tổng đã tích hợp. Không chỉ đổi tên pack rồi bật đồng thời hai bản.
