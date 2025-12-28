CREATE DATABASE IF NOT EXISTS ex7_ss02_it202;
USE ex7_ss02_it202;


CREATE TABLE class (
    class_id CHAR(10) NOT NULL,
    class_name VARCHAR(50) NOT NULL
);

ALTER TABLE class ADD CONSTRAINT pk_class PRIMARY KEY (class_id);

CREATE TABLE student (
    student_id CHAR(10) NOT NULL,
    student_name VARCHAR(50) NOT NULL,
    class_id CHAR(10)
);

ALTER TABLE student ADD CONSTRAINT pk_student PRIMARY KEY (student_id);

ALTER TABLE student ADD CONSTRAINT fk_student_class FOREIGN KEY (class_id) REFERENCES class(class_id);

CREATE TABLE teacher (
    teacher_id CHAR(10) NOT NULL,
    teacher_name VARCHAR(50) NOT NULL,
    email VARCHAR(50) UNIQUE
);

ALTER TABLE teacher ADD CONSTRAINT pk_teacher PRIMARY KEY (teacher_id);

CREATE TABLE subject (
    subject_id CHAR(10) NOT NULL,
    subject_name VARCHAR(50) NOT NULL,
    credits INT NOT NULL,
    teacher_id CHAR(10)
);

ALTER TABLE subject ADD CONSTRAINT pk_subject PRIMARY KEY (subject_id);

ALTER TABLE subject ADD CONSTRAINT fk_subject_teacher FOREIGN KEY (teacher_id) REFERENCES teacher(teacher_id);

CREATE TABLE enrollment (
    student_id CHAR(10) NOT NULL,
    subject_id CHAR(10) NOT NULL,
    register_date DATE
);

ALTER TABLE enrollment ADD CONSTRAINT pk_enrollment PRIMARY KEY (student_id, subject_id);

ALTER TABLE enrollment ADD CONSTRAINT fk_enrollment_student FOREIGN KEY (student_id) REFERENCES student(student_id);

ALTER TABLE enrollment ADD CONSTRAINT fk_enrollment_subject FOREIGN KEY (subject_id) REFERENCES subject(subject_id);

CREATE TABLE score (
    student_id CHAR(10) NOT NULL,
    subject_id CHAR(10) NOT NULL,
    diem_qua_trinh FLOAT NOT NULL,
    diem_cuoi_ky FLOAT NOT NULL
);

ALTER TABLE score ADD CONSTRAINT pk_score PRIMARY KEY (student_id, subject_id);

ALTER TABLE score ADD CONSTRAINT fk_score_student FOREIGN KEY (student_id) REFERENCES student(student_id);

ALTER TABLE score ADD CONSTRAINT fk_score_subject FOREIGN KEY (subject_id) REFERENCES subject(subject_id);

ALTER TABLE score ADD CONSTRAINT chk_diem_qua_trinh CHECK (diem_qua_trinh BETWEEN 0 AND 10);

ALTER TABLE score ADD CONSTRAINT chk_diem_cuoi_ky CHECK (diem_cuoi_ky BETWEEN 0 AND 10);
