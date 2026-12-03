CREATE DATABASE IF NOT EXISTS join_practice;
USE join_practice;
CREATE TABLE departments (
department_id INT PRIMARY KEY,
department_name VARCHAR(50),
location VARCHAR(50)
);
CREATE TABLE employees (
employee_id INT PRIMARY KEY,
employee_name VARCHAR(50),
department_id INT,
salary DECIMAL(10,2),
manager_id INT,
FOREIGN KEY (department_id)
REFERENCES departments(department_id),
FOREIGN KEY (manager_id)
REFERENCES employees(employee_id)
);
INSERT INTO departments (department_id, department_name, location) VALUES
(10, 'IT', 'Noida'),
(20, 'HR', 'Delhi'),
(30, 'Sales', 'Noida'),
(40, 'Finance', 'Delhi'),
(50, 'Marketing', 'Gurugram');

INSERT INTO employees (employee_id, employee_name, department_id, salary, manager_id) VALUES
(101, 'Amit', 10, 65000, NULL),
(102, 'Neha', 10, 50000, 101),
(103, 'Ravi', 20, 45000, NULL),
(104, 'Priya', 20, 55000, 103),
(105, 'Karan', 30, 40000, NULL),
(106, 'Simran', NULL, 35000, 101),
(107, 'Anjali', 10, 65000, 101),
(108, 'Vikram', NULL, 42000, NULL);

select * from employees;


-- QUESTION 1
-- HR wants employees who belong to a department. Display their names and department names.
SELECT employee_name, department_name
FROM employees
INNER JOIN departments
ON employees.department_id = departments.department_id;


-- QUESTION 2
-- HR wants every employee, including those without a department.
SELECT employee_name, department_name
FROM employees
LEFT JOIN departments
ON employees.department_id = departments.department_id;


-- QUESTION 3
-- Management wants every department, including empty departments, with employee names.
SELECT department_name, employee_name
FROM employees
RIGHT JOIN departments
ON employees.department_id = departments.department_id;


-- QUESTION 4
-- Find employees who have not been assigned any department.
SELECT *
FROM employees
WHERE department_id IS NULL;


-- QUESTION 5 
-- Find departments that have no employees.
SELECT departments.department_name
FROM departments
LEFT JOIN employees
ON departments.department_id = employees.department_id
WHERE employees.employee_id IS NULL;


-- QUESTION 6
-- Find employees working in Noida-based departments.
SELECT employees.employee_name, departments.department_name
FROM employees
INNER JOIN departments
ON employees.department_id = departments.department_id
WHERE departments.location = 'Noida';


-- QUESTION 7 
-- Find IT employees earning more than 55,000.
SELECT employees.employee_name , employees.salary
from employees
inner join departments 
on employees.department_id = departments.department_id
where departments.department_name = 'IT'
and employees.salary > 55000;


-- QUESTION 8 
-- Show employee names, department names and salaries, highest salary first.
SELECT employees.employee_name , departments.department_name , employees.salary
from employees 
inner join departments
on employees.department_id = departments.department_id
order by employees.salary desc;


-- QUESTION 9 
-- Display every possible employee-department pairing for a planning exercise.
SELECT employees.employee_name , departments.department_name
from employees
cross join departments;


-- QUESTION 10
-- Show all employees and departments, including unmatched records on both sides.

SELECT employees.employee_name , departments.department_name
from employees
left join departments 
on employees.department_id = departments.department_id
UNION 
select employees.employee_name , departments.department_name 
from employees 
right join departments 
on employees.department_id = departments.department_id


-- QUESTION 11
-- Count employees in each department, including empty departments.
SELECT departments.department_name, COUNT(employees.employee_id) AS total_employees
FROM departments
LEFT JOIN employees
ON departments.department_id = employees.department_id
GROUP BY departments.department_name;


-- QUESTION 12 
-- Calculate each department’s total salary expense, showing zero for empty departments.

SELECT departments.department_name,
ifnull(sum(employees.salary),0) as total_salary
from departments
left join employees
on departments.department_id = employees.department_id
group by departments.department_name;


-- QUESTION 13
-- Find departments with at least two employees.

SELECT departments.department_name , count(employees.employee_id) as total_employees
from departments 
inner join employees
on departments.department_id = employees.department_id
group by departments.department_name
having count(employees.employee_id) >=2;


-- QUESTION 14
-- Find the average salary for each department with employees.

SELECT departments.department_name , avg(employees.salary) as average_salary
from departments
inner join employees
on departments.department_id = employees.department_id
group by departments.department_name;


-- QUESTION 15
-- Find the highest-paid employee(s) in each department, including ties.

SELECT EMPLOYEES.EMPLOYEE_NAME , DEPARTMENTS.DEPARTMENT_NAME , EMPLOYEES.SALARY
from employees
inner join departments
on employees.department_id = departments.department_id
where employees.salary in (
		select max(salary)
        from employees
        group by department_id
);


-- QUESTION 16
-- Find employees earning more than their department average.

SELECT employee_name , salary , department_id
from employees 
where salary > (
	select avg(salary)
    from employees as e
    where e.department_id = employees.department_id
);


-- QUESTION 17
-- Display every employee with their manager name, including employees without a manager.

SELECT employees.employee_name as employee,
managers.employee_name as manager
from employees
left join employees as managers 
on employees.manager_id = managers.employee_id


-- QUESTION 18
-- Find pairs of employees working in the same department without duplicate or reversed pairs.

SELECT employees.employee_name as employee1,
managers.employee_name as employee2,
employees.department_id
from employees
inner join employees as managers
on employees.department_id = managers.department_id
and employees.employee_id < managers.employee_id;


-- QUESTION 19
-- Show all departments and only employees earning over 50,000, retaining departments with no qualifying employee.

SELECT departments.department_name , employees.employee_name , employees.salary
from departments
left join employees
on departments.department_id = employees.department_id
and employees.salary > 50000;


-- QUESTTION 20
-- Find managers with at least two direct reports.

SELECT managers.employee_name as manager_name,
count(employees.employee_id) as total_employees
from employees 
inner join employees as managers
on employees.manager_id = managers.employee_id
group by managers.employee_name
having count(employees.employee_id) >= 2;