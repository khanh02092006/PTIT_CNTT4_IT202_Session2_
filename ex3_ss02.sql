create database if not exists ex3s_ss02_it202;
use ex3s_ss02_it202;

create table student (
    student_id char(10) not null primary key,
    studentName varchar(50) not null
);

create table subject (
    subject_id char(10) not null primary key,
    subjectName varchar(50) not null,
    credits int not null
);

alter table subject
add constraint chk_credits check (credits > 0);
