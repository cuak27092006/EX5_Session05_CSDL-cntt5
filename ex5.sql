/*
 Giải pháp kiến trúc
Sử dụng CASE WHEN trong SELECT
 để rẽ nhánh logic trực tiếp trong SQL và tạo cột mới Xep_Hang
*/
USE sesion05;
CREATE TABLE Customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    total_orders INT
);

INSERT INTO Customers (customer_name, total_orders) VALUES
('An', 600),
('Bình', 250),
('Cường', 80),
('Dũng', NULL);

SELECT 
    customer_name,
    CASE
        WHEN total_orders IS NULL THEN 'Chưa phân loại'
        WHEN total_orders > 500 THEN 'Kim Cương'
        WHEN total_orders >= 100 THEN 'Vàng'
        ELSE 'Bạc'
    END AS Xep_Hang
FROM Customers;