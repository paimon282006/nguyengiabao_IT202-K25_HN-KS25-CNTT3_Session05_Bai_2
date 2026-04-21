CREATE DATABASE db_bai2;
USE db_bai2;

CREATE TABLE Restaurants (
    restaurant_name VARCHAR(255),
    created_at TIMESTAMP
);

INSERT INTO Restaurants (restaurant_name, created_at) VALUES 
('Quán A', '2026-04-21 08:00:00'),
('Quán B', '2026-04-20 15:00:00'),
('Quán C', '2025-01-01 10:00:00'),
('Quán D', '2026-04-21 07:00:00'),
('Quán E', '2026-04-19 09:00:00'),
('Quán F', '2026-04-21 08:30:00');

-- Phân tích: Sử dụng LIMIT mà không có ORDER BY sẽ khiến kết quả không xác định.
-- SQL sẽ lấy 5 bản ghi bất kỳ mà nó quét thấy trước trên đĩa, không đảm bảo tính mới nhất.

SELECT restaurant_name, created_at
FROM Restaurants
ORDER BY created_at DESC
LIMIT 5;