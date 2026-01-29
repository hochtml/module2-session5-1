CREATE TABLE students(
student_id INT AUTO_INCREMENT PRIMARY KEY,
full_name VARCHAR (100) NOT NULL,
birth_year YEAR NOT NULL,
gender VARCHAR (20) NOT NULL,
score DECIMAL(3,1) NOT NULL
);
INSERT INTO students (full_name, birth_year, gender, score)
VALUES 
('nguyen van an', 2003, 'Nam', 8),
('TRAN THI BINH', 2004, 'Nu', 9),
('LE HOANG LONG', 2002, 'Nam', 7),
('PHAM THU HA', 2003, 'Nu', 8),
('DO MINH QUAN', 2001, 'Nam', 6),
('VU THI MAI', 2004, 'Nu', 9);
SELECT * FROM students;
-- Hiển thị: mã sinh viên 
-- họ tên (viết hoa toàn bộ) - Bạn đầu chưa in hoa hết
SELECT student_id AS 'Ma Sinh Vien',
full_name AS 'Ho Va Ten'
FROM students;
-- Hiển thị: họ tên
-- số tuổi của sinh viên (dựa vào năm hiện tại)
SELECT full_name AS 'Ho Va Ten',
year(CURDATE()) - birth_year AS age
FROM students;
-- điểm trung bình được làm tròn 1 chữ số thập phân
SELECT ROUND (AVG(score), 1) AS avg_score
FROM students;
-- tổng số sinh viên
SELECT COUNT(*) AS 'Tong SV'
FROM students;
-- điểm cao nhất
SELECT MAX(score) AS 'Diem Cao Nhat'
FROM students;
-- điểm thấp nhất
SELECT MIN(score) AS 'Diem Cao Nhat'
FROM students;