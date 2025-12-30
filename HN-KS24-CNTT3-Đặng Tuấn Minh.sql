drop database if exists bktra;
create database bktra;
use bktra;

create table students (
	student_id int primary key auto_increment,
    student_name varchar(150) not null,
    student_email varchar(255) not null unique,
    student_phone int not null unique
);

create table courses (
	course_id int primary key auto_increment,
    course_name varchar(150) not null,
    course_credit int not null check(course_credit > 0)
);

create table enrollment (
	student_id int,
    course_id int,
	gradle decimal(3, 1) not null default(0),
    primary key(student_id, course_id),
    foreign key (student_id) references students(student_id),
    foreign key (course_id) references courses(course_id)
);

insert into students (student_name, student_email, student_phone) values
('Đặng Tuấn Minh', 'minh@gmail.com', 0123456789),
('Phạm Duy Anh', 'anh@gmail.com', 01456879),
('Trần Khánh An', 'an@gmail.com', 089222000),
('Nguyễn Khoa Nam', 'nam@gmail.com', 084112218),
('Phan Hữu Tuê', 'tue@gmail.com', 0998222248);

insert into courses (course_name, course_credit) values
('Lập trình C', 12),
('Tiếng anh', 10),
('Cơ sở dữ liệu', 15),
('Toán', 20),
('Scratch', 5);

insert into enrollment (student_id, course_id, gradle) values
(1 ,2 , 8.0),
(4 ,3 , 4.8),
(5 ,4 , 6.0),
(2 ,5 , 5.5),
(2 ,3 , 8.5);

update enrollment set gradle = 9.0 where student_id = 2 and course_id = 3;

select
    s.student_name as 'Tên sinh viên',
    s.student_email as 'Email',
    s.student_phone as 'SĐT',
    c.course_name as 'Tên môn học',
    e.student_id as 'Mã sinh viên',
    e.course_id as 'Mã khóa học',
    e.gradle as 'Điểm số'
from enrollment e
	join students s on e.student_id = s.student_id
	join courses c on e.course_id = c.course_id