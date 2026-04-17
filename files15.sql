CREATE DATABASE QuanLyThuVienUTC;
USE QuanLyThuVienUTC;
-- Độc giả 
CREATE TABLE DOCGIA (
    MaDocGia INT PRIMARY KEY AUTO_INCREMENT,
    MaTheTV VARCHAR(20),
    HoTen VARCHAR(100),
    Email VARCHAR(100),
    SDT VARCHAR(15),
    NgaySinh DATE,
    DiaChi VARCHAR(255),
    TrangThai VARCHAR(50)
);
-- nhân viên 
CREATE TABLE NHANVIEN (
    MaNV INT PRIMARY KEY AUTO_INCREMENT,
    TenNV VARCHAR(100),
    VaiTro VARCHAR(50)
);
-- Nhà xuất bản
CREATE TABLE NHAXUATBAN (
    MaNXB INT PRIMARY KEY AUTO_INCREMENT,
    TenNXB VARCHAR(150)
);
-- Thể loại 
CREATE TABLE THELOAI (
    MaTheLoai INT PRIMARY KEY AUTO_INCREMENT,
    TenTheLoai VARCHAR(100)
);
-- Tác giả
CREATE TABLE TACGIA (
    MaTacGia INT PRIMARY KEY AUTO_INCREMENT,
    HoTen VARCHAR(100)
);
-- Đầu sách 
CREATE TABLE DAUSACH (
    MaDauSach INT PRIMARY KEY AUTO_INCREMENT,
    MaNXB INT,
    TieuDe VARCHAR(255),
    NamXuatBan INT,
    TongSoLuong INT,
    FOREIGN KEY (MaNXB) REFERENCES NHAXUATBAN(MaNXB)
);
-- Thể loại sách
CREATE TABLE SACH_THELOAI (
    MaDauSach INT,
    MaTheLoai INT,
    PRIMARY KEY (MaDauSach, MaTheLoai),
    FOREIGN KEY (MaDauSach) REFERENCES DAUSACH(MaDauSach),
    FOREIGN KEY (MaTheLoai) REFERENCES THELOAI(MaTheLoai)
);
-- Tác giả sách
CREATE TABLE SACH_TG (
    MaDauSach INT,
    MaTacGia INT,
    PRIMARY KEY (MaDauSach, MaTacGia),
    FOREIGN KEY (MaDauSach) REFERENCES DAUSACH(MaDauSach),
    FOREIGN KEY (MaTacGia) REFERENCES TACGIA(MaTacGia)
);
-- Bản sao sách
CREATE TABLE BAN_SAO_SACH (
    MaBanSao INT PRIMARY KEY AUTO_INCREMENT,
    MaDauSach INT,
    TTVatLy VARCHAR(50),
    FOREIGN KEY (MaDauSach) REFERENCES DAUSACH(MaDauSach)
);
-- Mượn sách 
CREATE TABLE MUON (
    MaPhieu INT PRIMARY KEY AUTO_INCREMENT,
    MaDocGia INT,
    NVChoMuon INT,
    ThoiGianMuon DATETIME,
    HanTra DATETIME,
    FOREIGN KEY (MaDocGia) REFERENCES DOCGIA(MaDocGia),
    FOREIGN KEY (NVChoMuon) REFERENCES NHANVIEN(MaNV)
);
-- Chi tiết mượn sách 
CREATE TABLE CHI_TIET_MUON (
    MaBanSao INT,
    MaPhieu INT,
    NVNhanTra INT,
    NgayTra DATETIME,
    TrangThai VARCHAR(50),
    PRIMARY KEY (MaBanSao, MaPhieu),
    FOREIGN KEY (MaBanSao) REFERENCES BAN_SAO_SACH(MaBanSao),
    FOREIGN KEY (MaPhieu) REFERENCES MUON(MaPhieu),
    FOREIGN KEY (NVNhanTra) REFERENCES NHANVIEN(MaNV)
);
-- Chèn dữ liệu vào bảng nhà xuất bản 
INSERT INTO NHAXUATBAN (TenNXB) VALUES
('NXB Tre'),('NXB Kim Dong'),('NXB Lao Dong'),('NXB Giao Duc'),
('NXB Thanh Nien'),('NXB Phu Nu'),('NXB Tong Hop'),
('NXB Van Hoc'),('NXB Khoa Hoc'),('NXB Thong Tin'),
('NXB Dai Hoc'),('NXB Y Hoc'),('NXB Xay Dung'),
('NXB Cong Thuong'),('NXB Nong Nghiep');
-- Chèn dữ liệu bào bảng thể loại 
INSERT INTO THELOAI (TenTheLoai) VALUES
('Khoa hoc'),('Tieu thuyet'),('Truyen ngan'),('Ky nang song'),
('CNTT'),('Kinh te'),('Tam ly'),('Lich su'),
('Dia ly'),('Giao duc'),('Thieu nhi'),
('Truyen tranh'),('Van hoc'),('Y hoc'),('Ngoai ngu');
-- Chèn dữ liệu vào bảng tác giả 
INSERT INTO TACGIA (HoTen) VALUES
('Nguyen Nhat Anh'),('To Hoai'),('Nam Cao'),
('Nguyen Du'),('Xuan Dieu'),('Huy Can'),
('Paulo Coelho'),('Haruki Murakami'),
('J.K. Rowling'),('Dan Brown'),
('Stephen King'),('Dale Carnegie'),
('Robin Sharma'),('Malcolm Gladwell'),
('Adam Khoo');
-- Chèn dữ liệu vào bảng nhân viên 
INSERT INTO NHANVIEN (TenNV, VaiTro) VALUES
('Le Van NV1', 'ThuThu'),('Pham Van NV2', 'QuanLy'),
('Nguyen Van NV3', 'ThuThu'),('Tran Van NV4', 'ThuThu'),
('Hoang Van NV5', 'QuanLy'),('Vu Van NV6', 'ThuThu'),
('Dang Van NV7', 'ThuThu'),('Bui Van NV8', 'QuanLy'),
('Do Van NV9', 'ThuThu'),('Ngo Van NV10', 'ThuThu'),
('Ly Van NV11', 'QuanLy'),('Mai Van NV12', 'ThuThu'),
('Trinh Van NV13', 'ThuThu'),('Phan Van NV14', 'QuanLy'),
('Dinh Van NV15', 'ThuThu');
-- Chèn dữ liệu vào bảng độc giả 
INSERT INTO DOCGIA (MaTheTV, HoTen, Email, SDT, NgaySinh, DiaChi, TrangThai) VALUES
('TV001','Nguyen Van A','a@gmail.com','0900000001','2000-01-01','HCM','HoatDong'),
('TV002','Tran Thi B','b@gmail.com','0900000002','2000-01-02','HN','HoatDong'),
('TV003','Le Van C','c@gmail.com','0900000003','2000-01-03','DN','HoatDong'),
('TV004','Pham Van D','d@gmail.com','0900000004','2000-01-04','CT','HoatDong'),
('TV005','Hoang Van E','e@gmail.com','0900000005','2000-01-05','HP','HoatDong'),
('TV006','Vu Van F','f@gmail.com','0900000006','2000-01-06','ND','HoatDong'),
('TV007','Dang Van G','g@gmail.com','0900000007','2000-01-07','QN','HoatDong'),
('TV008','Bui Van H','h@gmail.com','0900000008','2000-01-08','Hue','HoatDong'),
('TV009','Do Van I','i@gmail.com','0900000009','2000-01-09','HCM','HoatDong'),
('TV010','Ngo Van K','k@gmail.com','0900000010','2000-01-10','HN','HoatDong'),
('TV011','Ly Van L','l@gmail.com','0900000011','2000-01-11','DN','HoatDong'),
('TV012','Mai Van M','m@gmail.com','0900000012','2000-01-12','CT','HoatDong'),
('TV013','Tran Van N','n@gmail.com','0900000013','2000-01-13','HP','HoatDong'),
('TV014','Le Van O','o@gmail.com','0900000014','2000-01-14','ND','HoatDong'),
('TV015','Pham Van P','p@gmail.com','0900000015','2000-01-15','QN','HoatDong');
-- Chèn dữ liệu vào bảng đầu sách 
INSERT INTO DAUSACH (MaNXB, TieuDe, NamXuatBan, TongSoLuong) VALUES
(1,'Sach 1',2010,10),(2,'Sach 2',2011,8),(3,'Sach 3',2012,12),
(4,'Sach 4',2013,9),(5,'Sach 5',2014,7),(6,'Sach 6',2015,6),
(7,'Sach 7',2016,5),(8,'Sach 8',2017,10),(9,'Sach 9',2018,11),
(10,'Sach 10',2019,13),(11,'Sach 11',2020,8),(12,'Sach 12',2021,6),
(13,'Sach 13',2022,9),(14,'Sach 14',2023,7),(15,'Sach 15',2024,10);
-- Chèn dữ liệu vào bảng sách trung gian 
INSERT INTO SACH_TG VALUES
(1,1),(2,2),(3,3),(4,4),(5,5),
(6,6),(7,7),(8,8),(9,9),(10,10),
(11,11),(12,12),(13,13),(14,14),(15,15);
-- Chèn dữ liệu vào bảng lưu thông tin các thể loại 
INSERT INTO SACH_THELOAI VALUES
(1,1),(2,2),(3,3),(4,4),(5,5),
(6,6),(7,7),(8,8),(9,9),(10,10),
(11,11),(12,12),(13,13),(14,14),(15,15);
-- Chèn dữ liệu vào bảng bản sao sách 
INSERT INTO BAN_SAO_SACH (MaDauSach, TTVatLy) VALUES
(1,'Tot'),(2,'Tot'),(3,'Tot'),(4,'Tot'),(5,'Tot'),
(6,'Tot'),(7,'Tot'),(8,'Tot'),(9,'Tot'),(10,'Tot'),
(11,'Tot'),(12,'Tot'),(13,'Tot'),(14,'Tot'),(15,'Tot');
-- Chèn dữ liệu vào bảng mượn 
INSERT INTO MUON (MaDocGia, NVChoMuon, ThoiGianMuon, HanTra) VALUES
(1,1,NOW(),DATE_ADD(NOW(),INTERVAL 7 DAY)),
(2,2,NOW(),DATE_ADD(NOW(),INTERVAL 7 DAY)),
(3,3,NOW(),DATE_ADD(NOW(),INTERVAL 7 DAY)),
(4,4,NOW(),DATE_ADD(NOW(),INTERVAL 7 DAY)),
(5,5,NOW(),DATE_ADD(NOW(),INTERVAL 7 DAY)),
(6,6,NOW(),DATE_ADD(NOW(),INTERVAL 7 DAY)),
(7,7,NOW(),DATE_ADD(NOW(),INTERVAL 7 DAY)),
(8,8,NOW(),DATE_ADD(NOW(),INTERVAL 7 DAY)),
(9,9,NOW(),DATE_ADD(NOW(),INTERVAL 7 DAY)),
(10,10,NOW(),DATE_ADD(NOW(),INTERVAL 7 DAY)),
(11,11,NOW(),DATE_ADD(NOW(),INTERVAL 7 DAY)),
(12,12,NOW(),DATE_ADD(NOW(),INTERVAL 7 DAY)),
(13,13,NOW(),DATE_ADD(NOW(),INTERVAL 7 DAY)),
(14,14,NOW(),DATE_ADD(NOW(),INTERVAL 7 DAY)),
(15,15,NOW(),DATE_ADD(NOW(),INTERVAL 7 DAY));
-- Chèn dữ liệu vào bảng chi tiết mượn
INSERT INTO CHI_TIET_MUON (MaBanSao, MaPhieu, NVNhanTra, NgayTra, TrangThai) VALUES
(1,1,NULL,NULL,'DangMuon'),
(2,2,NULL,NULL,'DangMuon'),
(3,3,1,NOW(),'DaTra'),
(4,4,NULL,NULL,'DangMuon'),
(5,5,2,NOW(),'DaTra'),
(6,6,NULL,NULL,'DangMuon'),
(7,7,NULL,NULL,'DangMuon'),
(8,8,3,NOW(),'DaTra'),
(9,9,NULL,NULL,'DangMuon'),
(10,10,NULL,NULL,'DangMuon'),
(11,11,NULL,NULL,'DangMuon'),
(12,12,4,NOW(),'DaTra'),
(13,13,NULL,NULL,'DangMuon'),
(14,14,NULL,NULL,'DangMuon'),
(15,15,5,NOW(),'DaTra');