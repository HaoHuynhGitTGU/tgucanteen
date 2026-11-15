GO

-- Tạo cơ sở dữ liệu mới
CREATE DATABASE DEANCN1;
GO

USE DEANCN1;

-- Tạo bảng Nhân viên
CREATE TABLE NhanVien (
    MaNV NVARCHAR(10) PRIMARY KEY,
    HoTen NVARCHAR(100) NOT NULL,
    SDT VARCHAR(15) UNIQUE NOT NULL,
    DiaChi NVARCHAR(255)
);

-- Tạo bảng Quản lý tài khoản
CREATE TABLE NGUOIDUNG (
    idnguoidung NVARCHAR(10) PRIMARY KEY,
    username NVARCHAR(50) NOT NULL UNIQUE,
    matkhau NVARCHAR(50) NOT NULL,
    loainguoidung NVARCHAR(20) NOT NULL
);

-- Tạo bảng Khách hàng
CREATE TABLE KhachHang (
    MaKH NVARCHAR(10) PRIMARY KEY,
    HoTen NVARCHAR(100) NOT NULL,
    SDT VARCHAR(15) UNIQUE NOT NULL,
    DiaChi NVARCHAR(255)
);

-- Tạo bảng Loại sản phẩm
CREATE TABLE LoaiSanPham (
    MaLoaiSP NVARCHAR(10) PRIMARY KEY,
    TenLoai NVARCHAR(100) NOT NULL UNIQUE
);

-- Tạo bảng Sản phẩm
CREATE TABLE SanPham (
    MaSP NVARCHAR(10) PRIMARY KEY,
    TenSP NVARCHAR(255) NOT NULL,
    MaLoaiSP NVARCHAR(10) NOT NULL,
    GiaBan INT NOT NULL CHECK (GiaBan > 0),
    FOREIGN KEY (MaLoaiSP) REFERENCES LoaiSanPham(MaLoaiSP) ON DELETE CASCADE
);

-- Tạo bảng Hóa đơn (gộp luôn chi tiết hóa đơn)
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
-- Tạo bảng Phản hồi khách hàng
CREATE TABLE PhanHoi (
    MaPhanHoi NVARCHAR(10) PRIMARY KEY,
    MaKH NVARCHAR(10) NOT NULL,
    NoiDung NVARCHAR(500) NOT NULL,
    NgayGopY DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (MaKH) REFERENCES KhachHang(MaKH) ON DELETE CASCADE
);


-- Tạo bảng Tổng doanh thu

-- Tạo bảng Thanh toán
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


-- Thêm dữ liệu vào bảng NGUOIDUNG
INSERT INTO NGUOIDUNG (idnguoidung, username, matkhau, loainguoidung)
VALUES ('ND01', 'admin', '123', 'admin');

-- Thêm dữ liệu vào bảng Nhân viên
INSERT INTO NhanVien (MaNV, HoTen, SDT, DiaChi)
VALUES 
    ('NV001', N'Nguyễn Văn A', '0987654321', N'123 Đường Lê Lợi, TP.HCM'),
    ('NV002', N'Trần Thị B', '0978123456', N'456 Đường Nguyễn Trãi, Hà Nội'),
    ('NV003', N'Phạm Văn C', '0965234789', N'789 Đường Trần Phú, Đà Nẵng'),
    ('NV004', N'Lê Thị D', '0912345678', N'101 Đường Hoàng Văn Thụ, Cần Thơ'),
    ('NV005', N'Hoàng Văn E', '0905123123', N'202 Đường Hai Bà Trưng, Hải Phòng');

-- Thêm dữ liệu vào bảng Loại sản phẩm
INSERT INTO LoaiSanPham (MaLoaiSP, TenLoai)
VALUES
    ('LSP001', N'Nước giải khát'),
    ('LSP002', N'Bánh & Thức ăn nhanh'),
    ('LSP003', N'Gà rán & Đồ chiên'),
    ('LSP004', N'Cà phê & Trà sữa'),
    ('LSP005', N'Đồ ăn vặt');

-- Thêm dữ liệu vào bảng Sản phẩm
INSERT INTO SanPham (MaSP, TenSP, MaLoaiSP, GiaBan)
VALUES
    ('SP001', N'Coca Cola', 'LSP001', 10000),
    ('SP002', N'Pepsi', 'LSP001', 10000),
    ('SP003', N'Bánh mì thịt', 'LSP002', 20000),
    ('SP004', N'Bánh bao', 'LSP002', 15000),
    ('SP005', N'Gà rán', 'LSP003', 35000),
    ('SP006', N'Cà phê sữa', 'LSP004', 15000),
    ('SP007', N'Trà sữa trân châu', 'LSP004', 25000),
    ('SP008', N'Nước suối Lavie', 'LSP001', 8000);

-- Thêm dữ liệu vào bảng Khách hàng
INSERT INTO KhachHang (MaKH, HoTen, SDT, DiaChi)
VALUES
    ('KH001', N'Nguyễn Văn An', '0987123456', N'123 Đường Lê Lợi, TP.HCM'),
    ('KH002', N'Trần Thị Bích', '0978567890', N'456 Đường Nguyễn Trãi, Hà Nội'),
    ('KH003', N'Phạm Minh Tuấn', '0965987456', N'789 Đường Trần Phú, Đà Nẵng'),
    ('KH004', N'Lê Thị Lan', '0912345689', N'101 Đường Hoàng Văn Thụ, Cần Thơ'),
    ('KH005', N'Hoàng Văn Hùng', '0905765432', N'202 Đường Hai Bà Trưng, Hải Phòng');

-- Thêm dữ liệu vào bảng Hóa đơn
INSERT INTO HoaDon (MaHD, MaKH, MaNV, MaSP, SoLuong, NgayLap, ThanhTien)
VALUES 
    ('HD001', 'KH001', 'NV001', 'SP001', 2, '2024-03-04', 20000),
    ('HD002', 'KH002', 'NV002', 'SP003', 1, '2024-03-04', 20000);
	-- Thêm dữ liệu vào bảng PhanHoi
INSERT INTO PhanHoi (MaPhanHoi, MaKH, NoiDung, NgayGopY)
VALUES
    ('PH001', 'KH001', N'Sản phẩm rất ngon, tôi sẽ tiếp tục ủng hộ.', '2024-03-04'),
    ('PH002', 'KH002', N'Dịch vụ tốt, nhân viên thân thiện.', '2024-03-04'),
    ('PH003', 'KH003', N'Giao hàng hơi chậm, cần cải thiện.', '2024-03-04'),
    ('PH004', 'KH004', N'Thực đơn đa dạng, giá cả hợp lý.', '2024-03-04'),
    ('PH005', 'KH005', N'Tôi mong muốn có thêm nhiều combo ưu đãi.', '2024-03-04');

	INSERT INTO BangLuong (MaBLuong, MaNV, LuongCoBan, SoNgayLam, Thuong, PhuCap, TongLuong)
VALUES 
    ('BL001', 'NV001', 5000000, 26, 500000, 300000, 5800000),
    ('BL002', 'NV002', 4800000, 25, 400000, 200000, 5400000),
    ('BL003', 'NV003', 4700000, 24, 300000, 250000, 5250000),
    ('BL004', 'NV004', 5100000, 27, 600000, 350000, 6050000),
    ('BL005', 'NV005', 4900000, 26, 450000, 300000, 5650000);

INSERT INTO ThoaThuanLuong (MaNV, LuongCoBan, Thuong, PhuCap)
VALUES 
    ('NV001', 5000000, 500000, 300000),
    ('NV002', 4800000, 400000, 200000),
    ('NV003', 4700000, 300000, 250000),
    ('NV004', 5100000, 600000, 350000),
    ('NV005', 4900000, 450000, 300000);


	INSERT INTO PhanHoi (MaPhanHoi, MaKH, NoiDung, NgayGopY)
VALUES
    ('PH006', 'KH002', N'Tôi rất thích món gà rán, sẽ quay lại lần sau!', '2025-03-09');


INSERT INTO ThanhToan (MaThanhToan, MaHD, SoLuong, ThanhTien, NgayLapPhieu)VALUES ('TT001', 'HD001', 2, 20000, '2024-03-04')



select * from ThanhToan

SELECT YEAR(NgayLapPhieu) AS Nam,  MONTH(NgayLapPhieu) AS Thang,  DAY(NgayLapPhieu) AS Ngay,  SUM(ThanhTien),NgayLapPhieu AS TongTien FROM ThanhToan WHERE NgayLapPhieu BETWEEN '2024-03-04 ' AND '2025-03-28 ' GROUP BY YEAR(NgayLapPhieu), MONTH(NgayLapPhieu), DAY(NgayLapPhieu) ORDER BY Nam, Thang, Ngay,NgayLapPhieu;

SELECT 
    YEAR(NgayLapPhieu) AS Nam,  
    MONTH(NgayLapPhieu) AS Thang,  
    DAY(NgayLapPhieu) AS Ngay,
	
    SUM(ThanhTien) AS TongTien  -- Đặt alias đúng cho tổng tiền
FROM ThanhToan  
WHERE NgayLapPhieu BETWEEN '2024-03-04' AND '2025-03-28'  
GROUP BY YEAR(NgayLapPhieu), MONTH(NgayLapPhieu), DAY(NgayLapPhieu)  
ORDER BY Nam, Thang, Ngay;

SELECT 
    YEAR(NgayLapPhieu) AS Nam,  
    MONTH(NgayLapPhieu) AS Thang,  
    DAY(NgayLapPhieu) AS Ngay,  
    FORMAT(NgayLapPhieu, 'yyyy-MM-dd') AS NgayThangNam,  -- Cột lấy nguyên ngày tháng năm
    SUM(ThanhTien) AS TongTien  
FROM ThanhToan  
WHERE NgayLapPhieu BETWEEN '2024-03-04' AND '2025-03-28'  
GROUP BY YEAR(NgayLapPhieu), MONTH(NgayLapPhieu), DAY(NgayLapPhieu), NgayLapPhieu  
ORDER BY Nam, Thang, Ngay;
select * from NhanVien

SELECT COUNT(*) FROM NhanVien WHERE HoTen = N'Nguyễn Văn A'
select * from SanPham
SELECT COUNT(*) FROM SanPham WHERE TenSP = N'coca cola'
select MaSP,TenSP,GiaBan  from SanPham
SELECT GiaBan FROM SanPham WHERE TenSP = N'coca cola'  

SELECT * FROM SanPham WHERE TenSP LIKE N'%Pepsi%'

select * from HoaDon

select * from ThanhToan where MaThanhToan = 'TT001'
update  PhanHoi  set MaKH='KH005',NoiDung=N'hu',NgayGopY='2025-04-13 00:00:00.000'where MaPhanHoi='PH009'
select * from PhanHoi
delete from PhanHoi where MaPhanHoi=''
