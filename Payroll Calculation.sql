CREATE DATABASE Payroll_Cal;
USE Payroll_Cal;
/*  Query to create the employee and department tables */
CREATE TABLE employee(emp_id int NOT NULL, 
f_name varchar(45) NULL, 
l_name varchar(45) NOT NULL, 
job_id varchar(45) NOT NULL, 
salary decimal(8,2) NOT NULL, 
manager_id int NOT NULL, 
dept_id varchar(45) NOT NULL, 
PRIMARY KEY(emp_id)); 
CREATE TABLE department ( 
dept_id int NOT NULL, 
dept_name varchar(45) NOT NULL, 
location varchar(45)  NULL, 
manager_id varchar(45) NULL, 
PRIMARY KEY(dept_id)); 
/* Query to insert values into the employee and department tables */
INSERT INTO employee (emp_id,f_name,l_name,job_id,salary,manager_id,dept_id) VALUES 
('103','krishna','gee','HP125','500000','05','44');
INSERT INTO department (dept_id,dept_name,location,manager_id) VALUES 
('24','production','india','2'); 
/* Query to create a view of the employee and department tables */
CREATE VIEW emp AS SELECT f_name, l_name, salary, dept_name, location, emp_id FROM employee, department WHERE l_name='jain';
/* Query to change the delimiter to // */
delimiter //
/* Query to create a stored procedure in the employee table for every employee whose salary is greater than or equal to 250,000 */
SELECT* FROM employee;
DELIMITER &&
CREATE PROCEDURE top_salarys()
BEGIN
SELECT job_id, f_name, salary
FROM employee where salary>=250000;
END &&
DELIMITER ;;
/* Query to execute the stored procedure */
call top_salarys;
/* Query to create and execute a stored procedure with one parameter using the order by function in descending order of the salary earned */
DELIMITER //
CREATE PROCEDURE sort_salarys(IN var INT)
BEGIN
SELECT job_id, f_name, salary FROM employee ORDER BY salary DESC LIMIT var;
END //
DELIMITER ;sort_salarys
call sort_salarys(3);
