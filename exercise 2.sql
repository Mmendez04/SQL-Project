

create database assignment2;
use assignment2;

create table pet (
pet_type varchar(30),
pet_name varchar(30),
age int );

alter table pet add column color varchar(20);

insert into pet values ('dog', 'lulu', '3', 'white');

select * from pet;

insert into pet (pet_type, pet_name) values ('cat', 'mimi');

insert into pet (pet_name,  pet_type) values ('mimi2', 'cat');

update pet set pet_name = 'mimi3' where pet_name = 'mimi2';


delete from pet where pet_name = 'mimi3';
delete from pet ;

use cosc4336;

desc student;
desc class;

select * from class;
insert into class (class_name, class_number) values ('Data Analytics', 4336);

insert into class (class_name, class_number) values ('Chemistry', 4111);


alter table student add column class_name varchar(30);

desc student;
select * from student;

create table student_class (first_bame varchar(30), last_name varchar(30), class_name varchar(30));

update student set class_name = 'Database, Python' where first_name = 'Benjamin';



insert into student_class values ('Benjamin', 'Bayer', 'Database');
insert into student_class values ('Benjamin', 'Bayer', 'Python Programming');
insert into student_class values ('Jack', 'Parsons', 'Database');

select * from student_class;

select * from student_class where class_name = 'Database';

alter table student add column student_year varchar(30);

create table s_year ( year_name varchar(30));
insert into s_year values ('Freshman');
insert into s_year values ('Sophomore');
insert into s_year values ('Junior');
insert into s_year values ('Senior');
select * from s_year;



insert into student_class values ('Bejamin', 'Bayer', 'Database');



alter table student add constraint student_pk primary key(first_name);

select * from student;
insert into student(first_name, last_name) values ('Benjamin', 'xyz');

alter table student_class add constraint student_class_fk1 foreign key (first_name) references student(first_name);
delete from student_class where first_name = 'Benjamin';


select * from s_year;
select * from student;

alter table s_year add constraint s_year_pk primary key(year_name);


update student set student_year = 'FRSHMAN' where first_name = 'Benjamin';
alter table studebt add constraint student_year_fk foreign key(student_year) references s_year(year_name);
