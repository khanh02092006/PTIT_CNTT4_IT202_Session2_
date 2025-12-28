CREATE DATABASE IF NOT EXISTS ex5s_ss02_it202;
USE ex5s_ss02_it202;

CREATE TABLE teacher (
    teacher_id CHAR(10) NOT NULL PRIMARY KEY,
    teacherName VARCHAR(50) NOT NULL,
    email VARCHAR(50) UNIQUE
);

CREATE TABLE subject (
    subject_id CHAR(10) NOT NULL PRIMARY KEY,
    subjectName VARCHAR(50) NOT NULL,
    credits INT NOT NULL
);

ALTER TABLE subject ADD teacher_id CHAR(10);

-- Tạo khóa ngoại liên kết Teacher
ALTER TABLE subject ADD CONSTRAINT fk_subject_teacher FOREIGN KEY (teacher_id) REFERENCES teacher(teacher_id);

-- ngăn việc gán môn học cho giảng viên không tồn tại ,Sử dụng ALTER TABLE để mở rộng hệ thống,Ràng buộc FOREIGN KEY đảm bảo toàn vẹn dữ liệu