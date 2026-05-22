create database feb29
use feb29
CREATE TABLE LOCATION (
  Location_ID INT PRIMARY KEY,
  City VARCHAR(50)
);

INSERT INTO LOCATION (Location_ID, City)
VALUES (122, 'New York'),
       (123, 'Dallas'),
       (124, 'Chicago'),
       (167, 'Boston');


  CREATE TABLE DEPARTMENT (
  Department_Id INT PRIMARY KEY,
  Name VARCHAR(50),
  Location_Id INT,
  FOREIGN KEY (Location_Id) REFERENCES LOCATION(Location_ID)
);


INSERT INTO DEPARTMENT (Department_Id, Name, Location_Id)
VALUES (10, 'Accounting', 122),
       (20, 'Sales', 124),
       (30, 'Research', 123),
       (40, 'Operations', 167);

	   CREATE TABLE JOB (
  Job_ID INT PRIMARY KEY,
  Designation VARCHAR(50)
);

CREATE TABLE JOB
(JOB_ID INT PRIMARY KEY,
DESIGNATION VARCHAR(20))

INSERT  INTO JOB VALUES
(667, 'CLERK'),
(668,'STAFF'),
(669,'ANALYST'),
(670,'SALES_PERSON'),
(671,'MANAGER'),
(672, 'PRESIDENT')


CREATE TABLE EMPLOYEE
(EMPLOYEE_ID INT,
LAST_NAME VARCHAR(20),
FIRST_NAME VARCHAR(20),
MIDDLE_NAME CHAR(1),
JOB_ID INT FOREIGN KEY
REFERENCES JOB(JOB_ID),
MANAGER_ID INT,
HIRE_DATE DATE,
SALARY INT,
COMM INT,
DEPARTMENT_ID  INT FOREIGN KEY
REFERENCES DEPARTMENT(DEPARTMENT_ID))
INSERT INTO EMPLOYEE VALUES
(7369,'SMITH','JOHN','Q',667,7902,'17-DEC-84',800,NULL,20),
(7499,'ALLEN','KEVIN','J',670,7698,'20-FEB-84',1600,300,30),
(7505,'DOYLE','JEAN','K',671,7839,'04-APR-85',2850,NULl,30),
(7506,'DENNIS','LYNN','S',671,7839,'15-MAY-85',2750,NULL,30),
(7507,'BAKER','LESLIE','D',671,7839,'10-JUN-85',2200,NULL,40),
(7521,'WARK','CYNTHIA','D',670,7698,'22-FEB-85',1250,500,30)



/*1. List all the employee details.*/ 
select*from EMPLOYEE

/*2. List all the department details. */
select*from DEPARTMENT
/*3. List all job details.*/
select*from JOB

/*4. List all the locations.*/
   select *from LOCATION
/*5. List out the First Name, Last Name, Salary, Commission for all Employees.*/
select first_name,last_name,salary ,comm from EMPLOYEE
/*6. List out the Employee ID, Last Name, Department ID for all employees and 
alias Employee ID as "ID of the Employee", Last Name as "Name of the 
Employee", Department ID as "Dep_id".*/
select Employee_ID as 'id of the employee', Last_Name as 'name of the employee', Department_ID as 'dep_id 'from employee


/*7. List out the annual salary of the employees with their names only.*/
select first_name,last_name ,salary*12 as annual_salary from EMPLOYEE

/*WHERE Condition:*/


/*1. List the details about "Smith".*/
select*from EMPLOYEE where LAST_NAME= 'smith'

/*2. List out the employees who are working in department 20.*/
select*from EMPLOYEE where DEPARTMENT_ID = 20

/*3. List out the employees who are earning salary between 2000 and 3000.*/
select *from EMPLOYEE where SALARY between 2000 and 3000

/*4. List out the employees who are working in department 10 or 20.*/
select *from EMPLOYEE where DEPARTMENT_ID  in(10,20)

/*5. Find out the employees who are not working in department 10 or 30.*/
select *from EMPLOYEE where DEPARTMENT_ID not in(10,30)

/*6. List out the employees whose name starts with 'L'.*/ 
select*from EMPLOYEE where FIRST_NAME like'l%'


/*7. List out the employees whose name starts with 'L' and ends with 'E'.*/
select*from EMPLOYEE where FIRST_NAME like'l%E'


/*8. List out the employees whose name length is 4 and start with 'J'.*/

select*from EMPLOYEE where len(FIRST_NAME)=4 and FIRST_NAME like'%j'

/*9. List out the employees who are working in department 30 and draw the 
salaries more than 2500.*/ 
select*from EMPLOYEE where DEPARTMENT_ID = 30 and SALARY >2500

/*10. List out the employees who are not receiving commission.*/
select comm from EMPLOYEE where COMM is null

/*ORDER BY Clause:*/


/*1. List out the Employee ID and Last Name in ascending order based on the 
Employee ID.*/
select employee_id,last_name from EMPLOYEE order by EMPLOYEE_ID ASC

/*2. List out the Employee ID and Name in descending order based on salary.*/
select employee_id,last_name from EMPLOYEE order by EMPLOYEE_ID DESC


/*3. List out the employee details according to their Last Name in ascending-order.*/
select*from EMPLOYEE order by LAST_NAME ASC


/*4. List out the employee details according to their Last Name in ascending 
order and then Department ID in descending order.*/
select *from EMPLOYEE order by LAST_NAME ASC,DEPARTMENT_ID DESC


/*GROUP BY and HAVING Clause:*/


/*1. List out the department wise maximum salary, minimum salary and 
average salary of the employees.*/
SELECT department_id, 
       MAX(salary) AS max_salary,
       MIN(salary) AS min_salary,
       AVG(salary) AS avg_salary
FROM Employee
GROUP BY department_id;


/*2. List out the job wise maximum salary, minimum salary and average 
salary of the employees.*/
SELECT job_id,
       MAX(salary),
       MIN(salary),
       AVG(salary)
FROM Employee
GROUP BY job_id;



/*3. List out the number of employees who joined each month in ascending order.*/
SELECT MONTH(hire_date) AS month, COUNT(*) 
FROM Employee
GROUP BY MONTH(hire_date)
ORDER BY month;


/*4. List out the number of employees for each month and year i
ascending order based on the year and month.*/
SELECT YEAR(hire_date) AS year, MONTH(hire_date) AS month, COUNT(*)
FROM Employee
GROUP BY YEAR(hire_date), MONTH(hire_date)
ORDER BY year, month;


/*5. List out the Department ID having at least four employees.*/
SELECT department_id 
FROM Employee
GROUP BY department_id
HAVING COUNT(*) >= 4;

/*6. How many employees joined in February month.*/
SELECT COUNT(*) FROM Employee WHERE MONTH(hire_date) = 2;

/*7. How many employees joined in May or June month.*/
SELECT COUNT(*) 
FROM Employee 
WHERE MONTH(hire_date) IN (5, 6);


/*8. How many employees joined in 1985?*/
SELECT COUNT(*) 
FROM Employee 
WHERE YEAR(hire_date) = 1985;


/*9. How many employees joined each month in 1985? */
SELECT MONTH(hire_date), COUNT(*)
FROM Employee
WHERE YEAR(hire_date) = 1985
GROUP BY MONTH(hire_date);


/*10. How many employees were joined in April 1985? */
SELECT COUNT(*) 
FROM Employee
WHERE MONTH(hire_date) = 4 AND YEAR(hire_date) = 1985;


/*11. Which is the Department ID having greater than or equal to 3 employees 
joining in April 1985?*/
SELECT department_id
FROM Employee
WHERE MONTH(hire_date) = 4 AND YEAR(hire_date) = 1985
GROUP BY department_id
HAVING COUNT(*) >= 3;

/*Joins:*/


/*1. List out employees with their department names.*/
-- 1
SELECT e.*, d.name
FROM Employee e
JOIN Department d ON e.department_id = d.department_id;

/*2. Display employees with their designations.*/
SELECT e.*, j.DESIGNATION
FROM Employee e
JOIN Job j ON e.job_id = j.job_id;

/*3. Display the employees with their department names and city.*/

SELECT e.*, d.name, l.city
FROM Employee e
JOIN Department d ON e.department_id = d.department_id
JOIN Location l ON d.location_id = l.location_id;

/*4. How many employees are working in different departments? Display with 
department names.*/

SELECT d.name, COUNT(e.employee_id) AS total_employees
FROM Department d
LEFT JOIN Employee e ON d.department_id = e.department_id
GROUP BY d.name;

/*5. How many employees are working in the sales department? */

SELECT COUNT(*) 
FROM Employee e
JOIN Department d ON e.department_id = d.department_id
WHERE d.name = 'Sales';
/*6. Which is the department having greater than or equal to 3 
employees and display the department names in 
ascending order.*/

SELECt name
FROM Employee e
JOIN Department d ON e.department_id = d.department_id
GROUP BY d.name
HAVING COUNT(*) >= 3
ORDER BY d.name;

/*7. How many employees are working in 'Dallas'?*/

SELECT COUNT(*)
FROM Employee e
JOIN Department d ON e.department_id = d.department_id
JOIN Location l ON d.location_id = l.location_id
WHERE l.city = 'Dallas';

/*8. Display all employees in sales or operation departments.*/
SELECT *
FROM Employee e
JOIN Department d ON e.department_id = d.department_id
WHERE name IN ('Sales', 'Operations');

/*CONDITIONAL STATEMENT */


/*1. Display the employee details with salary grades. Use conditional statement to 
create a grade column.*/
select*,
case 
when salary <200 then 'low '
when salary between 2000 and 5000 then 'medium'
else 'high'
end as grade
from EMPLOYEE


/*2. List out the number of employees grade wise. Use conditional statement to 
create a grade column.*/
select
case 
when salary <200 then 'low '
when salary between 2000 and 5000 then 'medium'
else 'high'
end as grade,
count(*) as total_employee
from employee  group by 
case 
when salary <200 then 'low '
when salary between 2000 and 5000 then 'medium'
else 'high'
end

/*3. Display the employee salary grades and the number of employees between 
2000 to 5000 range of salary.*/
select
case 
when salary <200 then 'low '
when salary between 2000 and 5000 then 'medium'
else 'high'
end as grade,
count(*) as total_employee
from employee where salary between 2000and 5000 group by 
case 
when salary <200 then 'low '
when salary between 2000 and 5000 then 'medium'
else 'high'
end

/*sub quary*/

/*1. Display the employees list who got the maximum salary.*/
select *from EMPLOYEE where SALARY=(select max(salary ) from employee)

/*2. Display the employees who are working in the sales department.*/
select*from EMPLOYEE where DEPARTMENT_ID = (select DEPARTMENT_ID from department where Department_Id = '100')

/*3. Display the employees who are working as 'Clerk'.*/
select *from EMPLOYEE where JOB_ID = (select JOB_ID from job where Designation  = 'clerk')

/*4. Display the list of employees who are living in 'Boston'.*/
SELECT * FROM Employee e
JOIN Department d ON e.department_id = d.department_id
JOIN Location l ON d.location_id = l.location_id
WHERE l.city = 'Boston';


/*5. Find out the number of employees working in the sales department.*/
SELECT COUNT(*) 
FROM Employee 
WHERE department_id = (
    SELECT department_id FROM Department WHERE  name = 'Sales'
);
select *from DEPARTMENT

/*6. Update the salaries of employees who are working as clerks on the basis of 
10%.*/ 
UPDATE Employee
SET salary = salary * 1.10
WHERE job_id = (
    SELECT job_id FROM Job WHERE DESIGNATION = 'Clerk'
);


/*7. Display the second highest salary drawing employee details.*/ 
SELECT TOP 1 * 
FROM Employee
WHERE salary < (SELECT MAX(salary) FROM Employee)
ORDER BY salary DESC;




/*8. List out the employees who earn more than every employee in department 30.*/
SELECT * FROM Employee
WHERE salary > ALL (
    SELECT salary FROM Employee WHERE department_id = 30
);

/*9. Find out which department has no employees.*/
SELECT * FROM Department d
WHERE NOT EXISTS (
    SELECT 1 FROM Employee e 
    WHERE e.department_id = d.department_id
);

/*10. Find out the employees who earn greater than the average salary for
their department.*/
SELECT * FROM Employee e
WHERE salary > (
    SELECT AVG(salary) 
    FROM Employee 
    WHERE department_id = e.department_id)