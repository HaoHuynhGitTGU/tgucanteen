# 🍜 Phần mềm quản lý căn tin (bản web)

Đồ án cuối kỳ – học phần Phương pháp phát triển phần mềm: **Xây dựng phần mềm quản lý căn tin**
Trường Đại học Tiền Giang – Khoa Công nghệ thông tin
Nhóm sinh viên: Nguyễn Minh Chiến (022101039, CNTT 22A), Huỳnh Thế Hào (021101089, CNTT 21B) · Giảng viên: ThS. Võ Văn Ráo

Bản web (HTML/CSS/JavaScript) chuyển từ ứng dụng C# trong báo cáo đồ án, giữ nguyên các chức năng và cấu trúc cơ sở dữ liệu.

## Chạy thử

- Mở file `index.html` bằng trình duyệt (không cần cài thêm gì), hoặc
- Bật **GitHub Pages**: *Settings → Pages → Branch: main → Save*, sau đó mở đường dẫn do GitHub cấp.

### Tài khoản dùng thử

| Vai trò | Username | Mật khẩu |
|---|---|---|
| Khách hàng (test) | `khach` | `Khach@123` |
| Quản lý (admin) | `admin` | `Admin@123` |

Khách hàng cũng có thể tự đăng ký tài khoản mới ở màn hình đăng nhập.

## Chức năng

**Khách hàng**
- Xem thực đơn, mua vật phẩm (thêm / sửa / xóa hóa đơn của mình)
- Gửi phản hồi (thêm / sửa / xóa)
- Chatbox AI, đổi mật khẩu

**Quản lý**
- Quản lý: sản phẩm, loại sản phẩm, hóa đơn, thanh toán, khách hàng, nhân viên, bảng lương, thỏa thuận lương, phản hồi, tài khoản
- Xem hóa đơn đã thanh toán
- Doanh thu theo khoảng ngày, kèm biểu đồ cột, **xuất file Excel (.xlsx)** thật; mọi danh sách đều có nút 📥 Xuất Excel
- Nút **Đặt lại dữ liệu mẫu**

**Quy tắc nghiệp vụ**
- Bảng lương: đi làm từ 25 ngày trở lên thì được cộng thưởng và phụ cấp, nếu không chỉ nhận lương cơ bản.
- Hóa đơn đã thanh toán thì không sửa hoặc xóa được.
- Tên loại sản phẩm, tên đăng nhập không được trùng.

**Chatbox AI** – ví dụ câu lệnh:
- `có sản phẩm bánh bao không?`
- `giá cà phê sữa`
- `mở thanh toán`
- `mua sản phẩm bánh bao với 2`
- `lệnh` (xem danh sách lệnh)

## Cơ sở dữ liệu

10 bảng: `NGUOIDUNG`, `NhanVien`, `KhachHang`, `LoaiSanPham`, `SanPham`, `HoaDon`, `PhanHoi`, `ThanhToan`, `BangLuong`, `ThoaThuanLuong`.

- `database/QuanLyCanTin_full.sql`: script SQL Server đầy đủ (tạo CSDL `DEANCN1`, 10 bảng, dữ liệu mẫu, 2 tài khoản, view doanh thu). Chạy lại nhiều lần được.
- `database/DEANCN1.sql`: file SQL gốc của đồ án.
- `database/DEANCN1.db`: bản SQLite có sẵn dữ liệu, mở bằng DB Browser for SQLite nếu chưa cài SQL Server.
- Bản web **lưu dữ liệu trong trình duyệt** (localStorage, khóa `cantin_db`), mỗi trình duyệt có dữ liệu riêng. Chưa kết nối trực tiếp tới SQL Server.

Xem dữ liệu trong trình duyệt: nhấn F12 → Console:

```js
console.table(JSON.parse(localStorage.getItem('cantin_db')).NhanVien)
```

## Cấu trúc thư mục

```
index.html                       Giao diện và xử lý của toàn bộ ứng dụng
database/QuanLyCanTin_full.sql   Script SQL Server đầy đủ
database/DEANCN1.sql             Script gốc của đồ án
database/DEANCN1.db              CSDL SQLite có sẵn dữ liệu
tests/                           Kiểm thử tự động (run-tests.js, ket-qua-kiem-thu.json)
docs/                            Báo cáo đồ án; docs/images: ảnh giao diện và sơ đồ
README.md
.gitignore
```

## Kiểm thử

Có 49 test case (47 chạy tự động, 2 ca xuất Excel kiểm thử thủ công). Chạy tự động:

```bash
cd tests
npm install
npm test
```

Kết quả chi tiết lưu ở `tests/ket-qua-kiem-thu.json`.

## Ảnh minh họa

| Đăng nhập | Thực đơn (khách hàng) |
|---|---|
| ![Đăng nhập](docs/images/01_dang_nhap.jpg) | ![Thực đơn](docs/images/03_khach_thuc_don_hoa_don.jpg) |

| Doanh thu | Chatbox AI |
|---|---|
| ![Doanh thu](docs/images/21_doanh_thu.jpg) | ![Chatbox](docs/images/06_chatbox.jpg) |

Các sơ đồ (hoạt động, lớp, tuần tự, trạng thái, kiến trúc) nằm trong `docs/images/so-do-*.png`.

## Hạn chế và hướng phát triển

- Chưa có máy chủ phía sau (Node.js / ASP.NET) để nối web với SQL Server.
- Mật khẩu đang lưu chữ thường, chưa mã hóa — chỉ dùng cho mục đích demo.
- Chưa in hóa đơn trực tiếp ra máy in.
- Xuất Excel dùng thư viện SheetJS tải từ CDN nên **cần Internet**; file chỉ tải về được khi mở `index.html` trên máy hoặc qua GitHub Pages.
- Chưa tích hợp thanh toán QR Code và nhận diện giọng nói.
