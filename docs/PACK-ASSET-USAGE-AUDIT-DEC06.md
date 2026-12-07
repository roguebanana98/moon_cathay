# Rà asset trong pack tổng — 06/12/2026

Pack đang dùng và vừa upload: `mc_agents_of_the_moon_v74_lore_flag.pack`, **3,458,204,574 byte (3.458 GB)**, 5543 payload. SHA256 `ebd4661721f7a23b4d5bb14abdc80e6d8e71e60e52e84fbdfeeb5f92d389e917`. Đã đọc toàn bộ để kiểm hash và trùng nội dung; không sửa pack, build/install hoặc upload trong tác vụ audit.

## Dung lượng

| Nhóm | Số file | MB (thập phân) |
| --- | ---: | ---: |
| dds | 1560 | 2,892.24 |
| rigid_model_v2 | 295 | 400.50 |
| png | 561 | 57.13 |
| xml | 59 | 41.73 |
| anim | 354 | 31.75 |
| db | 1207 | 1.65 |
| loc | 74 | 1.03 |
| lua | 57 | 0.41 |

DDS chiếm 83.63% pack; texture+mesh chiếm 95.22%. Có 39 DDS cạnh lớn nhất ≥4096, tổng 539.67 MB. Không thấy .blend/.fbx/.obj/.pack lồng trong danh mục payload; dung lượng chủ yếu là asset game, không phải toàn bộ source Blender.

## Nhóm cần kiểm tra dọn

Sau lần theo tham chiếu tĩnh, còn **716 file / 891.29 MB** chưa tới được từ các root giữ lại. Đây là danh sách ứng viên kiểm tra, không phải bằng chứng có thể xóa toàn bộ. Không hứa giảm đúng số này trước kiểm tra engine.

| Thư mục trong variantmeshes/wh_variantmodels | MB ứng viên | Phạm vi |
| --- | ---: | --- |
| mc_da_lien | 236.81 | 55/55 file |
| edh | 104.44 | 106/106 file |
| mc_mooncourt_lord | 97.64 | 101/101 file |
| mc_da_anh_v39 | 81.77 | 52/52 file |
| mc_moonveil_adept | 80.99 | 108/182 file |
| mc_moonshadow_assassin | 60.06 | 39/39 file |
| mc_da_anh | 47.58 | 25/25 file |

Đối chiếu trực tiếp VMD hiện hành: `mc_da_lien` trỏ model vào `mc_four_models/da_lien`; `mc_da_anh` và `mc_da_anh_campaign` trỏ vào `mc_da_lien_soboro`. Vì vậy tên thư mục không đủ để quyết định xóa: `mc_da_lien_soboro` đang được Dạ Anh sử dụng. Bộ `mc_da_lien_v40` vẫn có asset được đường tham chiếu giữ lại, không kết luận cả thư mục này đã bỏ.

## Nội dung trùng byte

Có **315 nhóm trùng hash**, phần dung lượng lặp sau khi để lại một bản mỗi nhóm là **500.05 MB**. Không cộng số này với MB ứng viên vì giao nhau. File trùng vẫn có thể đều đang dùng: cần đổi tham chiếu, hoặc giữ đường dẫn mà engine bắt buộc; không xóa thẳng.

- 2 bản × 22.37 MB; phần lặp 22.37 MB: `variantmeshes/wh_variantmodels/mc_da_lien_v40/tex/staff_p35_normal.dds`; `variantmeshes/wh_variantmodels/mc_da_lien_v40/tex/sword_p26_normal.dds`.
- 6 bản × 3.78 MB; phần lặp 18.90 MB: `ui/loading_ui/load_images/campaign_aulorians1.png`; `ui/loading_ui/load_images/campaign_mc_aulorians1.png`; `ui/loading_ui/load_images/mc_agents_of_the_moon.png`; `ui/loading_ui/load_images/mc_ancestral_compact.png`; `ui/loading_ui/load_images/mc_aulorians.png`; `ui/skins/default/panorama_mc_aulorians.png`.
- 2 bản × 13.19 MB; phần lặp 13.19 MB: `campaigns/cr_combi_expanded/startpos.esf`; `campaigns/wh3_main_combi/startpos.esf`.
- 10 bản × 1.40 MB; phần lặp 12.58 MB: `variantmeshes/wh_variantmodels/mc_assault_general/tex/map_3fb4f8aed84818c2_1.dds`; `variantmeshes/wh_variantmodels/mc_bastion_general/tex/map_3fb4f8aed84818c2_1.dds`; `variantmeshes/wh_variantmodels/mc_da_lien_v40/tex/body_p00_normal.dds`; `variantmeshes/wh_variantmodels/mc_da_lien_v40/tex/body_p01_normal.dds`; `variantmeshes/wh_variantmodels/mc_moon_celestial_reskin/tex/body_p03_normal.dds`; `variantmeshes/wh_variantmodels/mc_moon_celestial_reskin/tex/head_p03_normal.dds`; `variantmeshes/wh_variantmodels/mc_moonshadow_assassin/tex/map_3fb4f8aed84818c2_1.dds`; `variantmeshes/wh_variantmodels/mc_four_models/magister/tex/mat_08df24e59c77_normal.dds`; `variantmeshes/wh_variantmodels/mc_four_models/magister/tex/mat_1429f7c26c9c_normal.dds`; `variantmeshes/wh_variantmodels/mc_four_models/magister/tex/mat_1af259d156da_normal.dds`.

## Cách kiểm và giới hạn

Quét 20637 hàng DB/loc và các Lua/XML/WSModel/material/RMV2; giải alias VMD, dùng đường dẫn đầy đủ trước basename, xử lý hậu tố `.xml.material` nguyên vẹn. Giữ thêm liên kết RMV2→WSModel cùng đường dẫn. Đọc index 63 pack native liên quan và Mixer/IEE để giữ các path override; root DB bao gồm mọi hàng, nên có thể vẫn giữ cả hàng dư.

Giữ các UI/card, animation và VFX library/event, map assets có thể được engine gọi ngầm. Tham chiếu Lua ghép động, shader fallback, material/profile ngoài pack và runtime campaign/battle/mount/LOD vẫn cần kiểm tra. Không coi file không có incoming trực tiếp là không dùng nếu đang có cơ chế implicit.

Hướng dọn: kiểm từng bộ model cũ qua cả battle/campaign/mount/portrait; bỏ asset đã xác minh không còn dùng, giữ asset chia sẻ; sau đó mới cân nhắc gom texture/material trùng mà không đổi chất lượng. Không giảm resolution hoặc LOD, không thay yêu cầu always-LOD0 đã chốt chỉ để hạ dung lượng.

Bằng chứng: `build/pack-asset-audit-dec06/summary.json`, `candidates.csv`, `exact-duplicates.json`, `dds-inventory.json`, `asset-graph.json`, `scan-cache.json`. Full hash được xác minh trong lượt quét payload; bước hiệu chỉnh graph dùng cache hash với size/mtime không đổi, chỉ đọc lại DB/text/index và các resource văn bản.

Chưa thực hiện xóa asset, chỉnh source gameplay, rebuild, cài lại, đổi launcher/save hoặc cập nhật Workshop.

Bản chụp bằng chứng trên Git: [reports/pack-asset-audit-dec06](../reports/pack-asset-audit-dec06/README.md).

## Cập nhật 07/12/2026: đã dọn nhóm A (R12)

Đã bỏ 7 thư mục model cũ: `mc_da_lien`, `edh`, `mc_mooncourt_lord`, `mc_da_anh_v39`, `mc_moonshadow_assassin`, `mc_da_anh`, `mc_zhao_v36`. Tổng 380 file / 628.4 MB. Pack còn 2,829,783,026 byte, SHA256 `a9111e3275faf72d06a8f818a833ad95097e9f5e1f60fad5f13c1884b6e285cc`. Trước khi xóa đã quét byte toàn bộ 2939 payload còn lại: 0 tham chiếu. Chi tiết trong `handoff/FIXES.md` mục R12. Nhóm B (biến thể không dùng, khoảng 263 MB) và nhóm C (texture trùng, khoảng 437 MB) chưa làm. Chưa test trong engine.
