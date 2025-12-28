create database if not exists ex2_ss02_it202;
use ex2_ss02_it202;

create table class (
    class_id char(10) not null primary key,
    className varchar(50) not null,
    school_year varchar(10) not null
);

create table student (
    student_id char(10) not null primary key,
    studentName varchar(50) not null,
    birthday date,
    class_id char(10) not null,
    foreign key (class_id) references class(class_id)
);
