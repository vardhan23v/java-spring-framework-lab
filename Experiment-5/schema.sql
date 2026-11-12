-- Run in the MySQL client (database: student)
use student;

create table mobile (id integer(4) primary key auto_increment,
name varchar(50), model varchar(50), osystem varchar(50));

desc mobile;

select * from mobile;
