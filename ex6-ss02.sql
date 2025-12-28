create database if not exists ex6s_ss02_it202;
use ex6s_ss02_it202;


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

