/*
nên sử dụng is not null thì sẽ hiệu quả hơn
SQL dùng logic 3 giá trị: TRUE, FALSE, UNKNOWN (do NULL).
IN thực chất là phép OR:
x IN (a, b, c) ≡ (x = a) OR (x = b) OR (x = c)

=> x NOT IN (1, 2, NULL)
≡ NOT (x = 1 OR x = 2 OR x = NULL)
Vì x = NULL => toàn biểu thức trong ngoặc không thể là TRUE 
Theo chuẩn SQL: WHERE chỉ giữ TRUE, còn FALSE bị loại.
*/
drop database if exists b4s7;
create database b4s7;
use b4s7;
create table courses(
id int primary key auto_increment,
name varchar(50) not null
);
create table enrollments(
id int primary key auto_increment,
course_id int,
foreign key (course_id)references courses(id)
);

INSERT INTO courses (name) VALUES 
('Java'), 
('Python'), 
('MySQL'), 
('HTML/CSS'), 
('JavaScript'), 
('ReactJS'), 
('Angular'), 
('Node.js'), 
('PHP'), 
('C++');

INSERT INTO enrollments (course_id) VALUES 
(1), 
(1), 
(2),     
(3), 
(3), 
(5),    
(8);

select * from courses
where id not in (
select course_id from enrollments
where course_id is not null
);