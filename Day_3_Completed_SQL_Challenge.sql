-- DAY 03 | IN, BETWEEN, LIKE and NULL
-- Focus: Membership, ranges, patterns, NULL Questions: 10

-- 01. Find employees belonging to department IDs 1, 3, or 4 using IN. [ ]
select * from employees where department_id in (1 , 3 , 4);

-- 02. Find products priced between 500 and 15000 inclusive. [ ]
select * from products where unit_price  between 500 and 15000;

-- 03. Find employees whose names begin with the letter 'A'. [ ]
select * from employees where employee_name like 'A%';

-- 04. Find customers whose names contain the word 'Mart'. [ ]
select * from customers where customer_name like '%Mart%';

-- 05. Find orders whose status is either Cancelled or Returned. [ ]
select * from orders where order_status in ('Cancelled' , 'Returned');

-- 06. Find employees whose manager_id is NULL. [ ]
select * from employees where manager_id is null;

-- 07. Find employees whose manager_id is not NULL. [ ]
select * from employees where manager_id is not null;

-- 08. Find orders placed during calendar year 2024 using a date range. [ ]
select * from orders where order_date >= '2024-01-01' and order_date < '2025-01-01';

-- 09. Find products whose category is not Electronics or Furniture. [ ]
select * from products where category not in ('Electronics' , 'Furniture');

-- 10. Find employees whose city is Mumbai, Pune, or Thane and whose salary is between 40000 and 80000. [ ]
select * from employees where city in ('Mumbai' , 'Pune' , 'Thane') and salary between 40000 and 80000;