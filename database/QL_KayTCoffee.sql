
CREATE DATABASE QL_KayTCoffee;
GO
USE QL_KayTCoffee;
GO


CREATE TABLE danhMuc (
    maDanhMuc     INT             IDENTITY(1,1) NOT NULL,
    tenDanhMuc    NVARCHAR(100)   NOT NULL,
    moTa          NVARCHAR(255)   NULL,
    CONSTRAINT PK_danhMuc PRIMARY KEY (maDanhMuc)
);
GO

CREATE TABLE sanPham (
    maSanPham     INT             IDENTITY(1,1) NOT NULL,
    tenSanPham    NVARCHAR(100)   NOT NULL,
    gia           DECIMAL(18,2)   NOT NULL,
    moTa          NVARCHAR(500)   NULL,
    trangThai     NVARCHAR(30)    NOT NULL,
    hinhAnh       VARCHAR(255)    NOT NULL,
    maDanhMuc     INT             NOT NULL,
    CONSTRAINT PK_sanPham PRIMARY KEY (maSanPham),
    CONSTRAINT FK_sanPham_danhMuc FOREIGN KEY (maDanhMuc)
        REFERENCES danhMuc (maDanhMuc)
);
GO

CREATE TABLE ban (
    maBan         INT             IDENTITY(1,1) NOT NULL,
    soBan         INT             NOT NULL,
    trangThai     NVARCHAR(30)    NOT NULL,
    CONSTRAINT PK_ban PRIMARY KEY (maBan)
);
GO

CREATE TABLE nhanVien (
    maNhanVien    INT             IDENTITY(1,1) NOT NULL,
    hoTen         NVARCHAR(100)   NOT NULL,
    ngaySinh      DATE            NOT NULL,
    diaChi        NVARCHAR(255)   NOT NULL,
    soDienThoai   VARCHAR(15)     NOT NULL,
    email         VARCHAR(100)    NOT NULL,
    CONSTRAINT PK_nhanVien PRIMARY KEY (maNhanVien),
    CONSTRAINT UQ_nhanVien_email UNIQUE (email)
);
GO

CREATE TABLE taiKhoan (
    maTaiKhoan    INT             IDENTITY(1,1) NOT NULL,
    tenDangNhap   VARCHAR(50)     NOT NULL,
    matKhau       VARCHAR(255)    NOT NULL,
    vaiTro        NVARCHAR(20)    NOT NULL,
    maNhanVien    INT             NOT NULL,
    CONSTRAINT PK_taiKhoan PRIMARY KEY (maTaiKhoan),
    CONSTRAINT UQ_taiKhoan_tenDangNhap UNIQUE (tenDangNhap),
    CONSTRAINT UQ_taiKhoan_maNhanVien UNIQUE (maNhanVien),
    CONSTRAINT FK_taiKhoan_nhanVien FOREIGN KEY (maNhanVien)
        REFERENCES nhanVien (maNhanVien)
);
GO

CREATE TABLE hoaDon (
    maHoaDon               INT             IDENTITY(1,1) NOT NULL,
    ngayLap                 DATETIME        NOT NULL,
    tongTien                DECIMAL(18,2)   NOT NULL,
    trangThai               NVARCHAR(30)    NOT NULL,
    loaiDon                 NVARCHAR(20)    NOT NULL,
    phuongThucThanhToan     NVARCHAR(30)    NOT NULL,
    trangThaiThanhToan      BIT             NOT NULL,
    maBan                   INT             NULL,
    maNhanVien              INT             NOT NULL,
    CONSTRAINT PK_hoaDon PRIMARY KEY (maHoaDon),
    CONSTRAINT FK_hoaDon_ban FOREIGN KEY (maBan)
        REFERENCES ban (maBan),
    CONSTRAINT FK_hoaDon_nhanVien FOREIGN KEY (maNhanVien)
        REFERENCES nhanVien (maNhanVien)
);
GO

CREATE TABLE chiTietHoaDon (
    maChiTiet     INT             IDENTITY(1,1) NOT NULL,
    maSanPham     INT             NOT NULL,
    maHoaDon      INT             NOT NULL,
    soLuong       INT             NOT NULL,
    donGia        DECIMAL(18,2)   NOT NULL,
    thanhTien     DECIMAL(18,2)   NOT NULL,
    ghiChu        NVARCHAR(255)   NULL,
    CONSTRAINT PK_chiTietHoaDon PRIMARY KEY (maChiTiet),
    CONSTRAINT FK_chiTietHoaDon_sanPham FOREIGN KEY (maSanPham)
        REFERENCES sanPham (maSanPham),
    CONSTRAINT FK_chiTietHoaDon_hoaDon FOREIGN KEY (maHoaDon)
        REFERENCES hoaDon (maHoaDon)
);
GO

INSERT INTO danhMuc (tenDanhMuc, moTa) VALUES
(N'Cà phê',        N'Các loại cà phê pha máy, pha phin'),
(N'Trà trái cây',  N'Trà trái cây, trà sữa các loại'),
(N'Đá xay',        N'Các món đá xay (frappe, smoothie)'),
(N'Bánh ngọt',     N'Bánh ăn kèm cà phê, đồ uống'),
(N'Topping',       N'Các loại topping thêm kèm đồ uống');
GO

INSERT INTO nhanVien (hoTen, ngaySinh, diaChi, soDienThoai, email) VALUES
(N'Nguyễn Văn An',   '1995-03-12', N'12 Lê Lợi, Quận 1, TP.HCM',      '0901234567', 'an.nguyen@example.com'),
(N'Trần Thị Bình',   '1998-07-25', N'45 Nguyễn Trãi, Quận 5, TP.HCM', '0902345678', 'binh.tran@example.com'),
(N'Lê Hoàng Cường',  '2001-11-02', N'78 Cách Mạng Tháng 8, Q3',       '0903456789', 'cuong.le@example.com'),
(N'Phạm Thị Dung',   '2000-01-18', N'9 Điện Biên Phủ, Bình Thạnh',    '0904567890', 'dung.pham@example.com');
GO

INSERT INTO ban (soBan, trangThai) VALUES
(1, N'Trống'),
(2, N'Đang phục vụ'),
(3, N'Trống'),
(4, N'Đang phục vụ'),
(5, N'Đã đặt trước'),
(6, N'Trống');
GO

INSERT INTO sanPham (tenSanPham, gia, moTa, trangThai, hinhAnh, maDanhMuc) VALUES
-- Cà phê (maDanhMuc = 1)
(N'Cà phê đen đá',      25000, N'Cà phê phin truyền thống, đậm đà',        N'Đang bán', 'images/caphedenda.jpg',   1),
(N'Cà phê sữa đá',      29000, N'Cà phê phin pha kèm sữa đặc',              N'Đang bán', 'images/caphesuada.jpg',   1),
(N'Bạc xỉu',            32000, N'Cà phê sữa tỷ lệ sữa nhiều hơn',           N'Đang bán', 'images/bacxiu.jpg',       1),
(N'Espresso',           35000, N'Cà phê máy nguyên chất',                   N'Đang bán', 'images/espresso.jpg',     1),
(N'Cappuccino',         42000, N'Cà phê máy kèm bọt sữa mịn',               N'Đang bán', 'images/cappuccino.jpg',   1),
(N'Latte',              42000, N'Cà phê máy kèm nhiều sữa tươi',            N'Đang bán', 'images/latte.jpg',        1),
-- Trà trái cây (maDanhMuc = 2)
(N'Trà đào cam sả',     39000, N'Trà đào thơm mát kèm cam và sả',           N'Đang bán', 'images/tradao.jpg',       2),
(N'Trà vải',            35000, N'Trà thơm vị vải tươi mát',                 N'Đang bán', 'images/travai.jpg',       2),
(N'Trà sữa trân châu',  35000, N'Trà sữa truyền thống kèm trân châu đen',   N'Đang bán', 'images/trasua.jpg',       2),
-- Đá xay (maDanhMuc = 3)
(N'Cà phê đá xay',      45000, N'Cà phê xay đá kem béo mịn',                N'Đang bán', 'images/caphedaxay.jpg',   3),
(N'Matcha đá xay',      45000, N'Trà xanh matcha xay đá kem tươi',          N'Đang bán', 'images/matchadaxay.jpg',  3),
-- Bánh ngọt (maDanhMuc = 4)
(N'Bánh croissant bơ',  28000, N'Bánh sừng bò bơ Pháp',                     N'Đang bán', 'images/croissant.jpg',    4),
(N'Bánh tiramisu',      35000, N'Bánh tiramisu vị cà phê',                  N'Ngừng bán', 'images/tiramisu.jpg',    4),
-- Topping (maDanhMuc = 5)
(N'Trân châu đen',       6000, N'Topping trân châu đen dẻo',                N'Đang bán', 'images/tranchau.jpg',     5),
(N'Thạch cà phê',        6000, N'Topping thạch vị cà phê',                  N'Đang bán', 'images/thachcaphe.jpg',   5);
GO

INSERT INTO taiKhoan (tenDangNhap, matKhau, vaiTro, maNhanVien) VALUES
('annguyen',  'hashed_password_1', N'Quản lý',  1),
('binhtran',  'hashed_password_2', N'Thu ngân', 2),
('cuongle',   'hashed_password_3', N'Pha chế',  3),
('dungpham',  'hashed_password_4', N'Phục vụ',  4);
GO

INSERT INTO hoaDon (ngayLap, tongTien, trangThai, loaiDon, phuongThucThanhToan, trangThaiThanhToan, maBan, maNhanVien) VALUES
('2026-07-14 07:30:00', 67000,  N'Hoàn thành', N'Tại quán',  N'Tiền mặt',     1, 2,    4),
('2026-07-14 09:15:00', 87000,  N'Hoàn thành', N'Tại quán',  N'Chuyển khoản', 1, 4,    4),
('2026-07-14 10:00:00', 39000,  N'Hoàn thành', N'Mang về',   N'Ví điện tử',   1, NULL, 2),
('2026-07-15 08:20:00', 90000,  N'Hoàn thành', N'Giao hàng', N'Ví điện tử',   1, NULL, 2),
('2026-07-15 15:45:00', 47000,  N'Đang xử lý', N'Tại quán',  N'Tiền mặt',     0, 1,    4);
GO

INSERT INTO chiTietHoaDon (maSanPham, maHoaDon, soLuong, donGia, thanhTien, ghiChu) VALUES
-- Hóa đơn 1: Cappuccino(5) + Croissant(12)
(5,  1, 1, 42000, 42000, N'Ít đường'),
(12, 1, 1, 28000, 28000, NULL),
-- Hóa đơn 2: Trà đào(7) + Trà sữa trân châu(9) + topping trân châu(14) x2
(7,  2, 1, 39000, 39000, N'Ít đá'),
(9,  2, 1, 35000, 35000, NULL),
(14, 2, 1, 6000,  6000,  N'Thêm trân châu'),
(14, 2, 1, 6000,  6000,  N'Thêm trân châu'),
-- Hóa đơn 3: Trà vải(8) + Thạch cà phê(15)
(8,  3, 1, 35000, 35000, N'Không đường'),
(15, 3, 1, 6000,  6000,  N'Thêm thạch cà phê'),
-- Hóa đơn 4: Cà phê đá xay(10) + Matcha đá xay(11)
(10, 4, 1, 45000, 45000, NULL),
(11, 4, 1, 45000, 45000, NULL),
-- Hóa đơn 5: Cà phê sữa đá(2) + Cà phê đen đá(1)
(2,  5, 1, 29000, 29000, NULL),
(1,  5, 1, 25000, 18000, N'Khuyến mãi combo sáng');
GO