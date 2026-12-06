# Quy trình 2 máy: Máy 1 sửa lỗi, Máy 2 test

```
MÁY 1 (sửa)                          Git (repo)                     MÁY 2 (test)
-----------                          ----------                     ------------
1. Lấy kết quả test  <------------  AULORIAN_BUG_STATUS.txt  <----  6. Kết thúc test: nhập PASS/FAIL,
   (May1-Lay-Ket-Qua-Test.cmd)       reports/auto-bugs/...           đẩy log + kết quả
2. Sửa mod, cập nhật pack trong data
3. Viết đã sửa gì, ở đâu, như thế nào
   + checklist cần test
4. Phát hành  -------------------->  handoff/RELEASE.json  ------>  5. Bắt đầu test: lấy Git, kiểm pack
   (Publish-Fix-Release.ps1)         handoff/FIXES.md                 Workshop đúng SHA, bật watcher
   Upload Workshop (CA Launcher)
   Xác nhận (Confirm-Workshop-Release.ps1) ---> Steam Workshop ---> Steam tự tải pack về Máy 2
```

## Các file chung trong Git

| File | Ai ghi | Nội dung |
| --- | --- | --- |
| `handoff/RELEASE.json` | Máy 1 | Bản phát hành hiện tại: tên (R7, R8…), pack, **SHA256**, item Workshop, đã sửa gì, checklist test, trạng thái Workshop |
| `handoff/FIXES.md` | Máy 1 | Mỗi bản một mục `## R…`: sửa gì, ở đâu (file/payload), như thế nào, giới hạn còn lại |
| `handoff/releases/R….json` | Máy 1 | Lưu từng bản đã phát hành |
| `AULORIAN_BUG_STATUS.txt` | Cả hai | Nhật ký chung: `RELEASE`, `WORKSHOP`, `TEST CYCLE START/END`, `AUTO TEST REPORT` của watcher |
| `reports/auto-bugs/…` | Máy 2 | Bằng chứng của watcher (log, report.json). File >45 MB (dump lớn) giữ lại trên Máy 2, có ghi tên trong kết quả |

Các file nhật ký được merge kiểu "giữ cả hai phía" (`.gitattributes` `merge=union`). Vì vậy hai máy cùng ghi vẫn không bị conflict.

## Máy 2 — test

Chuẩn bị một lần:
- Clone repo.
- Subscribe item Workshop `3848934392` và bật mod trong CA Launcher.
- **Không** để bản copy cùng tên `mc_agents_of_the_moon_v74_lore_flag.pack` trong thư mục `data` của game. Nếu có, chuyển nó ra chỗ khác (không cần xóa).
- `git push` phải chạy được trên máy này (đăng nhập GitHub có quyền ghi repo).

> **Không bấm UPDATE trong Mod Manager của CA Launcher trên Máy 2.** Máy 2 đăng nhập cùng tài khoản chủ mod, nên nút này (bảng "You are the creator of this mod") **upload pack của Máy 2 đè lên Workshop**, chứ không tải bản mới về. Đã xảy ra ngày 07/12: R11 bị ghi đè bằng R10. Muốn tải bản mới thì thoát hẳn Steam rồi mở lại, hoặc Unsubscribe rồi Subscribe, và chờ mục Downloads của Steam tải xong.

Mỗi lần test:
1. Chờ Steam tải xong bản mod mới (xem mục Downloads của Steam).
2. Chạy **`May2-Bat-Dau-Test.cmd`**. Script sẽ:
   - `git pull` để lấy `handoff/RELEASE.json` mới nhất;
   - đo SHA256 của pack trong `steamapps/workshop/content/1142710/3848934392/`. Lần đầu mất 1–2 phút, sau đó có cache;
   - từ chối test nếu pack khác bản phát hành (Steam chưa tải xong), nếu có bản copy trong `data`, hoặc nếu launcher đang tắt mod hay trỏ sai file;
   - ghi `=== TEST CYCLE START ===` vào `AULORIAN_BUG_STATUS.txt`, in checklist cần test, rồi bật watcher.
3. Mở launcher, vào game và test theo checklist. Watcher tự ghi crash, lỗi Lua và kết quả probe.
4. Thoát game xong, chạy **`May2-Ket-Thuc-Test.cmd`**. Script sẽ:
   - chờ watcher ghi xong;
   - hỏi PASS / FAIL / SKIP và mô tả ngắn cho từng mục checklist;
   - ghi `=== TEST CYCLE END ===` kèm danh sách báo cáo tự động của chu kỳ này;
   - commit, rồi pull và push lên Git.

   Nếu push lỗi, chạy lại script; lần chạy lại chỉ đẩy lại, không hỏi lại.

## Máy 1 — sửa lỗi

1. Chạy **`May1-Lay-Ket-Qua-Test.cmd`** (hoặc `tools/Get-Test-Results.ps1`). Script pull Git, in 3 chu kỳ test gần nhất của bản hiện tại (kết quả checklist cùng mọi báo cáo tự động), và lưu vào `build/test-results/latest.md`.
2. Sửa mod như thường lệ: cập nhật pack trong `data`, sao lưu trước, cập nhật `src/campaign/active-project-pack.json`.
3. Viết mục `## R<n>` trong `handoff/FIXES.md`, gồm: đã sửa gì, ở đâu, như thế nào, chưa kiểm được gì.
4. Tạo `handoff/next-release.json`:
   ```json
   {"release":"R8","fixes":["BROWSER-CARD-001: ..."],
    "checklist":[{"id":"BROWSER-CARD-001","steps":"...","expect":"..."}]}
   ```
5. Chạy `tools/Publish-Fix-Release.ps1 -UseGhCredential`. Script:
   - đo SHA của pack, và từ chối nếu SHA khác metadata, thiếu mục FIXES hoặc trùng tên bản;
   - ghi `handoff/RELEASE.json`, ghi `=== RELEASE ===` vào status;
   - push lên Git.
6. Upload pack lên Workshop bằng **CA Launcher → Update** item `3848934392`.
7. Chạy `tools/Confirm-Workshop-Release.ps1 -UseGhCredential`. Script hỏi API công khai của Steam:
   - nếu ngày cập nhật mới hơn bản phát hành và kích thước bằng pack + ảnh preview, đánh dấu `CONFIRMED` và push. Từ đó Máy 2 bắt đầu test được;
   - script chỉ kiểm kích thước, còn SHA256 thật do Máy 2 kiểm.

`-UseGhCredential` dùng tài khoản đã đăng nhập trong GitHub CLI cho riêng lệnh git đó. Lý do: Git Credential Manager trên Máy 1 đang đăng nhập một tài khoản không có quyền ghi repo. Cờ này không đổi cấu hình đã lưu.

## Kiểm tra

- `tools/tests/two-machine-handoff.tests.ps1` (23 kiểm tra, PowerShell 5.1): giả lập cả hai máy bằng repo Git tạm, gồm phát hành, xác nhận Workshop, bắt đầu/kết thúc chu kỳ, ghi đồng thời không conflict, từ chối pack sai, bản copy trong `data`, mod tắt và launcher trỏ sai.
- `tools/tests/aulorian-watcher.tests.ps1` (36 kiểm tra).

Các kiểm tra này chạy offline. Chưa chạy trên Máy 2 thật, với Steam thật.
