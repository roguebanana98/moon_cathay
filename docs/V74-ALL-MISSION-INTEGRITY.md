# Rà toàn bộ nhiệm vụ — 03/12/2026

Phạm vi: 12 chương Moon, 12 chương Great Houses' Compact, 12 nhiệm vụ thường riêng của Compact; 41 bản ghi mission khi tính cả các biến thể, 12 dilemma. Giữ 3 quest battle mỗi phe, các nhánh Standard/Veteran và phần thưởng đã duyệt. Đây là kiểm tra dữ liệu, Lua và tình huống giả lập; chưa phải lượt chơi qua toàn bộ nhiệm vụ trong engine.

## Lỗi đã sửa

- Hoàn thành chương có thể phải chờ lượt mới để mở chương sau hoặc chuyển sang tuyến chương muộn. Xóa khóa lượt của lựa chọn cũ khi chuyển chương, hẹn kiểm tra tiến độ ngay và nối hai bộ điều khiển sau Moon 6 / Compact 7. Điều kiện cấp độ của chương kế tiếp vẫn có hiệu lực.
- Compact 2 và 7 trước đây chỉ tìm một Hero bất kỳ trong vùng Đại Loa: Hero đứng sẵn có thể giao chứng cứ từ xa. Nay phải khảo sát đủ điểm rồi cho Hero độc lập đi vào điểm trả chứng cứ được đánh dấu cạnh Đại Loa đang sở hữu. Giữ tiến độ đã giao/đã nhận thưởng của save cũ, không bắt làm lại.
- Một số nhiệm vụ muộn ghi công trình quân sự nhưng chỉ nhận Jade barracks. Nay nhận đúng các chuỗi tuyển bộ binh Jade, súng, pháo, kỵ binh và Celestial, gồm biến thể Aulorian trong pack. Nhiệm vụ thường yêu cầu riêng Jade barracks vẫn giữ điều kiện riêng.
- Làm rõ công trình hợp lệ cho Moon 11 và Compact 8/10 trong mô tả và mục tiêu đang thực hiện.
- Thưởng đồ của nhiệm vụ thường có thể bị bỏ qua khi đã sở hữu cùng loại, hoặc tự trang bị lên lord. Nay mỗi nhiệm vụ đưa một bản thưởng vào kho chung, có cờ chống cấp lặp và tương thích nhiệm vụ đã trả thưởng. Không thay đổi đồ truyện độc nhất.
- Nhánh chi tiền cấp lương Compact 10 trước đây áp hiệu ứng cho một vùng thay vì tỉnh Đại Loa như mô tả. Nay áp cho các vùng đang sở hữu trong cùng tỉnh; không lan sang tỉnh khác.

## Các phần đã đối chiếu

- Nối đủ 24 chương, mức mở khóa, cả hai lựa chọn, lần đầu/đang thực hiện/hoàn thành; không thiếu title, description, objective hoặc nhãn FIRST/SECOND trong 41 mission và 12 dilemma.
- Hero khảo sát phải độc lập, không nhúng vào quân/cho mượn; kiểm tra lại quyền sở hữu và tiền khi xác nhận. Có thử thiếu tiền, mất đất, công trình có sẵn hoặc xây mới, load lại, lord bị thương và thưởng đúng một lần.
- 12 nhiệm vụ thường Compact, giới hạn số đang hoạt động, tiến độ theo sự kiện và vật phẩm đã có sẵn.
- Nhiệm vụ chung của game: native `add_narrative_data_for_playable_faction` gọi đăng ký faction trước bước tra culture. Culture Aulorian không có mapping nhiệm vụ đặc thù Cathay nhưng nhánh gọi vẫn tiếp tục thiết lập dữ liệu nhiệm vụ chung; không chèn thêm bản sao nhiệm vụ Cathay/Compass/đoàn lữ hành trên bộ. Moon không có pool riêng 12 nhiệm vụ thường như Compact. Không khẳng định tiến độ UI nhiệm vụ chung đã được thử trong engine.
- Logic 6 encounter / 11 biến thể battle đã được rà ở bản liền trước: xem [báo cáo quest battle](V74-QUEST-BATTLE-LOGIC-AUDIT.md). Bản này giữ nguyên mọi script battle, DB quân, map và mức quân địch. Các sửa loader/victory trước đó vẫn cần người chơi kiểm chứng trong game.

## Kết quả và bản cài

Checker `tools/Check-V74-All-Mission-Integrity.py` PASS: 4 kịch bản Compact gốc + nhiệm vụ thường, 7 kịch bản truyện muộn, 59 kiểm tra tuyến Moon gốc, 10 tình huống dịch vụ thưởng Moon; Lua syntax, đối chiếu DB/Loc, giữ cấu hình không liên quan. Các fixture dùng payload chuẩn bị cài, không chỉ đọc bản thiết kế.

SHA bản mới: `5be8b43a545d8848f31a22f97386b1b385eead6136e8839d50f79cc4b6d848e5`.
SHA nguồn: `e32830b9dac59f874d93860f46005a81dcd657c2eb38b8c0a6e5da4192f3ebe8`.
8 payload thay đổi, 4.500 payload khác giữ nguyên. Công cụ deploy kiểm tra game đã đóng, hash nguồn/candidate, sao lưu, thay pack nguyên tử và đối chiếu payload đã cài. Report và backup: `build/v74-live-qa/all-mission-integrity/`.

QA giữ nguyên `c34a3732…`, tiếp tục nằm trên Aulorians. Không đổi launcher/save, không mở game hoặc tải lên Steam/Git. `game_runtime_verified=false`: cần test chuyển chương, điểm giao chứng cứ, các lựa chọn và thắng/thua quest battle trong game.
