create database hospital;
use hospital;
show tables;
create table employee (emp_id int(10), emp_name varchar(50), emp_age int(5), emp_sal FLOAT(10), emp_location varchar(100));

INSERT INTO employee
(emp_id, emp_name, emp_age, emp_sal, emp_location)
VALUES (1, 'lipika', 18, 80000, 'sanpada'),
(2, 'vasu', 17, 30000, 'nerul'),
(3, 'shreya', 21, 40000, 'kharghar'),
(4, 'riya', 23, 50000, 'nerul'),
(5, 'ram', 45, 90000, 'vashi'),
(6, 'Om', 19, 100000, 'sanpada'),
(7, 'shaurya', 57, 90000, 'ulwe'),
(8, 'Aarav', 25, 45000, 'belapur'),
(9, 'Priya', 22, 55000, 'vashi'),
(10, 'Rahul', 30, 60000, 'nerul'),
(11, 'Sneha', 28, 75000, 'kharghar'),
(12, 'Aditya', 35, 85000, 'sanpada'),
(13, 'Neha', 26, 50000, 'ulwe'),
(14, 'Rohan', 40, 95000, 'belapur'),
(15, 'Anjali', 24, 35000, 'vashi');
select * from employee;

show DATABASES;
update employee set emp_name='Harsh' where emp_id=12;

delete from employee where emp_id=15;

select emp_name, emp_age, emp_salary*12 as annual_salary from emp where emp_id=102 or emp_id=103;
select emp_name, emp_age, emp_salary*12 as annual_salary from emp where emp_id=103;

select * from employee where emp_id=10 and emp_name='john';
select * from employee where emp_id=10 or emp_name='lipika';

update employee set emp_salary =+5600 where emp_id=10;

select count(emp_id) from employee;
select count(*)from employee;

select sum(emp_sal) from employee;

select avg(emp_sal) from employee;  #average = total values / total records 
select * from employee;

select max(emp_sal) from employee;

select min(emp_sal) from employee;

select count(*) as total_emp, sum(emp_sal) as total_salary,avg(emp_sal),avg(emp_sal) as average_salary, max(emp_sal), 
min(emp_sal) from employee;


select sum(emp_sal) from employee where emp_sal>50000;

select min(emp_sal) from employee where emp_sal>50000;

select max(emp_sal) from employee where emp_sal>50000;

select AVG(emp_sal) from employee where emp_sal>50000;


select sum(emp_sal) from employee where emp_sal>50000 and emp_age=18;
select sum(emp_sal) from employee where emp_sal>50000 or emp_id=104;
select sum(emp_sal) from employee where not emp_sal>50000 ;

select distinct emp_location from employee;
select * from employee limit 3;

select emp_name, max(emp_sal) as max_sal from employee group by emp_name limit 2;

select * from employee order by emp_sal desc limit 1;

select emp_location, avg(emp_sal) as average_sal from employee group by emp_location;
select emp_location, MIN(emp_sal) as minimum_sal from employee group by emp_location;

select emp_location, count(*) as total_employee from employee group by emp_location having count(*)>2;
select sum(emp_sal) from employee where emp_sal>20000 and emp_sal<40000;