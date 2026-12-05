Cập nhật R2 (06/12/2026): bản R1 bị báo crash khi vào bản đồ trên máy khác. **Ưu tiên làm theo [quy trình test R2](CRASH_R2.md)**: thay addon cũ, chỉ một biến thể Hội đồng, đợi nút rồi mới mở panel. Các ca kiểm gameplay dưới đây chỉ thực hiện sau khi vào bản đồ và mở panel thành công.

# Test addon Hội đồng Moon

Pack: `H:\moon_council\dist\mc_moon_council_dev.pack`.

Đây là addon cần Aulorians, không phải mod độc lập chứa toàn bộ race. Chưa chép addon vào `data`, chưa sửa mod gốc hoặc launcher.

## Chọn đúng base

Bản phát triển dựa trên Workshop item **3848934392**, manifest **3015280085252489297**, pack `mc_agents_of_the_moon_v74_lore_flag.pack`, **3.458.267.991 byte**, SHA256 `d5b8372be8f3a4973d8052e85917060eaf4a10b1d0d556e42990eeb39dcc9757`. Bản sao tham chiếu được ghi trong `config/local.json`.

Cập nhật 06/12/2026: mod tổng trong `data` đã được cập nhật riêng sang base Workshop trên **cộng bản vá danh sách tuyển Building Browser**, 3.458.200.203 byte, SHA256 `7cfecbd560a74fc2f31ce890511e75f18803e51e20761f1f8636ce3ff6fc241e`. File này giữ cùng tên và load order 63. Addon Hội đồng vẫn giữ riêng, chưa tích hợp. Chỉ bật một bản mod tổng; không nạp đồng thời file trong data và bản Workshop cùng tên. Hash file đã vá khác hash Workshop nguyên bản là dự kiến; xem metadata hiện hành trong project moon_cathay.

## Bắt đầu

1. Khi game đã tắt, đặt **chỉ addon** vào thư mục mod để launcher nhận, rồi bật cùng đúng Aulorians và các dependency Mixer/Immortal Empires Expanded của nó. Addon khai báo dependency tên pack gốc; để addon sau base nếu launcher yêu cầu chọn thứ tự.
2. Nên tạo campaign test IEE của **Agents of the Moon**; thử save riêng trước khi dùng vào campaign chính. Addon có khởi tạo save cũ, nhưng chưa kiểm chứng save cũ trong engine.
3. Tìm nút **Hội đồng Moon** ở phía trên màn hình chiến dịch. Custom Battle không có cơ chế này.
4. Ban đầu có 40 Uy tín. Bốn chức vụ thường trực có người; ghế Dạ Liên chờ trạng thái trở về theo quest thật. Mỗi core có ít nhất một thành Moon mới có đại diện. Chỉ Long Vi core → 5 người, cần 3 thuận, tối đa một tỉnh.
5. Mở **Soạn chính sách**, chọn chính sách và tỉnh. Nút xác nhận hiện **số tỉnh × 5 Uy tín**. Chọn ghế để xem P/I/L/C/S, lợi ích từng tỉnh, giới hạn chống, vận động 12/22 Uy tín.
6. Trong hai lượt thương lượng có thể thêm cam kết và sửa phạm vi một lần. Phiên chốt đầu lượt nộp+2; phiên kế tiếp từ nộp+6. Không hoàn phí khi rút/thất bại/giảm phạm vi.

## Các ca cần thử trong game

- Bố cục 11 ghế tại 1366×768 và 1920×1080, UI scale 100/125/150; chữ, nút, tooltip và input phải hiển thị/click được.
- Dạ Liên về qua quest: ghế mở, ngưỡng đa số đổi. Bị thương không làm trống ghế. Chuyển sang phe khác phải làm trống ghế.
- Chiếm/mất thành cuối của core, chiếm nhiều thành cùng core, đất ngoài core; mất ghế giữa phiên phải tính lại N.
- Phí 5/10/15, sửa 1→3 trả bù 10, sửa 3→1 không hoàn; thiếu vốn phải giữ nguyên phiên cũ. Lưu/nạp không thu hoặc thưởng lại.
- Cả sáu chính sách: bonus/đánh đổi chỉ tỉnh chọn và phần đất Moon sở hữu. Đặc biệt tuyển chuyên nghiệp, giá xây farm, thu nhập cảng, xác suất hero và corruption.
- Bố phòng chỉ hồi phục army Moon trên đất trong tỉnh; cho army lên tàu/ra ngoài tỉnh thì bonus phải mất.
- Năm cam kết, deadline, sửa nhà, xây farm bắt đầu sau duyệt, di chuyển làm đứt chuỗi bảo vệ, ngoại cảnh và thất hứa; kiểm tra trần thưởng 10 trong 6 lượt.
- Mất đất khi policy active, hết hạn và gia hạn; không để bonus sang chủ mới hoặc chồng bundle.
- Multiplayer và AI Moon: chưa có kiểm chứng sync/hiệu năng trong engine.

Không gỡ addon giữa campaign chính trước khi đã kiểm tra việc gỡ effect/state. Dùng save test riêng; chưa có bảo đảm cleanup khi tắt hẳn addon. Khi tích hợp vào mod tổng sau này phải tắt addon riêng để không nạp trùng.

## Mức kiểm chứng

Đã thực thi Lua 5.1 với logic thật, oracle số độc lập, fixture API/UI, kiểm DB roundtrip và pack readback. Fixture không tái tạo engine, shader/font hoặc networking thật. Chưa chạy game; không kết luận CAM-001 hoặc lỗi mod gốc đã được sửa.

RPFM vẫn có cảnh báo thiếu cột tham chiếu trong schema/cache và hai tên unit mới chưa có trong cache cũ. Hai unit đã được đối chiếu tồn tại trong base Workshop hiện hành. Xem `build/reference-validation.json`; không gọi diagnostics là bằng 0.
