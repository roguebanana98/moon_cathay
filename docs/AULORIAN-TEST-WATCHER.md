# Aulorian Test Watcher

Công cụ Windows chạy độc lập, không cần AI, Python hay quyền administrator. Nó đọc process/log/sự kiện Windows/dump và nối báo cáo vào `AULORIAN_BUG_STATUS.txt`. Công cụ không sửa pack, launcher, save hoặc tự chạy/đóng game.

## Dùng khi test

1. Nhấp đúp `Start-Aulorian-Test.cmd` ở gốc dự án. Cửa sổ hiện “DANG CHO GAME”.
2. Mở game và test bình thường. Watcher tự nhận process `Warhammer3` và bắt đầu phiên.
3. Có thể ghi thao tác đang thử vào ô ghi chú. Nút **Ghi moc test** lưu một snapshot theo yêu cầu, không tự gọi đó là crash.
4. Bấm **X** để ẩn cửa sổ xuống khay hệ thống. Công cụ vẫn hoạt động; nhấp đúp biểu tượng khay để mở lại.
5. Sau khi game đóng, để công cụ chạy thêm khoảng 25 giây để nhận sự kiện lỗi trễ. Nó tiếp tục chờ các phiên test sau. Nút **Dung theo doi** hoặc menu khay mới dừng công cụ; không đóng game.

Nút **Mo bug status** mở nhật ký bằng Notepad; **Mo bang chung** mở thư mục báo cáo của lượt watcher hiện tại. Chỉ một watcher được chạy cho mỗi thư mục dự án. Không cài tự khởi động cùng Windows; phải mở công cụ trước khi test. Mở watcher sau khi crash không tự nhập lại toàn bộ lỗi lịch sử.

## Công cụ ghi gì

| Loại | Ý nghĩa |
| --- | --- |
| SESSION_STARTED | Nhận một phiên game, chưa phải bug |
| LUA_ERROR | Dòng lỗi script mới trong log; chưa biết mod nào gây ra, chưa chứng minh native crash |
| CONFIRMED_CRASH | Windows Application Error/WER báo crash Warhammer3, hoặc có minidump mới mang signature MDMP |
| GAME_HANG | Windows ghi nhận game không phản hồi |
| GAME_EXIT_UNKNOWN | Game đóng nhưng chưa có bằng chứng crash; có thể là thoát bình thường |
| GAME_EXIT_AFTER_CRASH / GAME_EXIT_AFTER_HANG | Phiên đã đóng sau sự cố đã ghi nhận |
| MANUAL_SNAPSHOT | Người test chủ động lưu mốc |
| WATCHER_STOPPED | Dừng watcher, không kết luận game đã thoát hoặc test đã PASS |

Báo cáo không tự phân tích nguyên nhân hoặc đánh dấu bug đã sửa. Nó không nhìn được thao tác chuột trong game; ghi chú thao tác và log có sẵn cung cấp ngữ cảnh.

Các mục tự động có AUTO-ID duy nhất, thời gian ISO kèm múi giờ máy test, loại sự cố, phiên, ghi chú người test, hash tham chiếu từ metadata và đường dẫn bằng chứng. Không ghi đè ghi chú/fix có sẵn. TXT bị khóa thì giữ report và hàng đợi trên đĩa, thử nối lại khi mở khóa, hoặc phục hồi ở lượt watcher sau. Nên giữ dòng AUTO-ID khi sửa nhật ký để retry không tạo bản trùng.

Sau lần review dump 01/12, watcher gom các block `SCRIPT ERROR, timestamp ...` cùng dòng `ERROR:` và call stack thành một mục; TXT giữ tối đa 32 dòng trích, JSON giữ block tối đa 64 dòng. Không báo `stack traceback:` thành bug riêng. Hai lỗi khác nhau có cùng header vẫn được ghi riêng. Block thiếu delimiter được flush sau khoảng lặng hai giây. Thiếu metadata/hash sẽ hiện `UNKNOWN` và cảnh báo, đồng thời ghi tên file pack quan sát được nếu tìm thấy. Khởi động lại watcher sau khi cập nhật code để nạp sửa này. Hiện có 31 kiểm tra qua test.

## Bằng chứng và giới hạn

Mỗi lượt watcher nằm ở `reports/auto-bugs/<thời gian-id>/`. Các file `report.json`, session JSON, `runtime-state.json`, log tails, launcher mod list và dump phù hợp được lưu tại đây. `runtime-state.json` có thời gian tick cuối, lỗi công cụ nếu có và trạng thái Stopped; watcher không tự giấu lỗi thu thập dữ liệu.

Chỉ đọc phần log mới sau khi watcher bắt đầu. Theo dõi UTF-8/UTF-16 BOM, dòng chưa hoàn tất, log bị truncate/ghi lại; lỗi cuối không có newline được xử lý lúc đóng phiên. Có giới hạn 10 lỗi Lua khác nhau mỗi phiên; số lặp/bị giới hạn lưu trong session và báo cáo kết thúc để tránh spam. Các sự kiện Windows trùng cho một phiên được gộp; dump đến sau vẫn đính kèm báo cáo crash.

Snapshot lấy tối đa 512 KiB cuối mỗi log, tổng log tối đa 12 MiB. Dump tối đa 128 MiB mỗi file, ngân sách snapshot 160 MiB; dump quá lớn giữ đường dẫn nguồn. Dump đang bị ghi sẽ được thử lại. Không ép Windows tạo dump hay đổi Registry/WER. Nếu máy không có dump/sự kiện Windows, việc game đóng vẫn có thể chỉ được ghi UNKNOWN. Cửa sổ theo dõi và journal phải còn hoạt động; tắt nguồn hoặc kill watcher có thể làm mất sự kiện chưa kịp quan sát.

Hash pack là **giá trị tham chiếu từ metadata dự án**, có ghi rõ nguồn; watcher không đọc/hash lại pack 3 GB mỗi phiên. JSON kèm đường dẫn game thực tế, kích thước/mtime quan sát được và cảnh báo nếu thiếu pack/kích thước lệch. Không coi hash metadata là bằng chứng xác thực file game đang nạp.

## Chuyển sang máy khác

Đưa launcher CMD, hai file `tools/Watch-Aulorian-Test.ps1`, `tools/AulorianWatcher.Core.psm1`, test, tài liệu và `AULORIAN_BUG_STATUS.txt` lên Git. File báo cáo thô và local config bị `.gitignore` loại trừ; muốn chia sẻ bằng chứng thì chép riêng thư mục incident tương ứng. Nhật ký TXT vẫn mang thông tin tóm tắt và hash tham chiếu.

Project root được suy ra từ vị trí launcher. Game được tìm qua local config, metadata còn hợp lệ hoặc Steam libraries. Nếu không tìm được, tạo `config/aulorian-watch.local.json` (không đưa lên Git):

```json
{"GameRoot":"D:\\SteamLibrary\\steamapps\\common\\Total War WARHAMMER III"}
```

Hoặc chạy PowerShell:

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\tools\Watch-Aulorian-Test.ps1 -GameRoot "D:\SteamLibrary\steamapps\common\Total War WARHAMMER III"
```

`GameRoot` là thư mục có `Warhammer3.exe`, không phải thư mục data. `ExecutionPolicy Bypass` chỉ áp dụng cho process này, không thay chính sách hệ thống. Công cụ dùng Windows PowerShell 5.1/.NET/Windows Forms có sẵn trên Windows.

## Kiểm thử

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\tools\tests\aulorian-watcher.tests.ps1
```

Test tạo project/log/event/dump giả trong `%TEMP%\aulorian-watcher-tests-*`; không gây crash game và không chèn bug giả vào nhật ký thật. Kết quả của lần triển khai nằm trong mục WATCHER của `AULORIAN_BUG_STATUS.txt`. Đã có test lỗi Lua, dedup, UTF-8 chia giữa hai lần ghi, truncate, timestamp-only touch, giới hạn spam, thoát thường, crash đến trễ, Windows event trùng/khác app/lịch sử, dump trễ, khóa TXT/retry/restart, signature dump, dòng cuối thiếu newline, launcher snapshot và dừng watcher.

Có thêm smoke test khởi động headless với game path thật và không có game đang chạy; GUI/timer/tray được mở rồi tự đóng. Các test không chứng minh rằng mọi loại crash engine đều sẽ tạo được dump/sự kiện Windows.
