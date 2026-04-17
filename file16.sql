USE QuanLyThuVienUTC;
SELECT * FROM NHAXUATBAN;
-- 1.1 Độc giả đang hoạt động
SELECT * 
FROM DOCGIA
WHERE TrangThai = 'HoatDong';

-- 1.2 Sách xuất bản sau năm 2020
SELECT TieuDe, NamXuatBan
FROM DAUSACH
WHERE NamXuatBan > 2020;
-- 2.1 Lấy tên sách và nhà xuất bản
SELECT d.TieuDe, n.TenNXB
FROM DAUSACH d
JOIN NHAXUATBAN n ON d.MaNXB = n.MaNXB;

-- 2.2 Lấy tên độc giả và nhân viên cho mượn
SELECT dg.HoTen, nv.TenNV
FROM MUON m
JOIN DOCGIA dg ON m.MaDocGia = dg.MaDocGia
JOIN NHANVIEN nv ON m.NVChoMuon = nv.MaNV;
-- 3.1 Đếm số sách theo NXB
SELECT MaNXB, COUNT(*) AS SoSach
FROM DAUSACH
GROUP BY MaNXB;

-- 3.2 Đếm số lượt mượn theo độc giả
SELECT MaDocGia, COUNT(*) AS SoLanMuon
FROM MUON
GROUP BY MaDocGia;
-- 4.1 Độc giả mượn hơn 1 lần
SELECT MaDocGia, COUNT(*) AS SoLanMuon
FROM MUON
GROUP BY MaDocGia
HAVING COUNT(*) > 1;

-- 4.2 Sách có hơn 1 bản sao
SELECT MaDauSach, COUNT(*) AS SoBan
FROM BAN_SAO_SACH
GROUP BY MaDauSach
HAVING COUNT(*) > 1;
-- 5.1 Top sách được mượn nhiều
SELECT d.TieuDe, COUNT(*) AS SoLanMuon
FROM CHI_TIET_MUON ct
JOIN BAN_SAO_SACH bs ON ct.MaBanSao = bs.MaBanSao
JOIN DAUSACH d ON bs.MaDauSach = d.MaDauSach
GROUP BY d.TieuDe
HAVING COUNT(*) > 0
ORDER BY SoLanMuon DESC;

-- 5.2 Độc giả mượn nhiều nhất
SELECT dg.HoTen, COUNT(*) AS SoLanMuon
FROM MUON m
JOIN DOCGIA dg ON m.MaDocGia = dg.MaDocGia
GROUP BY dg.HoTen
ORDER BY SoLanMuon DESC;
-- 6.1 Độc giả mượn nhiều nhất
SELECT dg.HoTen
FROM DOCGIA dg
JOIN MUON m ON dg.MaDocGia = m.MaDocGia
GROUP BY dg.HoTen
HAVING COUNT(*) = (
    SELECT MAX(SoLan)
    FROM (
        SELECT COUNT(*) AS SoLan
        FROM MUON
        GROUP BY MaDocGia
    ) AS temp
);

-- 6.2 Sách có nhiều bản sao nhất
SELECT MaDauSach
FROM BAN_SAO_SACH
GROUP BY MaDauSach
HAVING COUNT(*) = (
    SELECT MAX(SoLuong)
    FROM (
        SELECT COUNT(*) AS SoLuong
        FROM BAN_SAO_SACH
        GROUP BY MaDauSach
    ) AS temp
);
-- 7.1 Thêm độc giả nếu chưa tồn tại
INSERT INTO DOCGIA (MaTheTV, HoTen)
SELECT 'TV999', 'Test User'
WHERE NOT EXISTS (
    SELECT 1 FROM DOCGIA WHERE MaTheTV = 'TV999'
);

-- 7.2 Thêm mượn nếu tồn tại độc giả
INSERT INTO MUON (MaDocGia, NVChoMuon, ThoiGianMuon, HanTra)
SELECT 1, 1, NOW(), DATE_ADD(NOW(), INTERVAL 7 DAY)
WHERE EXISTS (
    SELECT 1 FROM DOCGIA WHERE MaDocGia = 1
);
-- 8.1 Cập nhật trạng thái độc giả
UPDATE DOCGIA
SET TrangThai = 'Khoa'
WHERE SDT IS NULL AND MaDocGia > 0;

-- 8.2 Tăng số lượng sách
UPDATE DAUSACH
SET TongSoLuong = TongSoLuong + 5
WHERE NamXuatBan < 2015;
-- 9.1 Xóa độc giả không hoạt động
DELETE FROM DOCGIA
WHERE TrangThai = 'Khoa';

-- 9.2 Xóa chi tiết mượn đã trả
DELETE FROM CHI_TIET_MUON
WHERE TrangThai = 'DaTra';