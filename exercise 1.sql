create database cosc4336;
create database cosc4336;
use cosc4336;

create table student (
first_name varchar(50),
last_name varchar(50),
ssn varchar(9),
birth_date date
);

desc student;

create table class (
class_name varchar(100),
class_number int,
department varchar(40),
start_date date,
building varchar(20),
instructor varchar(40)
);

desc class;

insert into student values ( 'Benjamin', 'Bayer', '305612435', '1994-01-25');
insert into student values ( 'Chung-Cha', 'Kim', '381621245', '1998-06-15');
insert into student values ('Dick', 'Davidson', '422112320', '1971-12-11');

insert into student (birt_date, ssn, first_name, last_name) values ('2000-06-17', '533691238', 'Barbara', 'Benson');

insert into student (last_name, first_name, birth_date) values ('Robson', 'Richardson', '1999-10-16');

insert into class (class_name, class_number) values ('Database Systems', '4336');

insert into class (class_name, class_number) values ('Data Analytics', '4346');

select * from student;
select * from class;
update class set department = 'Computer Science';
update class set start_date = 2024-08-24 where class_number = 'Database Systems';
update class set start_date = 2025-01-05 where class_number = 'Data Analytic';

update student set class_number = 4336 where first_name = 'Benjamin';
alter table class add column room_number int;
alter table class drop column instructor;

alter table student add column class_number int;


update student set class_number = 4336 where first_name = 'Chung-Cha';

alter table student add column class_list varchar(100);
alter table student drop column class_number;

create table student_class(
first_name varchar(50),
last_name varchar(50),
class_number int
);
select * from student;
alter table student drop column class_list;
select * from class;
select * from student_class;

insert into student_class values ('Benjamin', 'Bayer', '4336');
insert into student_class values ('Benjamin', 'Bayer', '4336');

