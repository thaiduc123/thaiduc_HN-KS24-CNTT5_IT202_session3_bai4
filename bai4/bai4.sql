USE session3_btvn;
CREATE TABLE orders (
    orderID INT PRIMARY KEY AUTO_INCREMENT,
    customerName VARCHAR(100),
    orderDate datetime,
    total_amount decimal(10,2),
    status varchar(20),
    is_deleted tinyint(1) default 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO orders (customerName, orderDate, total_amount, status) VALUES
('Nguyễn Văn A', '2023-01-10', 500000, 'Completed'),
('Khách hàng vãng lai', '2023-02-15', 1200000, 'Canceled'), 
('Trần Thị B', '2023-05-20', 300000, 'Canceled'), 
('Lê Văn C', '2024-01-05', 850000, 'Completed');
SELECT * FROM orders WHERE Status = 'Completed';
/*
Giải pháp 1: Hard Delete (xóa thật)
ưu điểm:+ giảm dung lượng nhiều 
		+ đơn giản hơn, nhanh
nhược điểm:+ mất hết dữ liệu, không khôi phục lại được, rủi ro cao

Giải pháp 2: Soft Delete
ưu điểm:+ vẫn giữ được giữ liệu
		+ an toàn
        + dễ khôi phục
nhược điểm: + không giảm được dung lượng
			+ phức tạp hơn
            
chọn soft delete, hợp yêu cầu bài toán
*/
UPDATE orders
SET is_deleted = 1
WHERE status = 'Canceled';

SELECT * FROM orders
WHERE is_deleted = 0;
