# Thực hành Phương pháp tính — MATLAB App Designer

Ứng dụng giải các bài toán Phương pháp tính (`DoAnPPT_Lab_App.mlapp`, chạy trên MATLAB R2026a) gồm 6 tab giao diện và 20 file hàm `.m` độc lập.

## Thành viên nhóm (25% / thành viên)

| STT | Họ và tên | MSSV | GitHub | Nhiệm vụ |
| :-: | --- | :-: | --- | --- |
| 1 | Trần Duy Thanh | 24207040 | `@thanhtran1106zzz-tech` | Giải PT & Nội suy |
| 2 | Nguyễn Trung Hiếu | 24207092 | `@trunghieu2911hcm-ui` | Tích phân số & Giao diện |
| 3 | Quách Gia Thịnh | 24207105 | `@thinhchill` | Hồi quy & Quản lý GitHub |
| 4 | Đào Huy Hoàng | 24207093 | `@daohuyhoang46` | Đạo hàm số & Báo cáo |

## Cấu trúc 20 file hàm `.m`
- **Giải phương trình:** `chiadoi.m`, `lap.m`, `tieptuyen.m`
- **Nội suy:** `dividedDifference.m`, `NewtonForm.m`, `newtonInterpolation.m`, `lagrange.m`, `dathuc_noidung.m`
- **Hồi quy:** `my_Regress.m` (trả về `[a1, a0, r2]`, hiển thị hệ số `R²`), `hoiquy_hammu.m`, `hoiquy_mue.m`, `hoiquy_log.m`
- **Đạo hàm số:** `daoham_tien.m`, `daoham_lui.m`, `daoham_trungtam.m` (sai số `O(h)` và `O(h²)`)
- **Tích phân số:** `Tichphanhinhthang.m`, `Tichphanhinhthang_XY.m`, `TichphanSimpson.m` (quy ước `N` ứng với `2N` đoạn chia), `TichphanSimpson_XY.m`, `TichphanSimpson38.m`

## Tiến độ thực hiện (khớp Milestones trên GitHub)
- **GĐ1 (09/12–10/12/2026):** Xây dựng & kiểm tra 20 file thuật toán `.m` (Issues `#1–#4`).
- **GĐ2 (11/12–17/12/2026):** Thiết kế & tích hợp giao diện `DoAnPPT_Lab_App.mlapp` (Issue `#5`).
- **GĐ3 (18/12–20/12/2026):** Kiểm thử tổng thể 18 bộ test & chụp 20 ảnh kết quả (Issue `#6`).
- **GĐ4 (21/12–23/12/2026):** Hoàn thiện `README.md`, báo cáo Word/PDF 21 trang & đồng bộ kho GitHub ngày `23/12/2026` (Issue `#7`).

## Cách chạy ứng dụng
1. Mở MATLAB R2026a và đặt **Current Folder** tại thư mục chứa mã nguồn.
2. Gõ `DoAnPPT_Lab_App` để khởi chạy ứng dụng.
