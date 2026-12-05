"""Record the remote crash report and R2 evidence without modifying any game pack."""
import json
from pathlib import Path

root=Path('H:/moon_council')
main=Path('H:/moon_cathay')
report=json.loads((root/'build/build-report.json').read_text(encoding='utf-8'))
def prepend(path, text):
    raw=path.read_bytes()
    bom=raw.startswith(b'\xef\xbb\xbf')
    old=raw.decode('utf-8-sig')
    if text.strip() not in old:
        path.write_bytes((b'\xef\xbb\xbf' if bom else b'')+(text+'\n\n'+old).encode('utf-8'))

note=f'''MOON COUNCIL CRASH R2 (2026-12-06): COUNCIL-CRASH-001 OPEN / R2_BUILT_REMOTE_TEST_PENDING. User reports crash immediately entering campaign map on another PC, no local logs; UI cause remains a hypothesis. Separate addon H:\\moon_council\\dist\\mc_moon_council_dev.pack rebuilt: {report['bytes']} bytes, SHA256 {report['sha256']}, 19 payloads, zero custom UI XML. Uses native panel_frame/square_medium_text_button; waits for campaign UI plus a 2-second callback, launcher only on startup, panel created on click, stale UI handles/callbacks invalidated on destruction. R1 backup authenticated; 101 DB/loc rows semantically unchanged, data/effects/model Lua byte-identical. Lua51 163 model +792 independent vote +210 UI lifecycle fixture +18 no-UI backend checks PASS; these do not prove native safety or crash resolution. Optional diagnostic dist/diagnostics/mc_moon_council_diag_no_ui.pack removes only UI Lua; never enable alongside playable Council. GDD V1.3 numbers unchanged. No integration/base/data/launcher/save/Steam/Git/LFS changes; Workshop upload stays paused. See H:\\moon_council\\docs\\CRASH_R2.md.'''
for name in ('PROJECT_GOALS.txt','AGENTS.md'):
    prepend(root/name, ('- ' if name.endswith('.md') else '[R2 — CHỜ TEST TRÊN MÁY NGƯỜI DÙNG]\n')+note)
for name in ('PROJECT_GOALS.txt','AULORIAN_BUG_STATUS.txt','AGENTS.md'):
    prepend(main/name, ('- ' if name.endswith('.md') else '[COUNCIL-CRASH-001 — OPEN]\n')+note)

guide='''# Hội đồng Moon — bản R2 xử lý hướng nghi vấn UI

Người dùng báo bản R1 crash ngay khi vào bản đồ chiến dịch trên máy khác. Không có log/dump của lần crash đó. Chưa xác nhận nguyên nhân, chưa coi lỗi đã giải quyết.

## Bản dùng để test

`H:\\moon_council\\dist\\mc_moon_council_dev.pack`

R2 thay phần khởi tạo UI: bỏ toàn bộ ba XML tự dựng, dùng template native có trong game, đợi UI được tạo và callback trễ 2 giây. Ban đầu chỉ tạo nút; panel chỉ tạo khi bấm. UI bị hủy sẽ xóa handle lưu và hủy hiệu lực callback cũ. Thời gian xuất hiện thực tế phụ thuộc lịch callback của engine.

1. Tắt game trên máy test. Thay addon cũ bằng file R2 trên; chỉ bật **một bản Hội đồng**, cùng mod tổng Aulorians và dependency của nó.
2. Vào campaign Agents of the Moon bằng save test riêng. Kiểm tra vào được bản đồ chưa; đợi khoảng 2 giây xem nút Hội đồng Moon xuất hiện.
3. Bấm nút, kiểm tra panel mở được và biểu quyết thử. Phân biệt rõ crash trước khi có nút, sau khi có nút, hay khi bấm mở.
4. Nếu R2 vẫn crash khi vào bản đồ: tắt R2, dùng **chỉ** `H:\\moon_council\\dist\\diagnostics\\mc_moon_council_diag_no_ui.pack` cùng base. Không bật hai addon Hội đồng cùng lúc. Bản chẩn đoán không có nút/panel là đúng thiết kế; nó vẫn chạy backend/effects/DB giống R2.

Nếu bản không UI vào được bản đồ còn R2 không vào được, nhánh UI tiếp tục là nghi vấn. Nếu cả hai cùng crash, cần điều tra backend/DB/khởi tạo hoặc tương tác base; chưa thể quy lỗi cho UI. Sau thử nghiệm dùng lại save trước test khi đổi biến thể; không lưu đè campaign chính.

## Phạm vi và bằng chứng

101 hàng DB/loc tương đương R1; ba Lua data/effects/model giữ nguyên từng byte. Chỉ hai script campaign startup/UI thay đổi; ba XML bỏ khỏi pack. Chi phí 5 Uy tín mỗi tỉnh và mọi số GDD V1.3 giữ nguyên.

Lua 5.1: 163 kiểm tra model, 792 oracle biểu quyết, 210 fixture UI/lifecycle và 18 fixture backend không UI đã qua. Các fixture không mô phỏng bộ nạp UI hay native engine và không chứng minh hết crash. Build/readback/checksum đã qua; xem `build/build-report.json`, `build/crash-r2/scope-verification.json`, `build/crash-r2/diagnostic-pack.json`.

R1 được giữ trong `build/crash-r2/backup/mc_moon_council_r1_reported_crash.pack`. Không chép addon vào data máy này, không sửa mod tổng, không tích hợp hoặc upload Steam. Upload mod tổng vẫn tạm dừng theo yêu cầu trước đó.
'''
(root/'docs/CRASH_R2.md').write_text(guide,encoding='utf-8')
prepend(root/'README.md', 'Bản hiện hành **R2**: xử lý hướng nghi vấn UI sau báo cáo crash khi vào bản đồ. **Chưa xác nhận hết crash trong game.** Thay addon cũ bằng bản mới tại `dist/mc_moon_council_dev.pack`; xem [hướng dẫn R2](docs/CRASH_R2.md). Không đổi số liệu GDD hoặc tích hợp vào mod tổng.')
prepend(root/'docs/TEST_GUIDE.md', 'Cập nhật R2 (06/12/2026): bản R1 bị báo crash khi vào bản đồ trên máy khác. **Ưu tiên làm theo [quy trình test R2](CRASH_R2.md)**: thay addon cũ, chỉ một biến thể Hội đồng, đợi nút rồi mới mở panel. Các ca kiểm gameplay dưới đây chỉ thực hiện sau khi vào bản đồ và mở panel thành công.')
p=root/'docs/IMPLEMENTATION.md'
s=p.read_text(encoding='utf-8').replace('Build sinh Lua data/effect, TSV, UI XML;', 'Build sinh Lua data/effect và TSV, kiểm tra hai template UI native tồn tại (không đóng gói UI XML);')
p.write_text(s,encoding='utf-8')
prepend(p, 'R2 (06/12/2026): khởi tạo campaign state ở first tick; UI chờ `core:is_ui_created()` và callback 2 giây. Chỉ launcher tạo khi khởi động, panel tạo theo click; hủy handle/callback cũ theo vòng đời UI. Không còn XML UI tự dựng. Xem CRASH_R2.md; nguyên nhân crash và runtime vẫn chưa xác nhận.')
print(json.dumps({'recorded':True,'sha256':report['sha256'],'runtime_tested':False}))
