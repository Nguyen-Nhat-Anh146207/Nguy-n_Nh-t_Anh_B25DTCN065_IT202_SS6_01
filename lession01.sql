/*
Mệnh đề WHERE dùng để lọc dữ liệu trước khi gộp nhóm, còn muốn lọc dựa trên kết quả của hàm gộp (như SUM, AVG, COUNT), bạn buộc phải dùng HAVING.
Giải pháp: Vá lỗi bằng HAVING
Để cung cấp đúng dữ liệu cho biểu đồ Dashboard, chúng ta cần chuyển điều kiện lọc doanh thu xuống sau bước gộp nhóm.
*/
CREATE DATABASE lession_1;
USE lession_1;

CREATE TABLE Bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    city VARCHAR(100),
    status VARCHAR(20),
    total_price DECIMAL(12,0)
);

INSERT INTO Bookings (city, status, total_price) VALUES
('Đà Nẵng','COMPLETED',5000000),
('Đà Nẵng','COMPLETED',4500000),
('Đà Nẵng','COMPLETED',4000000),
('Đà Nẵng','COMPLETED',5500000),
('Đà Nẵng','COMPLETED',6000000),
('Đà Nẵng','FAILED',3000000),
('Đà Nẵng','CANCELLED',2000000);

INSERT INTO Bookings (city, status, total_price) VALUES
('Nha Trang','COMPLETED',3000000),
('Nha Trang','COMPLETED',3200000),
('Nha Trang','COMPLETED',2800000),
('Nha Trang','COMPLETED',3500000),
('Nha Trang','FAILED',2000000);

SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;

