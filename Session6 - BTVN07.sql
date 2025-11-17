-- Sắp xếp Sách theo Năm Xuất Bản (Mới nhất -> Cũ nhất)
SELECT *
FROM Sach
ORDER BY NamXuatBan DESC;
-- Sắp xếp Độc giả theo Tên (A-Z)
SELECT *
FROM DocGia
ORDER BY TenDocGia;
-- Tạo bảng PhieuMuon
-- Ngày trả >= ngày mượn
CREATE TABLE PhieuMuon (
    MaPhieuMuon INT PRIMARY KEY AUTO_INCREMENT,
    NgayMuon DATE,
    NgayTra DATE NULL,
    MaDocGia INT,
    MaSach INT NOT NULL,
    FOREIGN KEY (MaDocGia) REFERENCES DocGia(MaDocGia),
	FOREIGN KEY (MaSach) REFERENCES Sach(MaSach)
);
    
