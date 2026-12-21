# Đồ án Thực hành Phương pháp tính (MATLAB)

Ứng dụng MATLAB hỗ trợ tính toán các bài toán cơ bản trong môn **Phương pháp tính**, gồm giao diện **App Designer** (`PhuongPhapTinh_App.mlapp`), bản app viết bằng code (`PPT_App.m`) và các hàm thuật toán `.m`.

## Cấu trúc thư mục

- `PhuongPhapTinh_App.mlapp` — Giao diện chính (MATLAB App Designer)
- `PPT_App.m` — Ứng dụng giao diện viết bằng code MATLAB (`classdef PPT_App`)
- **Giải phương trình phi tuyến**
  - `chia_doi.m` — Phương pháp chia đôi
  - `lap_don.m` — Phương pháp lặp đơn
  - `newton_pt.m` — Phương pháp Newton (tiếp tuyến)
- **Nội suy đa thức**
  - `noisuy_lagrange.m` — Nội suy Lagrange
  - `noisuy_newton.m` — Nội suy Newton
- **Hồi quy (bình phương tối thiểu)**
  - `hq_tuyentinh.m` — Hồi quy tuyến tính (`y = a + b*x`)
  - `hq_mu.m` — Hồi quy mũ (`y = a*b^x`)
  - `hq_mu_e.m` — Hồi quy mũ cơ số e (`y = a*e^(b*x)`)
  - `hq_log.m` — Hồi quy logarit (`y = a + b*ln(x)`)
- **Đạo hàm số**
  - `dh_tien.m` — Sai phân tiến
  - `dh_lui.m` — Sai phân lùi
  - `dh_trungtam.m` — Sai phân trung tâm
- **Tích phân số**
  - `hinh_thang.m` — Công thức hình thang
  - `simpson13.m` — Công thức Simpson 1/3
  - `simpson38.m` — Công thức Simpson 3/8

## Cách chạy

1. Mở MATLAB và trỏ **Current Folder** vào thư mục dự án này.
2. Để chạy giao diện:
   - Nhấn đúp mở `PhuongPhapTinh_App.mlapp` rồi bấm **Run**, **hoặc**
   - Gõ lệnh `PPT_App` trong **Command Window**.
3. Hoặc gọi trực tiếp từng hàm thuật toán trong Command Window / script riêng.

## Quy ước làm việc nhóm

- **Luôn Pull / cập nhật code mới nhất** trước khi sửa.
- **Tránh 2 người cùng sửa file `PhuongPhapTinh_App.mlapp` một lúc** vì file `.mlapp` khó gộp (merge) tự động trên GitHub. Nên tách phần logic thuật toán ra các file `.m` riêng và báo trước trên nhóm khi ai đó chỉnh giao diện `.mlapp`.
- **Thống nhất phiên bản MATLAB** trong nhóm (ghi rõ phiên bản nếu dùng thêm Toolbox):
  - Phiên bản MATLAB đang dùng: _(điền vào đây, ví dụ: R2024a)_
