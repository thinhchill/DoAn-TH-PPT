# Đồ án Thực hành Phương pháp tính (MATLAB)

Ứng dụng MATLAB hỗ trợ tính toán các bài toán cơ bản trong môn **Phương pháp tính**, gồm giao diện **App Designer** (`PhuongPhapTinh_App.mlapp`), bản app viết bằng code (`PPT_App.m`) và các hàm thuật toán `.m`.

## Thành viên nhóm & Phân công

| STT | Họ và tên | MSSV | GitHub | Phần phụ trách (GĐ1) |
| :-: | :--- | :---: | :--- | :--- |
| 1 | **Quách Gia Thịnh** | `24207105` | [@thinhchill](https://github.com/thinhchill) | Hồi quy (`hq_tuyentinh.m`, `hq_mu.m`, `hq_mu_e.m`, `hq_log.m`) |
| 2 | **Trần Duy Thanh** | `24207040` | [@thanhtran1106zzz-tech](https://github.com/thanhtran1106zzz-tech) | Giải PT & Nội suy (`chia_doi.m`, `lap_don.m`, `newton_pt.m`, `noisuy_lagrange.m`, `noisuy_newton.m`) |
| 3 | **Đào Huy Hoàng** | `24207093` | [@daohuyhoang46](https://github.com/daohuyhoang46) | Đạo hàm số & `PPT_App.m` (`dh_tien.m`, `dh_lui.m`, `dh_trungtam.m`, `PPT_App.m`) |
| 4 | **Nguyễn Trung Hiếu** | `24207092` | [@trunghieu2911hcm-ui](https://github.com/trunghieu2911hcm-ui) | Tích phân số & rà soát `.mlapp` (`hinh_thang.m`, `simpson13.m`, `simpson38.m`, `PhuongPhapTinh_App.mlapp`) |

## Tiến độ thực hiện

- **Bảng tiến độ Kanban:** [Tiến độ DoAn TH PPT](https://github.com/users/thinhchill/projects/1/views/1) *(7/7 Done)*
- **Chi tiết các mốc:** [Milestones (Closed)](https://github.com/thinhchill/DoAn-TH-PPT/milestones?state=closed)

| Giai đoạn | Thời gian | Nội dung | Trạng thái |
| :--- | :---: | :--- | :---: |
| [Giai đoạn 1](https://github.com/thinhchill/DoAn-TH-PPT/milestone/1) | `09/12/2026 – 10/12/2026` | Kiểm tra & chuẩn hóa 16 file `.m` và rà soát `.mlapp` (`#1`–`#4`) | 100% |
| [Giai đoạn 2](https://github.com/thinhchill/DoAn-TH-PPT/milestone/2) | `11/12/2026 – 17/12/2026` | Ghép & hoàn thiện giao diện `PhuongPhapTinh_App.mlapp` & `PPT_App.m` (`#5`) | 100% |
| [Giai đoạn 3](https://github.com/thinhchill/DoAn-TH-PPT/milestone/3) | `18/12/2026 – 20/12/2026` | Kiểm thử tổng thể & sửa lỗi (`#6`) | 100% |
| [Giai đoạn 4](https://github.com/thinhchill/DoAn-TH-PPT/milestone/4) | `21/12/2026` | Tài liệu `README.md`, báo cáo & chuẩn bị demo (`#7`) | 100% |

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
