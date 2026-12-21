-- DAY 05 | Aggregate functions
-- Focus: COUNT, SUM, AVG, MIN, MAX Questions: 10

-- 01. Count the total number of employees. [ ]
select count(*) as total_employee from employees;

-- 02. Calculate the average employee salary. [ ]
select avg(salary) as average_salary from employees;

-- 03. Find the highest and lowest employee salaries in one query. [ ]
select max(salary) as Highest_Salary , min(salary) as Lowest_Salary from employees ;

-- 04. Count the total number of customers. [ ]
select count(*) as Total_customer from customers;

-- 05. Calculate the total stock quantity across all products. [ ]
select sum(stock_qty) as Stock_Quantity from products;

-- 06. Find the average product list price. [ ]
select avg(unit_price) as Average_List_Price from products;

-- 07. Count how many orders exist in the orders table. [ ]
select count(*) as Total_Orders from orders;

-- 08. Find the earliest and latest order dates. [ ]
select min(order_date) as Earliest_date , max(order_date) as Latest_date from orders ;

-- 09. Calculate the total number of units sold across all order_items rows. [ ]
select sum(quantity) as total_sold_quantity from order_items;

-- 10. Calculate total delivered-order line revenue using quantity, unit_price, and discount_pct. [ ]

select
    sum(
        order_items.quantity * order_items.unit_price *
        (1 - order_items.discount_pct / 100)
    ) as total_revenue

from orders

join order_items
    on orders.order_id = order_items.order_id

where orders.order_status = 'Delivered';