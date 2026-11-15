# 🍜 Phần mềm quản lý căn tin (bản web)

Đồ án chuyên ngành: **Xây dựng phần mềm quản lý căn tin**
Trường Đại học Tiền Giang – Khoa Kỹ thuật Công nghệ
Sinh viên: Nguyễn Minh Chiến – DH CNTT 22A · GVHD: Trần Thị Diễm Trang
           Huỳnh Thế Hào - DH CNTT 21B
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
index.html            Giao diện và xử lý của toàn bộ ứng dụng
database/QuanLyCanTin_full.sql  Script SQL Server đầy đủ
database/DEANCN1.sql           Script gốc của đồ án
database/DEANCN1.db            CSDL SQLite có sẵn dữ liệu
docs/                 Báo cáo đồ án (tùy chọn)
README.md
```

## Hạn chế và hướng phát triển

- Chưa có máy chủ phía sau (Node.js / ASP.NET) để nối web với SQL Server.
- Mật khẩu đang lưu chữ thường, chưa mã hóa — chỉ dùng cho mục đích demo.
- Chưa in hóa đơn trực tiếp ra máy in.
- Xuất Excel dùng thư viện SheetJS tải từ CDN nên **cần Internet**; file chỉ tải về được khi mở `index.html` trên máy hoặc qua GitHub Pages.
- Chưa tích hợp thanh toán QR Code và nhận diện giọng nói.
