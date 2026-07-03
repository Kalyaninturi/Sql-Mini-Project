create database company_management;
use company_management;

create table departments(dept_id INT PRIMARY KEY, dept_name VARCHAR(50) UNIQUE ,location VARCHAR(50) default 'Hyderabad');
 desc departments;
 
 create table employees(
 emp_id INT PRIMARY KEY,
 emp_name VARCHAR(50) NOT NULL,
 email VARCHAR(100) UNIQUE,
 age INT Check(age>=18),
 salary Decimal(10,2),
 city VARCHAR(50) default 'Hyderabad',
 dept_id int,
 joining_date date,
 foreign key(dept_id) references departments(dept_id));
 
 desc employees;
 
 Insert into departments values
 (101, 'IT','Hyderabad'),
 (102,'HR' , 'Pune'),
 (103, 'Finance', 'Chennai'),
 (104, 'Marketing', 'Mumbai'),
 (105, 'Operations','Delhi');
 
 select * from departments;
 
 insert into employees values
 (1,'Kalyan','kalyan@gmail.com',21,50000.00,'Bangalore',101,'2026-07-17'),
 (2,'Anitha','anitha@gmail.com',22,55000.00,'Hyderabad',102,'2025-03-10'),
 (3,'Dinesh','dinesh@gmail.com',24,48000.00,'Chennai',103,'2024-06-15'),
 (4,'Akhila','akhila@gmail.com',23,62000.00,'Mumbai',104,'2023-09-20'),
 (5,'Vikram','vikram@gmail.com',26,70000.00,'Delhi',105,'2022-11-05'),
 (6,'Pooja','pooja@gmail.com',25,53000.00,'Pune',101,'2024-01-12'),
 (7,'Dhanush','dhanush@gmail.com',27,75000.00,'Kolkata',102,'2021-08-25'),
 (8,'Divya','divya@gmail.com',22,46000.00,'Visakhapatnam',103,'2025-05-18'),
 (9,'Rakesh','rakesh@gmail.com',28,82000.00,'Ahmedabad',104,'2020-12-01'),
 (10,'Meena','meena@gmail.com',24,58000.00,'Jaipur',105,'2023-04-14'),
 (11,'Suresh','suresh@gmail.com',29,90000.00,'Lucknow',101,'2019-07-30'),
 (12,'Kavya',NULL,23,49000.00,'Coimbatore',102,'2025-02-11'),
 (13,'Manoj','manoj@gmail.com',30,85000.00,'Indore',103,'2018-10-09'),
 (14,'Priya','priya@gmail.com',26,61000.00,'Bhopal',104,'2022-06-22'),
 (15,'Ajay','ajay@gmail.com',31,95000.00,'Nagpur',105,'2017-03-17'),
 (16,'Nisha','nisha@gmail.com',22,47000.00,'Mysore',101,'2026-01-08'),
 (17,'Kiran','kiran@gmail.com',27,73000.00,'Vijayawada',102,'2021-09-19'),
 (18,'Swathi','swathi@gmail.com',25,56000.00,'Guntur',103,'2024-08-27'),
 (19,'Ravi','ravi@gmail.com',28,80000.00,NULL,104,'2020-05-13'),
 (20,'Teja','teja@gmail.com',24,52000.00,'Warangal',105,'2025-11-03');

 select * from employees;
 
 select emp_name, salary from employees;
 
 select * from employees where city = 'Hyderabad';
 
 select * from employees where salary>50000.00;
 
  select * from employees where dept_id =101;
  
   select * from employees where city = 'Hyderabad' and salary>50000.00;
   
   select * from employees where dept_id =102 or dept_id=103;
   
   select * from employees where city != 'Bangalore';
   
   select * from employees where emp_name like 'A%';
   
   select * from employees where emp_name like '%a';
   
   select * from employees where city in('Hyderabad', 'Bangalore' ,'Chennai' );
   
   select * from employees where salary between 40000.00 and 70000.00;
   
   select * from employees order by salary asc;
   
   select * from employees order by salary desc;
   
   select * from employees order by city  , salary ;
   
   select count(*) from employees ;
   
   select sum(salary) from employees;
   
   select sum(salary)/count(*) from employees;
   
   select max(salary) from employees;
   
   select min(salary) from employees;
   
   select dept_id, count(*) from employees group by dept_id;
   
   select dept_id, sum(salary)/count(*) from employees group by dept_id;
   
   select dept_id, max(salary) from employees group by dept_id;
   
   select city, sum(salary) from employees group by city;
   
   select dept_id, count(*) from employees group by dept_id having count(*)>3;
   
   select dept_id, sum(salary)/count(*) from employees group by dept_id having sum(salary)/count(*)>50000.00;
   
   select city, count(*) from employees group by city having count(*)>2;
   
   create index index_emp_name on employees(emp_name);
   
   create index index_email on employees(email);
   
   show indexes from employees;
   

CREATE USER 'hr_user'@'localhost' IDENTIFIED BY 'Hr@123';

GRANT SELECT, UPDATE ON company_management.employees TO 'hr_user'@'localhost';

CREATE USER 'viewer_user'@'localhost' IDENTIFIED BY 'View@123';


GRANT SELECT ON company_management.employees TO 'viewer_user'@'localhost';

show grants;

-- Bonus Challengee 

select dept_id,sum(salary)/count(*) as avg_salary  from employees  group by dept_id  order by avg_salary desc limit 1;

select city,sum(salary) as salary  from employees group by city  order by salary desc limit 1;

select dept_id,sum(salary) from employees group by dept_id having sum(salary)>200000.00;

