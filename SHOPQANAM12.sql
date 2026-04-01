CREATE DATABASE SHOPQANAM1234
GO
USE SHOPQANAM12
GO

CREATE TABLE thuong_hieu(
    id_thuong_hieu INT IDENTITY(1,1) PRIMARY KEY,
    ten_thuong_hieu NVARCHAR(250)
);
GO


INSERT INTO thuong_hieu (ten_thuong_hieu) 
VALUES
('OWEN'),
('COOLMATE'),
('4MEN'),
('PEDRO'),
('KRIK'),
('UNIQLO'),
('NIKE'),
('ADIDAS'),
('TOPSHOP'),
('MAY10');
GO


CREATE TABLE mau_sac(
    id_mau_sac INT IDENTITY(1,1) PRIMARY KEY,
    ten_mau_sac NVARCHAR(250)
);
GO


INSERT INTO mau_sac (ten_mau_sac)
VALUES
(N'Đỏ'),
(N'Xanh Lam'),
(N'Cam'),
(N'Vàng'),
(N'Trắng'),
(N'Xám'),
(N'Đen');
GO

CREATE TABLE kich_co(
    id_kich_co INT IDENTITY(1,1) PRIMARY KEY,
    ten_kich_co NVARCHAR(250)
);
GO

INSERT INTO kich_co (ten_kich_co)
VALUES
(N'XS'),
(N'S'),
(N'M'),
(N'L'),
(N'XL'),
(N'XXL'),
(N'XXXL');
GO

CREATE TABLE chat_lieu (
    id_chat_lieu INT IDENTITY(1,1) PRIMARY KEY,
    ten_chat_lieu NVARCHAR(250) NOT NULL,
);
GO

INSERT INTO chat_lieu (ten_chat_lieu)
VALUES
('Cotton'),
('Leather'),
('Silk'),
('Polyester'),
('Wool'),
('Denim'),
('Linen'),
('Velvet');
GO

CREATE TABLE san_pham(
    id_san_pham INT IDENTITY(1,1) PRIMARY KEY,
    ma_sp NVARCHAR(50) NOT NULL,
	anh_sp NVARCHAR(MAX),
    ten_sp NVARCHAR(250) NOT NULL,
    gia DECIMAL(10,2),
    loai NVARCHAR(250) NOT NULL,
    id_thuong_hieu INT NOT NULL,
	id_chat_lieu INT NULL,
	mo_ta NVARCHAR(MAX),
	trang_thai BIT,
	FOREIGN KEY(id_thuong_hieu) REFERENCES thuong_hieu(id_thuong_hieu),
	FOREIGN KEY(id_chat_lieu) REFERENCES chat_lieu(id_chat_lieu)
);
GO

INSERT INTO san_pham (ma_sp, ten_sp, anh_sp, gia, loai, id_thuong_hieu, mo_ta, trang_thai) 
VALUES
('SP001', N'Áo Thun Chạy Bộ Graphic Dot', N'https://media.routine.vn/1600x1200/prod/media/10F21TSSA001_DARK-GREY_1_ao-the-thao-nam-1-mekr.jpg', 150000, N'Áo Thun', 2, N'Thiết kế trẻ trung với kiểu dáng regular fit dễ mặc, dễ phối đồ. Họa tiết hiện đại, phóng khoáng cùng gam màu nam tính.', 0),
('SP002', N'Áo Thun Thể Thao Jacquard Seamless', N'https://media3.coolmate.me/cdn-cgi/image/quality=80,format=auto/uploads/January2024/thumb23CMAW.TT004.1.jpg', 150000, N'Áo Thun', 4, N'Thiết kế trẻ trung với kiểu dáng regular fit dễ mặc, dễ phối đồ. Họa tiết hiện đại, phóng khoáng cùng gam màu nam tính.', 0),
('SP003', N'Áo Thun Thể Thao Nike', N'http://supersports.com.vn/cdn/shop/files/DD8318-010-1_1200x1200.jpg?v=1682505335', 150000, N'Áo Thun', 7, N'Thiết kế trẻ trung với kiểu dáng regular fit dễ mặc, dễ phối đồ. Họa tiết hiện đại, phóng khoáng cùng gam màu nam tính.', 0),
('SP004', N'Áo Sơ Mi Premium Dobby', N'https://down-vn.img.susercontent.com/file/vn-11134207-7r98o-lrzcob3cw3a11d', 150000, N'Áo Sơ Mi', 2, N'Áo sơ mi dài tay, kiểu dáng Regular Fit dễ mặc, hợp form dáng. Màu sắc và kiểu dáng trẻ trung, kiểu dáng hiện đại, dễ phối đồ.', 0),
('SP005', N'Áo Sơ Mi Essentials Cotton', N'https://media3.coolmate.me/cdn-cgi/image/quality=80,format=auto/uploads/March2024/mceclip3_47.jpg', 150000, N'Áo Sơ Mi', 1, N'Áo sơ mi dài tay, kiểu dáng Regular Fit dễ mặc, hợp form dáng. Màu sắc và kiểu dáng trẻ trung, kiểu dáng hiện đại, dễ phối đồ.', 0),
('SP006', N'Áo Sơ Mi Premium Poplin', N'https://down-vn.img.susercontent.com/file/vn-11134207-7r98o-lwdtorngzumz30', 150000, N'Áo Sơ Mi', 9, N'Áo sơ mi dài tay, kiểu dáng Regular Fit dễ mặc, hợp form dáng. Màu sắc và kiểu dáng trẻ trung, kiểu dáng hiện đại, dễ phối đồ.', 0),
('SP007', N'Áo Tanktop Thể Thao Melange', N'https://product.hstatic.net/200000472743/product/6_6d7f55fa2a9f45c0a4f28f012e943a01_master.jpg', 150000, N'Áo Tanktop', 3, N'Áo tôn dáng người mặc. Màu sắc thanh lịch dễ phối đồ.', 0),
('SP008', N'Áo Tanktop Thể Thao Nike', N'https://media3.coolmate.me/cdn-cgi/image/quality=80,format=auto/uploads/September2023/ATT.TT.A.7.jpg', 150000, N'Áo Tanktop', 7, N'Áo tôn dáng người mặc. Màu sắc thanh lịch dễ phối đồ.', 0),
('SP009', N'Áo Chạy Bộ Advanced', N'https://media.routine.vn/1600x1200/prod/media/10F21TSSA001_DARK-GREY_1_ao-the-thao-nam-1-mekr.jpg', 150000, N'Áo Tanktop', 7, N'Áo tôn dáng người mặc. Màu sắc thanh lịch dễ phối đồ.', 0),
('SP010', N'Áo Polo Pique Cotton', N'https://cdn.vuahanghieu.com/unsafe/0x900/left/top/smart/fil…e-ph2027-wtu-mau-do-size-2-665943331e9fa-31052024102539.jpg', 150000, N'Áo Polo', 5, N'Áo Polo kiểu dáng body fit, tôn dáng người mặc. Màu sắc trung tính, dễ phối đồ.', 0),
('SP011', N'Áo Polo Excool', N'https://mcdn.coolmate.me/image/May2022/ao-polo-nam-excool-mat-me_222.jpg', 150000, N'Áo Polo', 6, N'Áo Polo kiểu dáng body fit, tôn dáng người mặc. Màu sắc trung tính, dễ phối đồ.', 0),
('SP012', N'Áo Polo Adidas', N'https://assets.adidas.com/images/h_840,f_auto,q_auto,fl_los…polo_AEROREADY_Designed_To_Move_trang_GM2154_01_laydown.jpg', 150000, N'Áo Polo', 5, N'Áo Polo kiểu dáng body fit, tôn dáng người mặc. Màu sắc trung tính, dễ phối đồ.', 0),
('SP013', N'Áo Hoodie RISING', N'https://n7media.coolmate.me/uploads/September2025/84rising-…die-oversize-84rising-logo-typography-hoodie-grey-xam-1.jpg', 150000, N'Áo Khoác', 6, N'Áo khoác bền đẹp, tạo cảm giác thoải mái cho người mặc. Form áo đẹp nam tính, kiểu dây kéo, giúp nâng cao vẻ nam tính.', 0),
('SP014', N'Áo Polo Ice Cooling', N'https://n7media.coolmate.me/uploads/December2024/ao-polo-ice-cooling-thoang-mat-den_(7).jpg', 150000, N'Áo Polo', 7, N'Áo khoác bền đẹp, tạo cảm giác thoải mái cho người mặc. Form áo đẹp nam tính, kiểu dây kéo, giúp nâng cao vẻ nam tính.', 0),
('SP015', N'Áo Khoác Thể Thao Nam', N'https://bizweb.dktcdn.net/thumb/1024x1024/100/423/517/products/1521470594aokhoacthethaonamdry.jpg?v=1622000869737', 150000, N'Áo Khoác', 7, N'Áo khoác bền đẹp, tạo cảm giác thoải mái cho người mặc. Form áo đẹp nam tính, kiểu dây kéo, giúp nâng cao vẻ nam tính.', 0)

GO
CREATE TABLE san_pham_ct(
    id_san_pham_ct INT IDENTITY(1,1) PRIMARY KEY,
    ma_spct NVARCHAR(50) NOT NULL,
    id_san_pham INT NOT NULL,
	id_mau_sac INT NOT NULL,
    id_kich_co INT NOT NULL,
    so_luong_ton INT NOT NULL,
	gia_ban DECIMAL(10,2) NOT NULL, --chỉ hiển thị là giá
	trang_thai BIT,
    FOREIGN KEY(id_san_pham) REFERENCES san_pham(id_san_pham),
	FOREIGN KEY(id_kich_co) REFERENCES kich_co(id_kich_co),
	FOREIGN KEY(id_mau_sac) REFERENCES mau_sac(id_mau_sac)
);
GO

INSERT INTO san_pham_ct (ma_spct, id_san_pham, id_mau_sac, id_kich_co, so_luong_ton, gia_ban, trang_thai)
VALUES
('SPCT001', 1, 2, 2, 100, 150000, 0),
('SPCT002', 1, 5, 6, 100, 150000, 0),
('SPCT003', 1, 3, 3, 100, 150000, 0),
('SPCT004', 2, 1, 5, 100, 150000, 0),
('SPCT005', 2, 7, 5, 100, 150000, 0),
('SPCT006', 2, 6, 5, 100, 150000, 0),
('SPCT007', 3, 2, 5, 100, 150000, 0),
('SPCT008', 3, 2, 5, 100, 150000, 0),
('SPCT009', 3, 1, 5, 100, 150000, 0),
('SPCT010', 4, 4, 5, 100, 150000, 0),
('SPCT011', 4, 6, 5, 100, 150000, 0),
('SPCT012', 4, 5, 5, 100, 150000, 0),
('SPCT013', 5, 3, 5, 100, 150000, 0),
('SPCT014', 5, 1, 5, 100, 150000, 0),
('SPCT015', 5, 6, 5, 100, 150000, 0),
('SPCT016', 6, 2, 5, 100, 150000, 0),
('SPCT017', 6, 3, 5, 100, 150000, 0),
('SPCT018', 6, 1, 5, 100, 150000, 0),
('SPCT019', 7, 2, 5, 100, 150000, 0),
('SPCT020', 7, 4, 5, 100, 150000, 0),
('SPCT021', 7, 1, 5, 100, 150000, 0),
('SPCT022', 8, 6, 5, 100, 150000, 0),
('SPCT023', 8, 3, 5, 100, 150000, 0),
('SPCT024', 8, 5, 5, 100, 150000, 0);
GO

ALTER TABLE san_pham_ct ADD anh_chinh VARCHAR(MAX);

CREATE TABLE khach_hang(
    id_khach_hang INT IDENTITY(1,1) PRIMARY KEY,
    ma_kh NVARCHAR(50),
    ten_kh NVARCHAR(255),
    ngay_sinh DATE,
    gioi_tinh NVARCHAR(10),
    sdt NVARCHAR(20),
    dia_chi NVARCHAR(255),
    email NVARCHAR(50),
	mat_khau NVARCHAR(50),
	anh_dai_dien NVARCHAR(MAX),
    trang_thai BIT
);
GO


INSERT INTO khach_hang (ma_kh, ten_kh, ngay_sinh, gioi_tinh, sdt, dia_chi, email, mat_khau, anh_dai_dien, trang_thai)
VALUES 
('KH001', N'Nguyễn Phi Hùng', '2005-05-08', N'Nam', '0123456789', N'Hà Nội', 'hungpn@gmail.com', '123456', N'1003.jpg', 0),
('KH002', N'Trần Văn Minh', '2002-11-12', N'Nam', '0987654321', N'Hà Nội', 'minhtv@gmail.com', '123456', N'1003.jpg', 1),
('KH003', N'Phạm Thị Lan', '2000-03-22', N'Nữ', '0981122334', N'Hà Nội', 'lanpt@gmail.com', '112233', N'1003.jpg', 1),
('KH004', N'Lê Anh Tuấn', '1998-07-15', N'Nam', '0974455667', N'Hải Phòng', 'tuanla@gmail.com', '334455', N'1003.jpg', 1),
('KH005', N'Nguyễn Thị Hoa', '2001-09-09', N'Nữ', '0912233445', N'Hà Nội', 'hoant@gmail.com', '556677', N'1003.jpg', 1),
('KH006', N'Bùi Văn Phong', '1999-06-30', N'Nam', '0933344556', N'Hà Nội', 'phongbv@gmail.com', '778899', N'1003.jpg', 1),
('KH007', N'Vũ Thị Hồng', '2003-04-18', N'Nữ', '0909988776', N'Hà Nội', 'hongvt@gmail.com', '998877', N'1003.jpg', 1),
('KH008', N'Trương Công Bình', '1997-12-25', N'Nam', '0916677889', N'Hà Nội', 'binhtc@gmail.com', '123456', N'1003.jpg', 1),
('KH009', N'Tạ Thị Thanh', '2002-08-22', N'Nữ', '0945566778', N'Hà Nội', 'thanhtt@gmail.com', '147258', N'1003.jpg', 1),
('KH010', N'Nguyễn Văn Khoa', '2001-02-14', N'Nam', '0956677889', N'Hà Nội', 'khoanv@gmail.com', '123456', N'1003.jpg', 1),
('KH011', N'Lê Thị Nhung', '1999-06-19', N'Nữ', '0935566777', N'Nam Định', 'nhunglt@gmail.com', '123456', N'1003.jpg', 1),
('KH012', N'Phan Văn Khải', '2003-11-07', N'Nam', '0921122334', N'Hà Nội', 'khaipv@gmail.com', '123456', N'1003.jpg', 1),
('KH013', N'Hoàng Văn Quân', '1995-03-21', N'Nam', '0911122335', N'Hà Nội', 'quanhv@gmail.com', '123456', N'1003.jpg', 1),
('KH014', N'Trần Phan Thành', '2006-06-04', N'Nam', '0973856292', N'Hà Nội', 'thanhp@gmail.com', '123456', N'1003.jpg', 0),
('KH015', N'Nguyễn Ngọc Linh', '2005-03-15', N'Nữ', '0966006883', N'Hà Nội', 'linhnn@gmail.com', '123456', N'1003.jpg', 0),
('KH016', N'Nguyễn Đạo Minh', '2004-05-24', N'Nam', '0953242554', N'Hà Nội', 'minhnd@gmail.com', '123456', N'1003.jpg', 0),
('KH017', N'Nguyễn Minh Sang', '2006-04-16', N'Nam', '0978638573', N'Hà Nội', 'sangnm@gmail.com', '123456', N'1003.jpg', 0),
('KH018', N'Nguyễn Tiến Đạt', '2004-07-04', N'Nam', '0997937598', N'Hà Nội', 'datnt@gmail.com', '123456', N'1003.jpg', 0),
('KH019', N'Khách lẻ', '', '','', '', '', '', '', 0),
('KH020', N'Trần Phan Thành', '2006-06-04', N'Nam', '0568974466', N'Hà Nội', 'thanhp@gmail.com', '123456', N'1003.jpg', 0),
('KH021', N'Nguyễn Ngọc Linh', '2005-03-15', N'Nữ', '0966006883', N'Hà Nội', 'linhnn@gmail.com', '123456', N'1003.jpg', 0),
('KH022', N'Nguyễn Đạo Minh', '2004-05-24', N'Nam', '0953242554', N'Hà Nội', 'minhnd@gmail.com', '123456', N'1003.jpg', 0),
('KH023', N'Nguyễn Minh Sang', '2006-04-16', N'Nam', '0978638573', N'Hà Nội', 'sangnm@gmail.com', '123456', N'1003.jpg', 0),
('KH024', N'Nguyễn Tiến Đạt', '2004-07-04', N'Nam', '0997937598', N'Hà Nội', 'datnt@gmail.com', '123456', N'1003.jpg', 0);
GO

CREATE TABLE nhan_vien(
    id_nhan_vien INT IDENTITY(1,1) PRIMARY KEY,
    ma_nv NVARCHAR(50) NOT NULL,
    ten_nv NVARCHAR(255) NOT NULL,
    ngay_sinh DATE NOT NULL,
    gioi_tinh NVARCHAR(10) NOT NULL,
    sdt NVARCHAR(20) NOT NULL,
    dia_chi NVARCHAR(255) NOT NULL,
	email NVARCHAR(50),
	mat_khau NVARCHAR(50),
	anh_dai_dien NVARCHAR(MAX),
	chuc_vu NVARCHAR(50) NOT NULL,
    trang_thai BIT NOT NULL
);
GO


INSERT INTO nhan_vien (ma_nv, ten_nv, ngay_sinh, gioi_tinh, sdt, dia_chi, email, mat_khau, anh_dai_dien, chuc_vu, trang_thai)
VALUES
('NV001', N'Nguyễn Tùng Lâm', '2004-01-01', N'Nam', '0971135591', N'Hà Nội', 'lamntph36293@fpt.edu.vn', '123456', N'1003.jpg', N'Nhân viên', 0),
('NV002', N'Trần Đức Long', '2004-01-01', N'Nam', '0966006883', N'Hà Nội', 'longtd37031@fpt.edu.vn', '123456', N'1003.jpg', N'Nhân viên', 1),
('NV003', N'Nguyễn Mạnh Hùng', '2004-01-01', N'Nam', '0332017755', N'Hà Nội', 'hungnmph38702@fpt.edu.vn', '123456', N'1003.jpg', N'Nhân viên', 1),
('NV004', N'Tạ Minh Kha', '2004-11-23', N'Nam', '0972629593', N'Hà Nội', 'khatmph37131@fpt.edu.vn', '123456', N'1003.jpg', N'Quản lí', 0);
GO

--SELECT * FROM khach_hang WHERE sdt LIKE '%0123456789%';


CREATE TABLE thanh_toan(
    id_thanh_toan INT IDENTITY(1,1) PRIMARY KEY,
    loai NVARCHAR(50)
);
GO

INSERT INTO thanh_toan (loai)
VALUES
(N'Đã thanh toán'),
(N'Chưa thanh toán');
GO

CREATE TABLE trang_thai_don_hang(
    id_trang_thai_don_hang INT IDENTITY(1,1) PRIMARY KEY,
    loaitt NVARCHAR(50)
);
GO

INSERT INTO trang_thai_don_hang (loaitt)
VALUES
(N'Chờ xác nhận'),
(N'Đã xác nhận'),
(N'Đang giao hàng'),
(N'Đã giao hàng'),
(N'Thành công'),
(N'Hủy đơn hàng');
GO


CREATE TABLE voucher(
    id_voucher INT IDENTITY(1,1) PRIMARY KEY,
    ma NVARCHAR(50) NOT NULL,
    ten NVARCHAR(255) NOT NULL,
    ngay_bat_dau DATE NOT NULL,
    ngay_ket_thuc DATE NOT NULL,
    gia_tri DECIMAL(10,2) NOT NULL,
	dieu_kien_ap_dung INT NOT NULL,
    trang_thai tinyint,
	so_luong INT
);
GO

INSERT INTO voucher (ma, ten, ngay_bat_dau, ngay_ket_thuc, gia_tri, dieu_kien_ap_dung, trang_thai, so_luong)
VALUES
('VC001', N'Giảm giá 50K', '2024-10-10', '2025-05-10', 50000, 500000, 0, 100),
('VC002', N'Giảm giá 25K', '2024-10-10', '2025-01-10', 25000, 200000, 0, 99),
('VC003', N'Giảm giá 20K', '2024-10-10', '2025-01-10', 20000, 150000, 1, 100);
GO

CREATE TABLE loai_hoa_don(
    id_loai_hoa_don INT IDENTITY(1,1) PRIMARY KEY,
    loai NVARCHAR(50)
);
GO

INSERT INTO loai_hoa_don(loai)
VALUES
(N'Tại quầy'),
(N'Trực tuyến');
GO



	CREATE TABLE hoa_don(
		id_hoa_don INT IDENTITY(1,1) PRIMARY KEY,
		ma_hd NVARCHAR(50) NOT NULL,
		id_khach_hang INT,
		id_nhan_vien INT ,
		id_thanh_toan INT,--đã sửa thành trạng thái thanh toán
		--1 chưa thanh toán
		--2 đã thanh toán
		ten_nguoi_nhan NVARCHAR(MAX),
		--chỉ dùng cho bán hàng trực tuyến khách không đăng nhập
		id_loai_hoa_don INT, --tại quầy/trực tuyến
		id_voucher INT,
		tong_tien DECIMAL(10,2),
		ngay_tao DATE NOT NULL,
		thanh_pho nvarchar(250),
		diachi NVARCHAR(250),
		phi_van_chuyen INT,
		email NVARCHAR(50),
		sdt VARCHAR(20) ,
		so_tien_giam_gia INT,
		id_trang_thai_don_hang INT,
		trang_thai BIT NOT NULL,
		ghi_chu NVARCHAR(500), -- ✅ thêm ghi chú
		
		FOREIGN KEY(id_khach_hang) REFERENCES khach_hang(id_khach_hang),
		FOREIGN KEY(id_nhan_vien) REFERENCES nhan_vien(id_nhan_vien),
		FOREIGN KEY(id_thanh_toan) REFERENCES thanh_toan(id_thanh_toan),
		FOREIGN KEY(id_loai_hoa_don) REFERENCES loai_hoa_don(id_loai_hoa_don),
		FOREIGN KEY(id_voucher) REFERENCES voucher(id_voucher),
		FOREIGN KEY(id_trang_thai_don_hang) REFERENCES trang_thai_don_hang(id_trang_thai_don_hang)
	);
GO

CREATE TABLE hoa_don_ct(
    id_hoa_don_ct INT IDENTITY(1,1) PRIMARY KEY,
    ma_hdct NVARCHAR(50) NOT NULL,
    id_san_pham_ct INT NOT NULL,
    id_hoa_don INT NOT NULL,
    soluong INT,
    don_gia DECIMAL(10,2),
    thanh_tien DECIMAL(10,2),
    trang_thai BIT,
    FOREIGN KEY(id_san_pham_ct) REFERENCES san_pham_ct(id_san_pham_ct),
    FOREIGN KEY(id_hoa_don) REFERENCES hoa_don(id_hoa_don)
);
GO
	
CREATE TABLE danh_gia (
    id_danh_gia INT IDENTITY(1,1) PRIMARY KEY,
	id_san_pham INT NOT NULL,
    id_khach_hang INT NOT NULL,
    so_sao TINYINT CHECK (so_sao BETWEEN 1 AND 5),
    noi_dung TEXT,
	ngay_tao DATETIME,
	FOREIGN KEY(id_san_pham) REFERENCES san_pham(id_san_pham),
	FOREIGN KEY(id_khach_hang) REFERENCES khach_hang(id_khach_hang),
);
GO
select * from danh_gia

CREATE TABLE gio_hang(
    id_gio_hang INT IDENTITY(1,1) PRIMARY KEY,
    ma_gh NVARCHAR(50) NULL,
    id_khach_hang INT NULL,
    id_san_pham_ct INT NULL,
	so_luong INT,
	nguoi_nhan NVARCHAR(50) NULL,
	sdt_gh VARCHAR(20) NULL,
	email_gh NVARCHAR(50),
	noi_nhan NVARCHAR(250) NULL,
	FOREIGN KEY(id_khach_hang) REFERENCES khach_hang(id_khach_hang),
	FOREIGN KEY(id_san_pham_ct) REFERENCES san_pham_ct(id_san_pham_ct)
);
GO

CREATE TABLE QRCode (
    id NVARCHAR(255) PRIMARY KEY,
    qrImage NVARCHAR(MAX)
);
select * from QRCode