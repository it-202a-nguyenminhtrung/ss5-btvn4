-- 1. Đề xuất đa giải pháp:
-- Thứ nhất: Sử dụng liên tiếp các toán tử = kết hợp với logic OR: SELECT * FROM Orders
-- WHERE order_fail =  'KHACH_HUY' OR order_fail = 'QUAN_DONG_CUA' OR order_fail = 'KHONG_CO_TAI_XE' OR order_fail = 'BOM_HANG';

-- Thứ 2: Sử dụng toán tử tập hợp IN (...): SELECT * FROM Orders WHERE order_fail IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');
-- 2. Bảng so sánh:
-- - Code Sạch: Cách thứ 2 nhìn code sạch hơn nhiều so với cách thứ nhất khi cách thứ nhất liên tục dùng toán tử = và logic or nhìn rất rối
-- mắt còn cách thứ 2 thì gói gọn trong 1 tập hợp đỡ rối
-- - Khả năng mở rộng: Cách thứ 2 mở rộng tốt hơn và các logic không bị nhầm lẫn khi mở rộng còn cách thứ nhất rất dễ nhầm
-- - Hiệu năng biên dịch của SQL engine: Cách 2 tốt hơn khi từ khóa in đã có sẵn chứ năng nhiệm vụ rồi còn cách thứ nhất phải biên dịch độ ưu
-- tiên cũng như phải tìm kiếm thủ công theo từng điều kiện.

-- 3. Xử lý bẫy và chốt code: Nếu mạng chập chờn gửi xuống một mảng rỗng thì logic backend để chặn không cho SQL lỗi sytax là:
-- Trước tiên khi mà frontend trả về kết quả và backend xử lý nó thành công rồi thì backend sẽ đưa những cái dữ liệu mới xử lý vào trong
-- một bộ nhớ tạm nhanh (redis cache) hoặc một hàng đợi (message queue) sau đó backend sẽ dùng một đoạn logic để quét toàn bộ vùng nhớ
-- này kiểm tra xem đã đúng và hợp lệ chưa nếu hợp lệ đúng định dạng sẽ chuyển dữ liệu xuống SQL thì sẽ tránh được lỗi mảng rỗng.

-- Code cơ bản:
CREATE DATABASE order_db;
USE order_db;

CREATE TABLE Orders (
	id int primary key auto_increment,
    name varchar(255) not null,
    order_fail enum ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG')
);

INSERT INTO Orders (name, order_fail) VALUES ('Don 1', 'KHACH_HUY'), ('Don 2', 'KHACH_HUY'), ('Don 3', 'QUAN_DONG_CUA'),
('Don 4', 'QUAN_DONG_CUA'), ('Don 5', 'KHONG_CO_TAI_XE'), ('Don 6', 'KHONG_CO_TAI_XE'), ('Don 7', 'BOM_HANG'), ('Don 8', 'BOM_HANG'),
('Don 11', 'KHACH_HUY'), ('Don 12', 'BOM_HANG');

SELECT * FROM Orders
WHERE order_fail IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');