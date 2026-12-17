-- DAY 02 | Filtering rows with WHERE
-- Focus: Comparison operators, AND, OR, NOT Questions: 10

-- 01. Find employees whose salary is greater than 50000. [ ]
select * from employees where salary > 50000;

-- 02. Find employees aged 25 or younger. [ ]
select * from employees where age <= 25;

-- 03. List employees in department 1 whose salary is at least 70000. [ ]
select * from employees where department_id = 1 and salary >= 70000;

-- 04. Find employees who are not in the IT department (department_id is not 1). [ ]
-- select * from employees where department_id <> 1 or department_id is null;
select * from employees where department_id <> 1;

-- 05. Find customers located in Mumbai or Pune. [ ]
select * from customers where city in("Mumbai" , "Pune");

-- 06. Display orders whose status is Delivered. [ ]
select * from orders where order_status = "Delivered";

-- 07. Find products with stock_qty below 30. [ ]
select * from products where stock_qty < 30;

-- 08. Find employees with more than 5 years of experience and salary above 60000. [ ]
select * from employees where experience_years > 5 and salary > 60000;

-- 09. Find orders placed after 1 July 2024. [ ]
select * from orders where order_date > '2024-07-01';

-- 10. Find customers whose segment is Business and city is not Mumbai. [ ]
select * from customers where customer_segment = "Business" and city <> "Mumbai";


-- Day 2 Completed
