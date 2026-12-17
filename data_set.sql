CREATE DATABASE IF NOT EXISTS ajito_company;
USE ajito_company;

CREATE TABLE departments (
 department_id INT PRIMARY KEY,
 department_name VARCHAR(40) NOT NULL,
 location VARCHAR(40)
);

INSERT INTO departments VALUES
(1,'IT','Mumbai'),(2,'HR','Mumbai'),(3,'Sales','Pune'),
(4,'Finance','Mumbai'),(5,'Marketing','Thane');

CREATE TABLE employees (
 employee_id INT PRIMARY KEY,
 employee_name VARCHAR(60) NOT NULL,
 age INT,
 gender VARCHAR(10),
 department_id INT,
 manager_id INT NULL,
 salary DECIMAL(10,2),
 experience_years INT,
 hire_date DATE,
 city VARCHAR(40),
 FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

INSERT INTO employees VALUES
(101,'Rahul Sharma',24,'Male',1,103,35000,2,'2023-06-12','Mumbai'),
(102,'Priya Shah',27,'Female',2,106,45000,4,'2021-03-08','Thane'),
(103,'Amit Patel',31,'Male',1,NULL,85000,9,'2017-01-15','Mumbai'),
(104,'Sneha Joshi',25,'Female',3,107,32000,1,'2024-02-01','Pune'),
(105,'Karan Mehta',32,'Male',1,103,75000,8,'2018-09-20','Mumbai'),
(106,'Neha Desai',30,'Female',2,NULL,68000,7,'2019-04-11','Mumbai'),
(107,'Rohan Kulkarni',29,'Male',3,NULL,72000,6,'2020-07-06','Pune'),
(108,'Isha Nair',26,'Female',5,110,42000,3,'2022-11-14','Thane'),
(109,'Vikas Rao',35,'Male',4,NULL,90000,11,'2015-05-25','Mumbai'),
(110,'Meera Iyer',33,'Female',5,NULL,78000,9,'2017-08-17','Thane'),
(111,'Arjun Singh',23,'Male',3,107,28000,1,'2024-06-03','Nashik'),
(112,'Pooja Verma',28,'Female',4,109,58000,5,'2020-10-19','Mumbai');


CREATE TABLE customers (
 customer_id INT PRIMARY KEY,
 customer_name VARCHAR(60),
 city VARCHAR(40),
 signup_date DATE,
 customer_segment VARCHAR(20)
);

INSERT INTO customers VALUES
(201,'Aarav Stores','Mumbai','2023-01-10','Business'),
(202,'Bright Mart','Pune','2023-03-15','Business'),
(203,'Cedar Home','Thane','2023-05-21','Consumer'),
(204,'Disha Traders','Nashik','2023-07-09','Business'),
(205,'Esha Retail','Mumbai','2024-01-12','Consumer'),
(206,'Fresh Basket','Pune','2024-02-18','Consumer'),
(207,'Green Corner','Nagpur','2024-04-02','Business'),
(208,'Harbor Shop','Thane','2024-06-25','Consumer'),
(209,'Indigo Mart','Mumbai','2024-08-13','Business'),
(210,'Jade Living','Nashik','2024-10-05','Consumer');

select * from customers;

CREATE TABLE products (
 product_id INT PRIMARY KEY,
 product_name VARCHAR(60),
 category VARCHAR(40),
 unit_price DECIMAL(10,2),
 cost_price DECIMAL(10,2),
 stock_qty INT
);

INSERT INTO products VALUES
(301,'Laptop Pro','Electronics',65000,52000,18),
(302,'Wireless Mouse','Electronics',900,400,120),
(303,'Office Chair','Furniture',8500,5700,35),
(304,'Study Desk','Furniture',12000,8500,16),
(305,'Notebook Pack','Stationery',250,120,300),
(306,'Pen Set','Stationery',180,70,250),
(307,'Smartphone X','Electronics',28000,22000,24),
(308,'Desk Lamp','Home',1500,800,42),
(309,'Water Bottle','Home',500,180,90),
(310,'Monitor 24','Electronics',14000,10500,12);


CREATE TABLE orders (
 order_id INT PRIMARY KEY,
 customer_id INT,
 order_date DATE,
 order_status VARCHAR(20),
 sales_channel VARCHAR(20),
 FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO orders VALUES
(401,201,'2024-01-05','Delivered','Online'),
(402,202,'2024-01-18','Delivered','Store'),
(403,203,'2024-02-02','Cancelled','Online'),
(404,204,'2024-02-14','Delivered','Online'),
(405,201,'2024-03-09','Delivered','Store'),
(406,205,'2024-03-22','Returned','Online'),
(407,206,'2024-04-11','Delivered','Online'),
(408,207,'2024-05-03','Delivered','Store'),
(409,208,'2024-05-19','Pending','Online'),
(410,209,'2024-06-07','Delivered','Online'),
(411,210,'2024-07-16','Delivered','Store'),
(412,202,'2024-08-04','Delivered','Online'),
(413,203,'2024-09-12','Delivered','Online'),
(414,205,'2024-10-21','Delivered','Store'),
(415,201,'2024-11-08','Delivered','Online'),
(416,206,'2024-12-02','Delivered','Online'),
(417,207,'2025-01-14','Delivered','Store'),
(418,208,'2025-02-20','Cancelled','Online'),
(419,209,'2025-03-06','Delivered','Online'),
(420,210,'2025-04-17','Delivered','Store');


CREATE TABLE order_items (
 order_item_id INT PRIMARY KEY,
 order_id INT,
 product_id INT ,
  quantity INT,
 unit_price DECIMAL(10,2),
 discount_pct DECIMAL(5,2),
 FOREIGN KEY (order_id) REFERENCES orders(order_id),
 FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO order_items VALUES
(501,401,301,1,65000,5),(502,401,302,2,900,0),
(503,402,303,2,8500,10),(504,402,305,10,250,0),
(505,403,307,1,28000,0),(506,404,304,1,12000,5),
(507,404,306,20,180,0),(508,405,307,2,28000,8),
(509,406,301,1,65000,0),(510,407,305,30,250,5),
(511,407,306,25,180,0),(512,408,308,5,1500,0),
(513,409,310,2,14000,0),(514,410,301,1,65000,3),
(515,410,303,1,8500,0),(516,411,309,12,500,10),
(517,412,307,1,28000,5),(518,412,302,5,900,0),
(519,413,304,2,12000,8),(520,414,305,50,250,10),
(521,415,310,3,14000,5),(522,415,308,4,1500,0),
(523,416,301,1,65000,0),(524,417,303,3,8500,5),
(525,418,307,1,28000,0),(526,419,302,10,900,10),
(527,419,309,8,500,0),(528,420,304,1,12000,0);

