-- tao csdl
create database session02_02;
use session02_02;
-- 
drop table Enrollment;
drop table Subject1;
drop table Student;
drop table Teacher;

-- TAO BANG STUDENT
create table Student (
    student_id char(10),
    full_name varchar(100) not null,

    constraint pk_student primary key (student_id)
);
-- TAO BANG SUBJECT
create table Subject1 (
    subject_id char(10),
    subject_name varchar(100) not null,
    credit int not null,

    constraint pk_subject primary key (subject_id),
    constraint chk_subject1_credit check (credit > 0)
);
-- TAO BANG ENROLLMENT (DANG KY MON HOC)
create table Enrollment (
    student_id char(10),
    subject_id char(10),
    enroll_date date not null,
    constraint pk_enrollment primary key (student_id, subject_id),
    constraint fk_enroll_student foreign key (student_id)
        references Student(student_id)
        on update cascade
        on delete cascade,
    constraint fk_enroll_subject foreign key (subject_id)
        references Subject1(subject_id)
);
-- TAO BANG TEACHER (GIANG VIEN)
create table Teacher (
    teacher_id char(10),
    full_name varchar(100) not null,
    email varchar(100) not null,
    constraint pk_teacher primary key (teacher_id),
    constraint uq_teacher_email unique (email)
);
-- ALTER TABLE: LIEN KET SUBJECT - TEACHER
alter table Subject1
add teacher_id char(10);
alter table Subject1
add constraint fk_subject_teacher
foreign key (teacher_id)
references Teacher(teacher_id)
on update cascade
on delete set null;
