-- DAY 01 | SQL foundations: SELECT and output shaping
-- Focus: SELECT, column selection, aliases, DISTINCT Questions: 10
-- 01. Display every column and every row from the employees table. [ ]
-- 02. Display only employee_name, department_id, and salary for all employees. [ ]
-- 03. Show each department_id only once from employees. [ ]
-- 04. Display employee names with the alias staff_name and salary with the alias monthly_salary. [ ]
-- 05. List all product names and their categories. [ ]
-- 06. Show customer_name and city for every customer. [ ]
-- 07. Display order_id, order_date, and order_status from orders. [ ]
-- 08. Show product_name and unit_price, naming the price column list_price. [ ]
-- 09. Display the unique sales channels used in orders. [ ]
-- 10. Create a simple employee directory showing employee_id, employee_name, city, and experience_years. [ ]

-- Question 1
select * from employees;

-- Question 2
select * from employees;
select employee_name , department_id , salary from employees;

-- Question 3
select * from employees;
select distinct department_id from employees;

-- Question 4
select * from employees;
select employee_name as staff_name  , salary as monthly_salary from employees;

-- Question 5
select * from products;
select product_name , category from products;

-- Question 6 
select * from customers;
select customer_name , city from customers;

-- Question 7
select * from orders;
select order_id , order_date , order_status from orders;

-- Question 8 
select * from products;
select product_name , unit_price as list_price from products;



-- Question 9
 select * from orders;
 select distinct sales_channel from orders;
 
 -- Question 10 
 select * from employees;
 
 SELECT 
    employee_id, employee_name, city, experience_years
FROM
    employees;
    
 