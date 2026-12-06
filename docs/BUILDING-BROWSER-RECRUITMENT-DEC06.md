# Building Browser không hiện danh sách quân — bản vá 06/12/2026

Người dùng xác nhận lỗi là **không có cả danh sách quân mà công trình cho tuyển**, không phải thiếu ảnh trong những ô quân có sẵn. BROWSER-CARD-001 giữ trạng thái chờ kiểm chứng trong game sau vá; chưa gọi là resolved.

## Thay đổi

Base: bản Workshop 3848934392 / manifest 3015280085252489297 đã pin độc lập trong project. Pack đang cài trước sửa là bản cũ 3.042.910.679 byte. Bản sửa được xây từ base Workshop mới, không nối vào addon Hội đồng.

Trong base có 1.008 dòng cho phép tuyển tương ứng **504 cặp công trình–unit**, mỗi cặp lặp lại theo Moon và Compact. Bản vá chuẩn hóa thành **504 dòng mặc định với faction trống** để native Building Browser có định nghĩa tuyển mặc định. Giữ nguyên các dòng cấm theo phe, các hàng không liên quan, unit ID, công trình, XP và điều kiện mở. Không tạo unit/card giả để lấp giao diện.

Quyền tuyển riêng giữ ở `units_to_exclusive_faction_permissions`: những unit cũ đã có whitelist vẫn giữ nguyên; bổ sung bốn hàng cho hai unit mới Sacred Valor và Sacred Wing Guard Thunder (Moon và Compact). Trước đó hai unit này chưa có whitelist riêng nhưng dòng công trình chỉ dành cho hai phe đó.

Native UI dùng `CcoBuildingLevelRecord.UnitList(Buildings.StoredSettlementOrCharacter, PlayersFaction)` để dựng card list. Chuẩn hóa các dòng mặc định là hướng sửa dữ liệu này; **chưa có bằng chứng engine xác nhận đây là nguyên nhân duy nhất**. Không đổi XML native toàn cục hoặc đưa script can thiệp CharacterSelected vào UI. Tài liệu API: https://chadvandy.github.io/tw_modding_resources/WH3/cco/documentation.html#ccobuildinglevelrecord

## Kiểm chứng

- So sánh đồ thị công trình–unit–XP–conditions trước/sau cho Moon, Compact và bốn phe đối chứng; các tập tuyển giống nhau. Kiểm đủ reference unit/building từ DB native và base hiện hành, không suy ra từ cache cũ.
- 14 payload BUA được sửa, một payload whitelist mới. Các payload khác của base — model, animation, ảnh, chỉ số, kỹ năng, quest, Hải Thương, startpos và script — được sao chép byte nguyên bản.
- Chạy lại installer đã xác nhận full SHA của file đang cài khớp candidate và trả ALREADY_INSTALLED_EXACT_CHECKSUM_NO_CHANGES, không ghi lại pack/backup.
- TSV/DB roundtrip; pack nguyên khối; xác thực toàn bộ SHA base khi ghi; đọc toàn bộ checksum candidate; đọc lại các payload sửa. Một tên bảng cuối bằng số đã đổi sang hậu tố chữ; candidate roundtrip sau đổi tên vẫn khớp.
- Diagnostics trên records pack riêng báo 1.210 InvalidReference vì cache/records pack không chứa DB dependency; cả 1.210 đều đối chiếu tồn tại trong native/base đầy đủ. Không gọi diagnostics bằng 0. Có 0 báo cáo bất ngờ sau phân loại; không có warning tên bảng còn lại.

Trạng thái cài/checksum/backup thực tế ở `build/building-browser-recruitment-dec06/installation.json`; trạng thái build ở `build-report.json`. Không lấy việc tồn tại candidate làm bằng chứng đã cài.

## Test trong game

Khởi động lại WH3 sau khi cài. Vào campaign Moon, mở Building Browser từ thành đang sở hữu và kiểm Training Camp/Jade Barracks/Celestial Barracks, nhà súng, chuồng ngựa/Longma và nhà quái. Nếu dùng Fleet Admiral, kiểm thêm các chain tàu. Kiểm cả một cấp nhà chưa xây và một cấp đã xây.

Các unit phải hiện đúng nhà và cấp đã thiết kế; không lặp hai card của cùng unit, không hiện quân Cathay gốc bị thay thế, không mở Onyx hoặc quân đã loại. Vào tuyển quân thật để kiểm giá, XP và điều kiện không đổi; thử thêm Compact và một phe Cathay gốc để xác nhận không lọt roster.

Nếu danh sách vẫn rỗng, cần lưu ảnh + tên công trình/cấp nhà + phe và mở từ thành hay từ tàu; khi đó kiểm tiếp ngữ cảnh native `StoredSettlementOrCharacter`/permission trong engine. Không kết luận đã sửa chỉ từ DB.

Không tích hợp Hội đồng Moon; không sửa hoặc xuất bản Workshop, không launch game, sửa save, đổi load order hay push Git/LFS.
