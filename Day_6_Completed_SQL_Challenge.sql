-- Focus: Grouped summaries and group filters Questions: 10

-- 01. Count employees in each department_id. [ ]
SELECT 
    COUNT(*) AS Employees_each_departments
FROM
    employees
GROUP BY department_id;


-- 02. Calculate average salary for each department_id. [ ]
SELECT 
    department_id, AVG(salary) AS Average_salary_department_id
FROM
    employees
GROUP BY department_id;

-- 03. Find the highest salary in each department_id. [ ]
SELECT 
    department_id, max(salary) AS Average_salary_department_id
FROM
    employees
GROUP BY department_id;

-- 04. Count customers in each city. [ ]
SELECT 
    city, COUNT(*)
FROM
    customers
GROUP BY city;

-- 05. Count orders by order_status. [ ]
SELECT 
    order_status, COUNT(*)
FROM
    orders
GROUP BY order_status;

-- 06. Calculate the number of orders placed in each sales_channel. [ ]
SELECT 
    sales_channel, COUNT(*)
FROM
    orders
GROUP BY sales_channel;

-- 07. Find the average unit_price of products in each category. [ ]
SELECT 
    category, AVG(unit_price)
FROM
    products
GROUP BY category;

-- 08. Show departments with more than one employee using HAVING. [ ]
SELECT 
    department_id, COUNT(department_id) morethan_one_emp
FROM
    employees
GROUP BY department_id
HAVING COUNT(department_id) > 1;

-- 09. Show cities having at least two customers. [ ]
SELECT 
    city, COUNT(*) AS At_least_2_customer
FROM
    customers
GROUP BY city
HAVING COUNT(*) >= 2;

-- 10. Find product categories whose total stock quantity exceeds 50. [ ]
SELECT 
    category, SUM(stock_qty)
FROM
    products
GROUP BY category
HAVING SUM(stock_qty) > 50;