-- DAY 04 | Sorting, limiting and built-in functions
-- Focus: ORDER BY, LIMIT, string and numeric functions Questions: 10


-- 01. Display employees from highest salary to lowest salary. [ ]
select * from employees order by salary desc;

-- 02. Show the five most expensive products. [ ]
select * from products order by unit_price desc limit 5;

-- 03. List the three employees with the longest experience. [ ]
select * from employees order by experience_years desc limit 3;

-- 04. Display customers alphabetically by customer_name. [ ]
select * from customers order by customer_name asc;

-- 05. Show product_name in uppercase using UPPER(). [ ]
select upper(product_name) from products;

-- 06. Display each employee name and the number of characters in the name using CHAR_LENGTH(). [ ]
select employee_name , char_length(employee_name) as Character_length from employees;

-- 07. Show each product's unit_price rounded to the nearest hundred using an appropriate numeric expression. [ ]
select product_name , round(unit_price , -2) as unit_price from products;

-- 08. Display the five most recent orders by order_date. [ ]
select * from orders order by order_date desc limit 5;

-- 09. Show employee names after removing leading/trailing spaces using TRIM(). [ ]
select employee_name , trim(employee_name) as clean_employee_name from employees;

-- 10. Return the cheapest product and its price by sorting and limiting the result. [ ]
select * from products order by unit_price asc limit 1;