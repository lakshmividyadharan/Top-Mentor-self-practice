create database TOPMENTORSQL;

show databases;

use TOPMENTORSQL;



select * from information_schema.schemata;
select schema_name from information_schema.schemata;

drop database learnings;

create table employee_table(
 id int not null auto_increment, 
 name varchar(30) not null, 
 occupation varchar(25) not null, 
 age int not null,
 primary key(id)); 
 
 describe employee_table;
 
alter table employee_table
add employee_sal int not null;

alter table employee_table 
add emp_address varchar(100) not null 
after name, 
add mobile_number int not null
after age;

alter table employee_table 
modify name varchar(50) null;

describe employee_table;
alter table employee_table 
drop column age;

alter table employee_table 
add age int(10) not null 
after name;

alter table employee_table 
change column age emp_age int not null;

alter table employee_table 
rename to employee_details;

show tables;

create table person (id int not null auto_increment, 
name varchar(45) not null, 
occupation varchar(35) not null, 
age int , 
primary key(id));

insert into person(id, name, occupation, age) values
(101,'Peter', 'Engineer', 32);

select * from person;

insert into person values
(102,'Joseph', 'Developer', 30), 
(103,'Mike', 'Leader', 28), 
(104,'Stephen', 'Scientist', 45);

insert into person (name, occupation) values ('stephen', 'scientist'),('Bob', 'Actor');

alter table person
add joining_date date;

alter table person 
add column test varchar(10);

describe person;

alter table person drop column test;
insert into person values(107,'Lakshmi','Data Scientist',22,'2026-06-11');

insert into person values(108,'Sreekumar','Actor',27,'2026-05-11');

select * from person;

update person 
set joining_date ='2025-11-12' 
where id =102;

update person 
set joining_date ='2026-01-24'
where name ='Peter'