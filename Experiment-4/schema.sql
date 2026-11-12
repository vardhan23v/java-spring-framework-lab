-- Run in the MySQL client (database: student)
use student;

create table book (id integer(4) primary key auto_increment,
name varchar(50), author varchar(50), price integer(5));

desc book;

select * from book;
