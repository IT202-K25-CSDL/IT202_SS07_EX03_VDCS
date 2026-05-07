/*
Khi bạn sử dụng EXISTS  không cố gắng lấy ra toàn bộ dữ liệu từ bảng Payments. Thay vào đó nó chỉ quét bảng Payments cho đến khi tìm thấy dòng đầu tiên thỏa mãn điều kiện.
Hiệu quả: Tiết kiệm cực lớn tài nguyên CPU và I/O vì không cần đọc dữ liệu thừa.

Nhược điểm của NOT IN trên 5 triệu dòng:
Quét toàn bộ: NOT IN thường yêu cầu phải xây dựng một danh sách đầy đủ (List) tất cả các student_id từ bảng Payments vào bộ nhớ trước khi so sánh.
Nếu bảng Payments có bất kỳ giá trị NULL nào ở cột ID, NOT IN sẽ trả về kết quả rỗng hoặc hoạt động không chính xác, gây nguy hiểm cho dữ liệu.
Tốn bộ nhớ
*/

CREATE DATABASE SS07;
USE SS07;

CREATE TABLE Students (
    id INT PRIMARY KEY,
    email VARCHAR(100)
);

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    payment_date DATE
);

INSERT INTO Students (id, email) VALUES 
(1, 'active@gmail.com'), 
(2, 'ngudong@gmail.com'), 
(3, 'vip_nhung_ngudong@gmail.com');

INSERT INTO Payments (student_id, payment_date) VALUES 
(1, '2024-05-15'), 
(2, '2023-12-20');

SELECT s.email
FROM Students AS s
WHERE NOT EXISTS (
    SELECT 1 
    FROM Payments AS p 
    WHERE p.student_id = s.id 
      AND p.payment_date >= '2024-01-01' 
      AND p.payment_date <= '2024-12-31'
);