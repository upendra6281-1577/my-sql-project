create database employee;
use employee;
create table employeetable(emp_id int ,first_name varchar(255),last_name varchar(255),salary int ,Joinning_date date,Deparment varchar(255));
insert into employeetable values (1,"venkatesh","S" ,100000,"2015-08-28","BANKING");
insert into employeetable values (2,"Ragavi","P",75000,"2015-08-28","BUSINESS");
 insert into employeetable values (3,"Gopinath","c",50000,"2015-08-28","IAS"),
 (4,"Dinesh","G",50000,"2016-08-28","PHARAM"),
 (5,"Saibabu","E",40000,"2016-04-18","INSURANCE"),
 (6,"Hasan","S",29000,"2015-08-24","SOFTWARE"),
 (7,"Divya","P",33000,"2015-08-28","MANUFACTURING"),
 (8,"Aravindan","P",40000,"2017-04-28","HEALTHCARE"),
 (9,"Sathish","MD",45000,"2015-09-28","HEALTHCARE"),
 (10,"Prasanth","PKP",35000,"2016-08-2","AUTOMOBAILE"),
 (11,"Vijay","R",25684,"2017-08-02","SOFTWARE"),
 (12,"Sivakumar","K",54789,"2018-08-25","BUSINESS");
 -- Get all employee details from employee table
select * from employeetable;
-- Get First_Name,Last_Name from employee table
select first_name,last_name from employeetable;
-- Get First_Name from employee table using alias name “Employee Name”
select first_name as Employee_Name from employeetable;
-- Get First_Name from employee table in upper case
select upper(first_name) from employeetable;
-- Get First_Name from employee table in lower case
select lower(first_name) from employeetable;
-- Get unique DEPARTMENT from employee table
select distinct department from employeetable;
--  Select first 3 characters of FIRST_NAME from EMPLOYEE
select substring(first_name,1,3) from employeetable;
-- Get position of 'a' in name 'ragavi' from employee table
select position("a"in"ragavi") from employeetable;
-- Get FIRST_NAME from employee table after removing white spaces from right side
select ltrim(first_name),rtrim(first_name) from employeetable;
-- Get FIRST_NAME from employee table after removing white spaces from left side
-- Get length of FIRST_NAME from employee table
select length(first_name) from employeetable;
-- Get First_Name from employee table after replacing 'a' with '$'
select replace(first_name,"a","$") from employeetable;
-- Get First_Name and Last_Name as single column from employee table separated by a '_'
select concat(first_name," ",last_name) from employeetable;
-- Get FIRST_NAME ,Joining year,Joining Month and Joining Date from employee table
select first_name,year(joinning_date),month(joinning_date),day(joinning_date) from employeetable;
--  Get all employee details from the employee table order by First_Name Ascending
select * from employeetable order by first_name asc;
-- Get all employee details from the employee table order by First_Name descending
select * from employeetable order by first_name desc;
-- Get all employee details from the employee table order by First_Name Ascending and Salary descending
select * from employeetable order by first_name and last_name asc,salary desc;
-- Get employee details from employee table whose employee name is “Dinesh”
select * from employeetable where first_name ="Hasan";
-- Get employee details from employee table whose employee name are “Dinesh” and “Roy”
select * from employeetable where first_name ="hasan"or first_name="Roy";
 -- Get employee details from employee table whose employee name are not “Dinesh” and “Roy”
select * from employeetable where not first_name ="Hasan"and not first_name="Roy";
-- Get all the details of the employee whose salary is greater than 60000.
select * from employeetable where salary = 100000;
-- Get all the details of the employee whose salary is between 50000 to 70000
select * from employeetable where salary >= 50000 and salary <=70000;
--  Get first name and last name as single column separated by space of the employee whose salary is less than 50000
select concat(first_name," ",last_name) from employeetable where salary < 50000;
-- Get first name and salary, arrange it by salary in ascending order.
select  first_name,salary from employeetable order by salary asc;
-- Get all the details of the employee whose salary is between 50000 to 70000 and arrange them by their first name as ascending order.
select * from employeetable where salary >=50000 and salary <=70000 order by first_name asc;
-- Get employee details from employee table whose first name starts with 's'
select first_name from employeetable where first_name like "s%";
select first_name from employeetable where first_name like "v%";
select first_name from employeetable where first_name like "%n";
select first_name from employeetable where first_name like "____n";
select first_name from employeetable where first_name like "J____";
-- Get employee details from employee table who’s Salary greater than 60000
select * from employeetable where salary >=60000;
 select * from employeetable where salary <=80000;
 select * from employeetable where salary>=50000 and salary<=80000;
select * from employeetable where first_name ="venkatesh" or first_name= "ragavi";
select * from employeetable where joinning_date<"2017-01-01";
 select * from employeetable where year(joinning_date) ="2015";
  select * from employeetable where month(joinning_date) ="January";
  -- Get employee details from employee table who joined before January 1st 2017
select *from employeetable where joinning_date <"2017-01-01";
-- Get employee details from employee table who joined after January 31st 2016
select *from employeetable where joinning_date >"2016-01-31";

-- MATHEMATICAL FUNCTIONS
-- SUNM 
-- AVG
-- COUUNT 
-- MAX
-- MIN
select sum(salary) from employeetable;
select avg(salary) from employeetable;
select count(salary) from employeetable;
select max(salary) from employeetable;
select min(salary) from employeetable;
select department,count(salary)from employeetable group by department having count(salary)=2; 
-- Get department,total salary with respect to a department from employee table
select department,sum(salary) from employeetable group by department;
-- Get department,total salary with respect to a department from employee table order by total salary descending
select department,sum(salary) from employeetable group by department  order by sum(salary) desc;
--  Get department,no of employees in a department,total salary with respect to a department from employee table order by total salary descending
select department,count(department),sum(salary) from employeetable group by department order by sum(salary) desc;
-- Get department wise average salary from employee table order by salary ascending
select department,avg(salary) from employeetable group by department order by avg(salary) asc;
-- Get department wise maximum salary from employee table order by salary ascending
select department,max(salary) from employeetable group by department order by max(salary) asc;
-- Get department wise minimum salary from employee table order by salary ascending
select department,min(salary) from employeetable group by department order by min(salary) asc;
-- Select no of employees joined with respect to year and month from employee table
select joinning_date,count(year(joinning_date) and month(joinning_date)) from employeetable group by joinning_date;
-- Select department,total salary with respect to a department from employee table where total salary greater than 800000 order by Total_Salary descending
select department,sum(salary) from employeetable group by department having sum(salary)>80000 order by sum(salary)desc;
update employeetable set first_name="yekanth",last_name="Y" where first_name="Gopinath"; 
delete from employeetable where emp_id=3;
set sql_safe_updates=0;

create table incentives(emp_id int  , incentives_data date ,incentive_amount int);
insert  into incentives values (1,"2016-02-01",5000);
insert  into incentives values(2,"2016-02-01",3000),
(3,"2017-02-01",4000),
(1,"2017-01-01",4500),
(2,"2017-01-01",3500);
select * from incentives;

 -- get the name of employee who are all getting incentives
select e.first_name,(e.salary+sum(i.incentive_amount))from employeetable e join incentives i where e.emp_id = i.emp_id group by e.first_name,
e.salary;
--  1. only join with duplicates
select e.first_name,i.incentive_amount from employeetable e join incentives i where e.emp_id=i.emp_id;
-- 2. without duplicates using group by and sum()
select e.first_name,sum(i.incentive_amount) from employeetable e join incentives i where e.emp_id=i.emp_id group by e.first_name;
-- 3. add the sum of incentive_amount with salary
select e.first_name,(e.salary+sum(i.incentive_amount)) from employeetable e join incentives i where e.emp_id=i.emp_id group by e.first_name,e.salary;
-- 4. convert the same to left join
select e.first_name,(e.salary+ifnull(sum(i.incentive_amount),0)) from employeetable e left join incentives i on e.emp_id=i.emp_id group by e.first_name,e.salary;
-- 5. convert as right join
select e.first_name,(e.salary+ifnull(sum(i.incentive_amount),0)) from employeetable e right join incentives i on e.emp_id=i.emp_id group by e.first_name,e.salary;