CREATE TABLE BOOK (
    MaSach CHAR(5) PRIMARY KEY, -- Khóa chính, chuỗi cố định
    TenSach VARCHAR(200) NOT NULL, -- Không được để trống
    SoLuong INT NOT NULL CHECK (SoLuong >= 0), -- Số lượng không âm
    GiaThue DECIMAL(10, 2) DEFAULT 5000.00 -- Mặc định 5000
);
ALTER TABLE BOOK 
ADD COLUMN NgayNhap DATE;
CREATE TABLE BORROW_BOOKS (
    MaMuon INT PRIMARY KEY,
    MaSach CHAR(5) NOT NULL, -- Phải cùng kiểu dữ liệu với khóa chính bảng BOOK
    NgayMuon DATE DEFAULT (CURRENT_DATE), -- Lấy ngày hiện tại
    
    -- Thiết lập mối quan hệ
    CONSTRAINT fk_book_borrow 
        FOREIGN KEY (MaSach) 
        REFERENCES BOOK(MaSach)
        ON DELETE RESTRICT -- Ngăn không cho xóa sách nếu đang có lịch sử mượn
        ON UPDATE CASCADE  -- Tự động cập nhật nếu mã sách thay đổi
);