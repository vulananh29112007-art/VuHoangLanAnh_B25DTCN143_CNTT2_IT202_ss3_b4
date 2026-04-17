CREATE DATABASE OLD_ORDERS;
USE OLD_ORDERS;

-- 1. Cấu trúc bảng đơn hàng hiện tại
CREATE TABLE ORDERS (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerName VARCHAR(100),
    OrderDate DATETIME,
    TotalAmount DECIMAL(18, 2),
    Status VARCHAR(20), -- 'Completed', 'Canceled', 'Pending'
    -- Giải pháp Soft Delete thường yêu cầu thêm cột này:
    -- Trong MySQL, TINYINT(1) thường được dùng thay cho BIT
    IsDeleted TINYINT(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 2. Dữ liệu thực tế: Hỗn hợp đơn hàng thành công và đơn hàng bị hủy
INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status) VALUES
('Nguyễn Văn A', '2023-01-10', 500000, 'Completed'),
('Khách hàng vãng lai', '2023-02-15', 1200000, 'Canceled'), -- "Rác" cần xử lý
('Trần Thị B', '2023-05-20', 300000, 'Canceled'),           -- "Rác" cần xử lý
('Lê Văn C', '2024-01-05', 850000, 'Completed');

-- 3. Vấn đề truy vấn chậm:
-- Mỗi khi tìm đơn hàng "Sống", hệ thống vẫn phải quét qua đống đơn "Hủy"
SELECT * FROM ORDERS WHERE Status = 'Completed';

-- cách 1:  Dùng lệnh DELETE FROM có chọn lọc
-- DELETE FROM ORDERS
-- WHERE Status = 'Canceled';

-- SELECT * FROM ORDERS;

-- cách 2: 
update orders
set isdeleted = 1
where status = 'Canceled';

select * from orders
where isdeleted = 0;

select * from orders;

select * from orders
where isdeleted = 1;

-- Hard Delete: xóa vĩnh viễn, nhanh nhưng mất dữ liệu. Soft Delete: không xóa, chỉ đánh dấu, giữ được lịch sử. Vì vậy nên dùng soft delete cho bài này