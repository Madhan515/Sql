create database college_management;

show databases;

use college_management;

create database student_records;

show databases;

drop database student_records;

show databases;

use college_management;
create table students (
std_id int primary key,
std_name varchar(20),
age int,
gender varchar(55),
department varchar(56),
city varchar(200),
marks decimal,
admission_date date );

ALTER TABLE students
MODIFY std_name VARCHAR(100),
MODIFY gender VARCHAR(100),
MODIFY department VARCHAR(100),
MODIFY city VARCHAR(255),
MODIFY marks DECIMAL(10,2) ;

desc students;

show databases;

create table teachers (
teacher_id int primary key,
teacher_name varchar(20),
subject varchar(5),
salary decimal,
department varchar(5) );

desc teachers;

show databases;

desc students;
select * from students;
INSERT INTO students VALUES (1, 'Arun', 20, 'Male', 'CSE', 'Chennai', 85.50, '2026-06-10');
INSERT INTO students VALUES (2, 'Priya', 19, 'Female', 'IT', 'Coimbatore', 92.00, '2026-06-12');

INSERT INTO students VALUES (3, 'Karthik', 21, 'Male', 'ECE', 'Madurai', 78.50, '2026-06-15');
INSERT INTO students VALUES (4, 'Divya', 20, 'Female', 'CSE', 'Salem', 88.00, '2026-06-18');
INSERT INTO students VALUES (5, 'Rahul', 22, 'Male', 'EEE', 'Trichy', 75.00, '2026-06-20');
INSERT INTO students VALUES (6, 'Sneha', 19, 'Female', 'IT', 'Chennai', 95.50, '2026-06-22');
INSERT INTO students VALUES (7, 'Vijay', 21, 'Male', 'MECH', 'Erode', 80.00, '2026-06-25');
INSERT INTO students VALUES (8, 'Anitha', 20, 'Female', 'CSE', 'Salem', 89.50, '2026-06-28');
INSERT INTO students VALUES (9, 'Suresh', 22, 'Male', 'ECE', 'Madurai', 72.00, '2026-07-01');
INSERT INTO students VALUES (10, 'Meena', 19, 'Female', 'IT', 'Chennai', 91.00, '2026-07-05');

select * from students;


select * from students;
select std_name from students;
select std_name,marks from students;
select std_id,std_name,department from students;
select distinct department from students;
select distinct city from students;
select distinct department,city from students;
select  std_name As name from students;
select marks As Std_marks from students;

select* from students where department = "CSE";
select * from students where marks > 80;
select * from students where age = 20;
select * from students where marks <= 75;
select * from students where department != "CSE";
select * from students where marks between 70 AND 90;
select * from students where marks >= 80 And department = "CSE";
select * from students where city IN ("Bangalore,Mysore");
select * from students where city != "Hyderabad";
select * from students where gender = "female" AND marks >= 85;

select * from students where std_name like "A%";
select * from students where std_name like "%a";
select * from students where std_name like "%an%";
select * from students where std_name like "_____";
select * from students where department in ('CSE','ECE','ISE');
select * from students where city IN ("Bangalore,chennai,Hyderabad");
select * from students where marks between 70 AND 90;
select * from students where age between 19 AND 21;
select * from students where std_name NOT like "P%";
select * from students where marks not between 60 AND 80;

select * from students order by std_name asc ; 
select * from students order by marks desc; 
select * from students order by age asc ; 
select * from students order by department asc;
select * from students order by marks desc limit 3;
select * from students order by marks  asc limit 1; 
select * from students limit 5;
select * from students order by marks desc limit 5 ;
select * from students where department = "CSE" And marks limit 3;
select * from students order by department asc , marks desc;

select * from students;

SET SQL_SAFE_UPDATES = 0;
UPDATE students SET marks = 90 WHERE std_id = 5;
UPDATE students SET city = 'Bangalore' WHERE std_id = 6;
UPDATE students
SET marks = marks + 5 WHERE department = 'CSE';
update students set department = 'CSE' where std_id = 5;
update students set age = 21 where age = 20;
update students set city = 'Bangalore' where city = 'Mysore';
update students set marks = marks + 10 where marks < 70;
update students set department = "EEE" where std_id = 5;

delete from students where std_id = 10;
delete from students where department = "CIVIL";
delete from students where marks < 40;
delete from students where city = "Pune";
delete from students where age > 22;
select * from students;
delete from students;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL
);
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    age INT CHECK (age >= 18),
    salary DECIMAL(10,2) DEFAULT 15000,
    department_id INT,
    FOREIGN KEY (department_id)
    REFERENCES departments(department_id)
);
INSERT INTO departments VALUES
(1, 'CSE'),
(2, 'ECE'),
(3, 'ISE');

SHOW TABLES;
desc students;

alter table students add email varchar(100);
alter table students add phone_no varchar(20);
alter table students modify std_name  varchar(100);
alter table students modify marks decimal(5,2);
alter table students rename column city to  std_city;
alter table students drop column phone_no;
alter table students rename to college_std;
alter table college_std rename to students;

desc students;
INSERT INTO students
(std_id, std_name, age, gender, department, std_city, marks, admission_date, email)
VALUES
(1, 'Arun', 20, 'Male', 'CSE', 'Chennai', 85.50, '2026-06-10', 'arun@gmail.com'),
(2, 'Priya', 19, 'Female', 'IT', 'Coimbatore', 92.00, '2026-06-12', 'priya@gmail.com'),
(3, 'Karthik', 21, 'Male', 'ECE', 'Madurai', 78.50, '2026-06-15', 'karthik@gmail.com'),
(4, 'Divya', 20, 'Female', 'CSE', 'Salem', 88.00, '2026-06-18', 'divya@gmail.com'),
(5, 'Rahul', 22, 'Male', 'EEE', 'Trichy', 75.00, '2026-06-20', 'rahul@gmail.com'),
(6, 'Sneha', 19, 'Female', 'IT', 'Chennai', 95.50, '2026-06-22', 'sneha@gmail.com'),
(7, 'Vijay', 21, 'Male', 'MECH', 'Erode', 80.00, '2026-06-25', 'vijay@gmail.com'),
(8, 'Anitha', 20, 'Female', 'CSE', 'Salem', 89.50, '2026-06-28', 'anitha@gmail.com'),
(9, 'Suresh', 22, 'Male', 'ECE', 'Madurai', 72.00, '2026-07-01', 'suresh@gmail.com'),
(10, 'Meena', 19, 'Female', 'IT', 'Chennai', 91.00, '2026-07-05', 'meena@gmail.com');

select* from students;

USE college_management;
select count(*) As total_students from students;
select avg(marks) AS average_marks from students;
select max(marks) AS highest_marks from students;
select min(marks) AS lowest_marks from students;
select sum(marks) AS total_student from students;
select count(*) AS total_Student from students where department = 'CSE' ;
select avg(age) AS avg_age from students;
select avg(marks) AS female_ave from students where gender = 'female';
select count(*) AS no_student from students where city = "Bangalore";
select max(marks) - min(marks) AS mark from students;

select count(*) As each_dprt from students group by department;
select avg(marks) As avg_marks from students group by department;
select max(marks) As high_marks from students group by department;
select min(marks) As low_marks from students group by department;
select sum(marks) As total_marks from students group by department;
SELECT gender, COUNT(*) AS total_students FROM students GROUP BY gender;
select city, count(*) As total_std from students group by city;
select avg(age) AS Avg_age from students group by department;
select city, count(*) As total_std from students group by city;
select gender, avg(marks) As avg_marks from students group by gender;


use college_management;
select department, count(*) As total_std from students group by department having count(*) > 2;
select department, avg(marks) As avg_marks from students group by department having avg(marks) > 80;
select city, count(*) As city_std from students group by city having count(*) > 1;
select department, max(marks) As high_marks from students group by department having max(marks) > 90;
select department, sum(marks) As total_marks from students group by department having sum(marks) > 200;
select gender, avg(marks) As avg_marks from students group by gender having avg(marks) > 80;
SELECT department,COUNT(*) AS total_students,AVG(marks) AS average_marks FROM students GROUP BY department HAVING COUNT(*) >= 3 AND AVG(marks) > 75;

use college_management;

create database departments;
use departments;
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50),
    hod_name VARCHAR(100)
);

INSERT INTO departments VALUES
(1, 'CSE', 'Mr. Kumar'),
(2, 'ECE', 'Mrs. Lakshmi'),
(3, 'ISE', 'Mr. Raj'),
(4, 'MECH', 'Mr. Anand'),
(5, 'CIVIL', 'Mrs. Priya');

CREATE TABLE student_courses (
    course_id INT PRIMARY KEY,
    student_id INT,
    course_name VARCHAR(100),
    fee DECIMAL(10,2)
);

INSERT INTO student_courses VALUES
(201, 101, 'Java', 5000),
(202, 102, 'Python', 4500),
(203, 103, 'Java', 5000),
(204, 104, 'Web Development', 6000),
(205, 106, 'Python', 4500),
(206, 101, 'SQL', 3000);

DESC students;

ALTER TABLE students
ADD department_id INT;

UPDATE students
SET department_id = CASE department
    WHEN 'CSE' THEN 1
    WHEN 'ECE' THEN 2
    WHEN 'IT' THEN 3
    WHEN 'MECH' THEN 4
    WHEN 'EEE' THEN 5
END
WHERE std_id > 0;
SELECT * FROM students;
SELECT s.std_name, d.department_name
FROM students s
INNER JOIN departments d
ON s.department_id = d.department_id;
SELECT s.std_id, s.std_name, d.hod_name
FROM students s
INNER JOIN departments d
ON s.department_id = d.department_id;
SELECT s.*
FROM students s
INNER JOIN departments d
ON s.department_id = d.department_id
WHERE d.department_name = 'CSE';
SELECT
    s.std_id,
    s.std_name,
    s.age,
    s.gender,
    s.city,
    d.department_id,
    d.department_name,
    d.hod_name
FROM students s
INNER JOIN departments d
ON s.department_id = d.department_id;
SELECT
    s.std_id,
    s.std_name,
    d.department_name
FROM students s
INNER JOIN departments d
ON s.department_id = d.department_id
WHERE d.department_name IN ('ECE', 'ISE');

SELECT s.std_id, s.std_name, d.department_name
FROM students s
LEFT JOIN departments d
ON s.department_id = d.department_id;

SELECT
    s.std_id,
    s.std_name,
    s.department,
    s.department_id,
    d.department_name,
    d.hod_name
FROM students s
LEFT JOIN departments d
ON s.department_id = d.department_id;

SELECT s.std_id, s.std_name, s.department_id
FROM students s
LEFT JOIN departments d
ON s.department_id = d.department_id
WHERE d.department_id IS NULL;

SELECT
    s.std_id,
    s.std_name,
    d.department_name,
    d.hod_name
FROM students s
LEFT JOIN departments d
ON s.department_id = d.department_id;


SELECT
    d.department_id,
    d.department_name,
    s.std_id,
    s.std_name
FROM students s
RIGHT JOIN departments d
ON s.department_id = d.department_id;

select d.department_id, d.department_name, d.hod_name, s.std_name from students s right join departments d on s.department_id = d.department_id;
select 
	d.department_id,
    d.department_name,
    d.hod_name
from students s right join departments d 
on s.department_id = d.department_id
where s.std_id = null;

select 
	d.department_name,
    count(s.std_id) AS total_student 
from students s 
right join departments d 
on s.department_id = d.department_id 
group by d.department_id, d.department_name;


SELECT * FROM students;

SELECT * FROM student_courses;

select 
	s.std_name,
	sc.course_name
from students s
inner join student_courses sc
on s.std_id = sc.student_id;

select 
	student_id,
    course_name,
    fee
from student_courses
where student_id = 101;

SELECT
    s.std_id,
    s.std_name,
    sc.course_name
FROM students s
INNER JOIN student_courses sc
ON s.std_id = sc.student_id
WHERE sc.course_name = 'Java';

SELECT
    s.std_name,
    sc.course_name,
    sc.fee
FROM students s
INNER JOIN student_courses sc
ON s.std_id = sc.student_id;

SELECT
    s.std_id,
    s.std_name,
    COUNT(sc.course_id) AS total_courses
FROM students s
INNER JOIN student_courses sc
ON s.std_id = sc.student_id
GROUP BY s.std_id, s.std_name
HAVING COUNT(sc.course_id) > 1;

SELECT
    s.std_id,
    s.std_name,
    SUM(sc.fee) AS total_fee
FROM students s
INNER JOIN student_courses sc
ON s.std_id = sc.student_id
GROUP BY s.std_id, s.std_name;

SELECT
    s.std_id,
    s.std_name
FROM students s
LEFT JOIN student_courses sc
ON s.std_id = sc.student_id
WHERE sc.student_id IS NULL;


select 
	s.std_name,
    d.department_name,
    sc.course_name
from students s
inner join departments d
on s.department_id = d.department_id
inner join student_courses sc
on s.std_id = sc.student_id;

select
	s.std_name,
    d.hod_name,
    sc.fee
from students s 
inner join departments d
on s.department_id = d.department_id
inner join student_courses sc
on s.std_id = sc.student_id;

select
	s.std_id,
    s.std_name,
    d.department_name,
    sc.course_name
from students s
inner join departments d
on s.department_id = d.department_id
inner join student_courses sc
on s.std_id = sc.student_id
where d.department_name = 'CSE'
And sc.course_name = 'Java';

select 
	d.department_name,
    count(sc.course_id) AS total_enrolled
from students s
inner join departments d
on s.department_id = d.department_id
inner join student_courses sc
on s.std_id = sc.course_id
group by d.department_id, d.department_name;

select
	s.std_id,
    s.std_name,
    sc.course_name,
    sc.fee
from students s
inner join student_courses sc
on s.std_id = sc.course_id
where sc.fee > 4000;

SELECT
    d.department_name,
    SUM(sc.fee) AS total_fees
FROM students s
INNER JOIN departments d
    ON s.department_id = d.department_id
INNER JOIN student_courses sc
    ON s.std_id = sc.student_id
GROUP BY d.department_id, d.department_name;


USE college_management;

-- 1. All student details with department information
SELECT s.*, d.department_name, d.hod_name
FROM students s
LEFT JOIN departments d
ON s.department_id = d.department_id;

-- 2. Student names with enrolled courses
SELECT s.std_id, s.std_name, sc.course_name
FROM students s
INNER JOIN student_courses sc
ON s.std_id = sc.student_id;

-- 3. Students not enrolled in any course
SELECT s.std_id, s.std_name
FROM students s
LEFT JOIN student_courses sc
ON s.std_id = sc.student_id
WHERE sc.student_id IS NULL;

-- 4. Departments without students
SELECT d.department_id, d.department_name, d.hod_name
FROM departments d
LEFT JOIN students s
ON d.department_id = s.department_id
WHERE s.std_id IS NULL;

-- 5. Total students in each department
SELECT d.department_name, COUNT(s.std_id) AS total_students
FROM departments d
LEFT JOIN students s
ON d.department_id = s.department_id
GROUP BY d.department_id, d.department_name;

-- 6. Total course fees collected by each department
SELECT d.department_name, COALESCE(SUM(sc.fee), 0) AS total_fees
FROM departments d
LEFT JOIN students s
ON d.department_id = s.department_id
LEFT JOIN student_courses sc
ON s.std_id = sc.student_id
GROUP BY d.department_id, d.department_name;

-- 7. Department with the highest number of students
SELECT d.department_name, COUNT(s.std_id) AS total_students
FROM departments d
LEFT JOIN students s
ON d.department_id = s.department_id
GROUP BY d.department_id, d.department_name
ORDER BY total_students DESC
LIMIT 1;

-- 8. Department with the highest average marks
SELECT d.department_name, ROUND(AVG(s.marks), 2) AS average_marks
FROM departments d
INNER JOIN students s
ON d.department_id = s.department_id
GROUP BY d.department_id, d.department_name
ORDER BY average_marks DESC
LIMIT 1;

-- 9. Top five students
SELECT s.std_id, s.std_name, d.department_name, s.marks
FROM students s
INNER JOIN departments d
ON s.department_id = d.department_id
ORDER BY s.marks DESC
LIMIT 5;

-- 10. Complete student course report
SELECT s.std_name, d.department_name, d.hod_name,
       sc.course_name, sc.fee
FROM students s
INNER JOIN departments d
ON s.department_id = d.department_id
INNER JOIN student_courses sc
ON s.std_id = sc.student_id
ORDER BY s.std_name;




-- 1. Create database
CREATE DATABASE company_management;

-- 2. Select database
USE company_management;

-- 3. Create employees table
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    age INT,
    gender VARCHAR(10),
    department VARCHAR(50),
    salary DECIMAL(10,2),
    city VARCHAR(100)
);

-- 4. Insert 10 employee records
INSERT INTO employees VALUES
(1, 'Arun', 25, 'Male', 'IT', 35000, 'Chennai'),
(2, 'Priya', 24, 'Female', 'HR', 30000, 'Coimbatore'),
(3, 'Karthik', 28, 'Male', 'IT', 45000, 'Madurai'),
(4, 'Divya', 26, 'Female', 'Finance', 40000, 'Salem'),
(5, 'Rahul', 30, 'Male', 'Marketing', 38000, 'Trichy'),
(6, 'Sneha', 23, 'Female', 'IT', 32000, 'Chennai'),
(7, 'Vijay', 29, 'Male', 'HR', 42000, 'Erode'),
(8, 'Anitha', 27, 'Female', 'Finance', 36000, 'Salem'),
(9, 'Suresh', 31, 'Male', 'Marketing', 50000, 'Madurai'),
(10, 'Meena', 25, 'Female', 'IT', 39000, 'Coimbatore');

-- 5. Display all employees
SELECT * FROM employees;

-- 6. Display employee names and salaries
SELECT employee_name, salary FROM employees;

-- 7. Display unique departments
SELECT DISTINCT department FROM employees;

-- 8. Display IT department employees
SELECT * FROM employees
WHERE department = 'IT';




USE company_management;

-- 1. Salary greater than 30000
SELECT * FROM employees
WHERE salary > 30000;

-- 2. Salary less than 50000
SELECT * FROM employees
WHERE salary < 50000;

-- 3. Salary exactly 40000
SELECT * FROM employees
WHERE salary = 40000;

-- 4. IT employees with salary above 35000
SELECT * FROM employees
WHERE department = 'IT'
AND salary > 35000;

-- 5. Employees working in HR or Finance
SELECT * FROM employees
WHERE department = 'HR'
OR department = 'Finance';

-- 6. Employees not working in IT
SELECT * FROM employees
WHERE NOT department = 'IT';

-- 7. Employees aged between 22 and 30
SELECT * FROM employees
WHERE age BETWEEN 22 AND 30;



-- 1. Select database
USE company_management;

-- 2. Create customers table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    age INT,
    gender VARCHAR(10),
    city VARCHAR(100),
    registration_date DATE
);

-- 3. Insert 10 customer records
INSERT INTO customers VALUES
(1, 'Arun', 22, 'Male', 'Bangalore', '2026-01-10'),
(2, 'Priya', 25, 'Female', 'Chennai', '2026-01-12'),
(3, 'Anitha', 28, 'Female', 'Mysore', '2026-01-15'),
(4, 'Karan', 24, 'Male', 'Mumbai', '2026-02-01'),
(5, 'Meena', 21, 'Female', 'Chennai', '2026-02-05'),
(6, 'Anand', 30, 'Male', 'Bangalore', '2026-02-10'),
(7, 'Divya', 26, 'Female', 'Mysore', '2026-02-15'),
(8, 'Rahul', 32, 'Male', 'Mumbai', '2026-03-01'),
(9, 'Asha', 23, 'Female', 'Chennai', '2026-03-05'),
(10, 'Manoj', 29, 'Male', 'Mangalore', '2026-03-10');

-- 4. Display all customers
SELECT * FROM customers;

-- 5. Names starting with A
SELECT * FROM customers
WHERE customer_name LIKE 'A%';

-- 6. Names ending with a
SELECT * FROM customers
WHERE customer_name LIKE '%a';

-- 7. Names containing an
SELECT * FROM customers
WHERE customer_name LIKE '%an%';

-- 8. Customers from selected cities
SELECT * FROM customers
WHERE city IN ('Bangalore', 'Mysore', 'Chennai');

-- 9. Customers aged between 20 and 30
SELECT * FROM customers
WHERE age BETWEEN 20 AND 30;

-- 10. Cities starting with M
SELECT * FROM customers
WHERE city LIKE 'M%';




-- 1. Select database
USE company_management;

-- 2. Create products table
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock_quantity INT
);

-- 3. Insert 10 product records
INSERT INTO products VALUES
(1, 'Laptop', 'Electronics', 55000, 8),
(2, 'Smartphone', 'Electronics', 25000, 15),
(3, 'Headphones', 'Electronics', 2500, 25),
(4, 'Keyboard', 'Electronics', 1200, 5),
(5, 'Mouse', 'Electronics', 800, 30),
(6, 'Office Chair', 'Furniture', 7500, 7),
(7, 'Study Table', 'Furniture', 6000, 12),
(8, 'Backpack', 'Accessories', 1500, 9),
(9, 'Watch', 'Accessories', 3500, 18),
(10, 'Printer', 'Electronics', 12000, 4);

-- 4. Display all products
SELECT * FROM products;

-- 5. Sort by price ascending
SELECT * FROM products
ORDER BY price ASC;

-- 6. Sort by price descending
SELECT * FROM products
ORDER BY price DESC;

-- 7. Display 5 most expensive products
SELECT * FROM products
ORDER BY price DESC
LIMIT 5;

-- 8. Products with stock less than 10
SELECT * FROM products
WHERE stock_quantity < 10;

-- 9. Display 3 cheapest products
SELECT * FROM products
ORDER BY price ASC
LIMIT 3;

-- 10. Electronics products sorted by price
SELECT * FROM products
WHERE category = 'Electronics'
ORDER BY price ASC;



-- 1. Create Database
CREATE DATABASE sales_management;

-- 2. Select Database
USE sales_management;

-- 3. Create Sales Table
CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    quantity INT,
    price DECIMAL(10,2),
    sale_date DATE
);

-- 4. Insert 15 Sales Records
INSERT INTO sales VALUES
(1, 'Laptop', 'Electronics', 2, 55000, '2026-01-01'),
(2, 'Mobile', 'Electronics', 3, 25000, '2026-01-02'),
(3, 'Headphones', 'Electronics', 5, 2500, '2026-01-03'),
(4, 'Keyboard', 'Electronics', 10, 1200, '2026-01-04'),
(5, 'Office Chair', 'Furniture', 4, 7500, '2026-01-05'),
(6, 'Study Table', 'Furniture', 5, 12000, '2026-01-06'),
(7, 'Sofa', 'Furniture', 2, 30000, '2026-01-07'),
(8, 'Backpack', 'Accessories', 10, 1500, '2026-01-08'),
(9, 'Watch', 'Accessories', 8, 3500, '2026-01-09'),
(10, 'Shoes', 'Fashion', 6, 2500, '2026-01-10'),
(11, 'T-Shirt', 'Fashion', 20, 800, '2026-01-11'),
(12, 'Printer', 'Electronics', 3, 12000, '2026-01-12'),
(13, 'Dining Table', 'Furniture', 3, 18000, '2026-01-13'),
(14, 'Smart Watch', 'Electronics', 4, 8000, '2026-01-14'),
(15, 'Jacket', 'Fashion', 5, 3000, '2026-01-15');

-- 5. Display All Sales Records
SELECT * FROM sales;

-- 6. Display Total Number of Sales
SELECT COUNT(*) AS total_sales
FROM sales;

-- 7. Calculate Total Quantity Sold
SELECT SUM(quantity) AS total_quantity_sold
FROM sales;

-- 8. Calculate Average Product Price
SELECT AVG(price) AS average_price
FROM sales;

-- 9. Find Highest Product Price
SELECT MAX(price) AS highest_price
FROM sales;

-- 10. Find Lowest Product Price
SELECT MIN(price) AS lowest_price
FROM sales;

-- 11. Calculate Total Sales Amount Category-wise
SELECT
    category,
    SUM(quantity * price) AS total_sales_amount
FROM sales
GROUP BY category;

-- 12. Display Number of Sales in Each Category
SELECT
    category,
    COUNT(*) AS number_of_sales
FROM sales
GROUP BY category;

-- 13. Display Categories with Sales Amount Greater Than 50000
SELECT
    category,
    SUM(quantity * price) AS total_sales_amount
FROM sales
GROUP BY category
HAVING SUM(quantity * price) > 50000;

