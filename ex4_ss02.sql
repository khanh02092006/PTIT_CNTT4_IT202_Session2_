create database if not exists ex4s_ss02_it202;
use ex4s_ss02_it202;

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

-- Bảng Enrollment (bảng trung gian N-N)
create table enrollment(
     student_id char(10) not null,
     subject_id char(10) not null,
     enrollment_date date not null,
     
     primary key (student_id, subject_id),
     
     constraint fk_enroll_student
          foreign key(student_id) references student(student_id) on delete cascade,
          
	  constraint  fk_enroll_subject
       foreign key(subject_id)
      references  subject(subject_id)
 on delete cascade
);
