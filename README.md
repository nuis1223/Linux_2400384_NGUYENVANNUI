# BÀI KIỂM TRA THỰC HÀNH: LINUX VÀ LẬP TRÌNH MÃ NGUỒN MỞ

## Thông tin sinh viên
- **Họ và tên:** Nguyễn Văn Núi
- **Mã sinh viên:** 2400384
- **Lớp:** Khoa Công nghệ thông tin - Đại học Công nghiệp Việt – Hung

## Giới thiệu
Dự án thực hiện các tác vụ quản trị hệ thống cơ bản trên Linux/Ubuntu: phân quyền tệp tin, lập trình Bash Shell Script kiểm tra hệ thống, quản lý danh sách sinh viên, sao lưu tự động và quản lý phiên bản bằng Git/GitHub.

## Mô tả chức năng các Script
1. **scripts/hethong.sh:** Hiển thị người dùng, hostname, thời gian, phiên bản Kernel, RAM, ổ đĩa, kiểm tra kết nối mạng tới google.com.vn và xuất log ra logs/hethong.log.
2. **scripts/quanlysv.sh:** Chương trình Menu quản lý sinh viên (xem danh sách, tìm kiếm theo mã, thống kê đạt/không đạt, tính điểm trung bình, tìm điểm cao nhất, sắp xếp giảm dần) từ data/sinhvien.txt.
3. **scripts/saoluu.sh:** Kiểm tra thư mục data, nén thành .tar.gz vào backup/ và ghi nhật ký vào logs/backup.log.

## Hướng dẫn cấp quyền và chạy chương trình
- Cấp quyền thực thi: `chmod +x scripts/*.sh`
- Chạy kiểm tra hệ thống: `./scripts/hethong.sh`
- Chạy quản lý sinh viên: `./scripts/quanlysv.sh`
- Chạy sao lưu dữ liệu: `./scripts/saoluu.sh`

## Kết quả thực hiện
Các script hoạt động ổn định, xuất dữ liệu chính xác và ghi log đầy đủ vào thư mục logs/. Mã nguồn được quản lý qua các nhánh main và feature-backup trên Git.
