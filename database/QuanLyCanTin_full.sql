/* =====================================================
   CSDL QUẢN LÝ CĂN TIN - DEANCN1 (SQL Server)
   Chạy toàn bộ file bằng SSMS (F5). Chạy lại nhiều lần được.
   Dữ liệu mẫu khớp với bản web (index.html).
   ===================================================== */
IF DB_ID(N'DEANCN1') IS NULL CREATE DATABASE DEANCN1;
GO
USE DEANCN1;
GO

-- Xóa theo thứ tự phụ thuộc để chạy lại được
DROP VIEW IF EXISTS vw_DoanhThuNgay;
DROP TABLE IF EXISTS ThanhToan, PhanHoi, HoaDon, BangLuong, ThoaThuanLuong, SanPham, LoaiSanPham, KhachHang, NhanVien, NGUOIDUNG;
GO

CREATE TABLE NGUOIDUNG (
    idnguoidung NVARCHAR(10) PRIMARY KEY,
    username NVARCHAR(50) NOT NULL UNIQUE,
    matkhau NVARCHAR(50) NOT NULL,
    loainguoidung NVARCHAR(20) NOT NULL
);
CREATE TABLE NhanVien (
    MaNV NVARCHAR(10) PRIMARY KEY,
    HoTen NVARCHAR(100) NOT NULL,
    SDT VARCHAR(15) UNIQUE NOT NULL,
    DiaChi NVARCHAR(255)
);
CREATE TABLE KhachHang (
    MaKH NVARCHAR(10) PRIMARY KEY,
    HoTen NVARCHAR(100) NOT NULL,
    SDT VARCHAR(15) NULL,          -- cho phép trống (khách tự đăng ký chưa có SĐT)
    DiaChi NVARCHAR(255)
);
CREATE UNIQUE INDEX UX_KhachHang_SDT ON KhachHang(SDT) WHERE SDT IS NOT NULL;
CREATE TABLE LoaiSanPham (
    MaLoaiSP NVARCHAR(10) PRIMARY KEY,
    TenLoai NVARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE SanPham (
    MaSP NVARCHAR(10) PRIMARY KEY,
    TenSP NVARCHAR(255) NOT NULL,
    MaLoaiSP NVARCHAR(10) NOT NULL,
    GiaBan INT NOT NULL CHECK (GiaBan > 0),
    FOREIGN KEY (MaLoaiSP) REFERENCES LoaiSanPham(MaLoaiSP) ON DELETE CASCADE
);
CREATE TABLE HoaDon (
    MaHD NVARCHAR(10) PRIMARY KEY,
    MaKH NVARCHAR(10) NULL,
    MaNV NVARCHAR(10) NOT NULL,
    MaSP NVARCHAR(10) NOT NULL,
    SoLuong INT NOT NULL CHECK (SoLuong > 0),
    NgayLap DATETIME DEFAULT GETDATE(),
    ThanhTien INT NOT NULL DEFAULT 0 CHECK (ThanhTien >= 0),
    FOREIGN KEY (MaKH) REFERENCES KhachHang(MaKH) ON DELETE CASCADE,
    FOREIGN KEY (MaNV) REFERENCES NhanVien(MaNV) ON DELETE CASCADE,
    FOREIGN KEY (MaSP) REFERENCES SanPham(MaSP) ON DELETE CASCADE
);
CREATE TABLE PhanHoi (
    MaPhanHoi NVARCHAR(10) PRIMARY KEY,
    MaKH NVARCHAR(10) NOT NULL,
    NoiDung NVARCHAR(500) NOT NULL,
    NgayGopY DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (MaKH) REFERENCES KhachHang(MaKH) ON DELETE CASCADE
);
CREATE TABLE ThanhToan (
    MaThanhToan NVARCHAR(10) PRIMARY KEY,
    MaHD NVARCHAR(10) NOT NULL,
    SoLuong INT NOT NULL CHECK (SoLuong > 0),
    ThanhTien INT NOT NULL CHECK (ThanhTien >= 0),
    NgayLapPhieu DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (MaHD) REFERENCES HoaDon(MaHD) ON DELETE CASCADE
);
CREATE TABLE BangLuong (
    MaBLuong NVARCHAR(10) PRIMARY KEY,
    MaNV NVARCHAR(10) NOT NULL,
    LuongCoBan INT NOT NULL,
    SoNgayLam INT NOT NULL,
    Thuong INT DEFAULT 0,
    PhuCap INT DEFAULT 0,
    TongLuong INT NOT NULL,
    FOREIGN KEY (MaNV) REFERENCES NhanVien(MaNV) ON DELETE CASCADE
);
CREATE TABLE ThoaThuanLuong (
    MaNV NVARCHAR(10) PRIMARY KEY,
    LuongCoBan INT NOT NULL CHECK (LuongCoBan > 0),
    Thuong INT DEFAULT 0 CHECK (Thuong >= 0),
    PhuCap INT DEFAULT 0 CHECK (PhuCap >= 0),
    FOREIGN KEY (MaNV) REFERENCES NhanVien(MaNV) ON DELETE CASCADE
);
GO

-- ================= DỮ LIỆU MẪU =================
-- Tài khoản: admin / Admin@123 (quản lý), khach / Khach@123 (khách hàng)
INSERT INTO NGUOIDUNG VALUES
 ('QL001', 'admin', 'Admin@123', 'QuanLy'),
 ('KH006', 'khach', 'Khach@123', 'KhachHang');

INSERT INTO NhanVien VALUES
 ('NV001', N'Nguyễn Văn A', '0987654321', N'123 Đường Lê Lợi, TP.HCM'),
 ('NV002', N'Trần Thị B',   '0978123456', N'456 Đường Nguyễn Trãi, Hà Nội'),
 ('NV003', N'Phạm Văn C',   '0965234789', N'789 Đường Trần Phú, Đà Nẵng'),
 ('NV004', N'Lê Thị D',     '0912345678', N'101 Đường Hoàng Văn Thụ, Cần Thơ'),
 ('NV005', N'Hoàng Văn E',  '0905123123', N'202 Đường Hai Bà Trưng, Hải Phòng');

INSERT INTO KhachHang VALUES
 ('KH001', N'Nguyễn Văn An',   '0987123456', N'123 Đường Lê Lợi, TP.HCM'),
 ('KH002', N'Trần Thị Bích',   '0978567890', N'456 Đường Nguyễn Trãi, Hà Nội'),
 ('KH003', N'Phạm Minh Tuấn',  '0965987456', N'789 Đường Trần Phú, Đà Nẵng'),
 ('KH004', N'Lê Thị Lan',      '0912345689', N'101 Đường Hoàng Văn Thụ, Cần Thơ'),
 ('KH005', N'Hoàng Văn Hùng',  '0905765432', N'202 Đường Hai Bà Trưng, Hải Phòng'),
 ('KH006', N'Khách Test',      NULL,         NULL);

INSERT INTO LoaiSanPham VALUES
 ('LSP001', N'Nước giải khát'), ('LSP002', N'Bánh & Thức ăn nhanh'),
 ('LSP003', N'Gà rán & Đồ chiên'), ('LSP004', N'Cà phê & Trà sữa'), ('LSP005', N'Đồ ăn vặt');

INSERT INTO SanPham VALUES
 ('SP001', N'Coca Cola', 'LSP001', 10000), ('SP002', N'Pepsi', 'LSP001', 10000),
 ('SP003', N'Bánh mì thịt', 'LSP002', 20000), ('SP004', N'Bánh bao', 'LSP002', 15000),
 ('SP005', N'Gà rán', 'LSP003', 35000), ('SP006', N'Cà phê sữa', 'LSP004', 15000),
 ('SP007', N'Trà sữa trân châu', 'LSP004', 25000), ('SP008', N'Nước suối Lavie', 'LSP001', 8000);

INSERT INTO HoaDon (MaHD, MaKH, MaNV, MaSP, SoLuong, NgayLap, ThanhTien) VALUES
 ('HD001', 'KH001', 'NV001', 'SP001', 2, '2024-03-04', 20000),
 ('HD002', 'KH002', 'NV002', 'SP003', 1, '2024-03-04', 20000),
 ('HD003', 'KH006', 'NV001', 'SP005', 1, '2026-11-14', 35000);

INSERT INTO ThanhToan (MaThanhToan, MaHD, SoLuong, ThanhTien, NgayLapPhieu) VALUES
 ('TT001', 'HD001', 2, 20000, '2024-03-04');

INSERT INTO PhanHoi (MaPhanHoi, MaKH, NoiDung, NgayGopY) VALUES
 ('PH001', 'KH001', N'Sản phẩm rất ngon, tôi sẽ tiếp tục ủng hộ.', '2024-03-04'),
 ('PH002', 'KH002', N'Dịch vụ tốt, nhân viên thân thiện.', '2024-03-04'),
 ('PH003', 'KH003', N'Giao hàng hơi chậm, cần cải thiện.', '2024-03-04'),
 ('PH004', 'KH004', N'Thực đơn đa dạng, giá cả hợp lý.', '2024-03-04'),
 ('PH005', 'KH005', N'Tôi mong muốn có thêm nhiều combo ưu đãi.', '2024-03-04'),
 ('PH006', 'KH002', N'Tôi rất thích món gà rán, sẽ quay lại lần sau!', '2025-03-09');

INSERT INTO ThoaThuanLuong VALUES
 ('NV001', 5000000, 500000, 300000), ('NV002', 4800000, 400000, 200000),
 ('NV003', 4700000, 300000, 250000), ('NV004', 5100000, 600000, 350000),
 ('NV005', 4900000, 450000, 300000);

INSERT INTO BangLuong VALUES
 ('BL001', 'NV001', 5000000, 26, 500000, 300000, 5800000),
 ('BL002', 'NV002', 4800000, 25, 400000, 200000, 5400000),
 ('BL003', 'NV003', 4700000, 24, 300000, 250000, 5250000),
 ('BL004', 'NV004', 5100000, 27, 600000, 350000, 6050000),
 ('BL005', 'NV005', 4900000, 26, 450000, 300000, 5650000);
GO

-- View doanh thu theo ngày
CREATE VIEW vw_DoanhThuNgay AS
SELECT CAST(NgayLapPhieu AS DATE) AS Ngay, SUM(ThanhTien) AS DoanhThu
FROM ThanhToan
GROUP BY CAST(NgayLapPhieu AS DATE);
GO

-- Kiểm tra nhanh
SELECT 'NhanVien' AS Bang, COUNT(*) AS SoDong FROM NhanVien
UNION ALL SELECT 'KhachHang', COUNT(*) FROM KhachHang
UNION ALL SELECT 'SanPham', COUNT(*) FROM SanPham
UNION ALL SELECT 'HoaDon', COUNT(*) FROM HoaDon;
-- Doanh thu theo khoảng ngày:
-- SELECT * FROM vw_DoanhThuNgay WHERE Ngay BETWEEN '2024-01-01' AND '2026-12-31' ORDER BY Ngay;
