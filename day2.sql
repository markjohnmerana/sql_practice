--Recalling Lessons
--Using PostgreSQL

create database CompanyDB;

create table EmployeeInfo(
    employee_id int primary key not null,
    first_name varchar(55) not null,
    last_name varchar(55) not null,
    salary int,
    department varchar(55),
    date_hired date
);

insert into EmployeeInfo(employee_id, first_name, last_name, salary, department, date_hired) values
(1, 'Mark', 'John', 100000, 'IT', 'May 9, 2026');

select first_name, last_name, avg(salary) as avg_salary
from EmployeeInfo
where salary = 20000
group by department
having avg(salary) > 50000
order by avg_salary desc
limit 5;

select job_title, count(*) as employee_num
from employees
group by job_title
having count(*) > 5;


select department, avg(salary) as avg_salary
from employees
group by department
having avg(salary) > 60000;

select customer, count(*) as order_count
from orders
group by customer
having count(*) > 3;

select customer, sum(amount) as total_amount
from orders
group by customer
having sum(amount) > 1000;

select department, count(*) as total_employees
from employees
where department != 'HR'
group by department
having count(*) >= 10;

select product, avg(amount) as avg_amount
from orders
group by product
having avg(amount) between 500 and 2000
order by avg_amount desc
