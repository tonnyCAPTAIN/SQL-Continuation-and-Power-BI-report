-- CREATE schema assignment
CREATE SCHEMA assignment;

-- CREATE Customers table in the assignment schema
CREATE TABLE assignment.customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    phone_number VARCHAR(50),
    registration_date DATE,
    membership_status VARCHAR(10)
);
-- CREATE Products table in the assignment schema
CREATE TABLE assignment.products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10, 2),
    supplier VARCHAR(100),
    stock_quantity INT
);
-- CREATE Sales table in the assignment schema
CREATE TABLE assignment.sales (
    sale_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity_sold INT,
    sale_date DATE,
    total_amount DECIMAL(10, 2),
    FOREIGN KEY (customer_id) REFERENCES assignment.customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES assignment.products(product_id)
);

-- CREATE Inventory table in the assignment schema
CREATE TABLE assignment.inventory (
    product_id INT PRIMARY KEY,
    stock_quantity INT,
    FOREIGN KEY (product_id) REFERENCES assignment.products(product_id)
);

-- Inserting data into assignment.Customers table
INSERT INTO assignment.Customers 
(customer_id, first_name, last_name, email, phone_number, registration_date, membership_status) 
VALUES
(1, 'Karen', 'Molina', 'gonzalezkimberly@glass.com', '(728)697-1206', '2020-08-27', 'Bronze'),
(2, 'Elizabeth', 'Archer', 'tramirez@gmail.com', '778.104.6553', '2023-08-28', 'Silver'),
(3, 'Roberta', 'Massey', 'davislori@gmail.com', '+1-365-606-7458x399', '2024-06-12', 'Bronze'),
(4, 'Jacob', 'Adams', 'andrew72@hotmail.com', '246-459-1425x462', '2023-02-10', 'Gold'),
(5, 'Cynthia', 'Lowery', 'suarezkiara@ramsey.com', '001-279-688-8177x4015', '2020-11-13', 'Silver'),
(6, 'Emily', 'King', 'igoodwin@howard.com', '(931)575-5422x5900', '2021-05-01', 'Silver'),
(7, 'Linda', 'Larsen', 'pware@yahoo.com', '289-050-2028x7673', '2021-08-20', 'Silver'),
(8, 'Angela', 'Hanson', 'zanderson@gmail.com', '+1-403-917-3585', '2023-03-17', 'Bronze'),
(9, 'Whitney', 'Wilson', 'norma70@yahoo.com', '001-594-317-6656', '2024-01-27', 'Bronze'),
(10, 'Angela', 'Atkins', 'burnsjorge@medina.org', '344.217.5788', '2025-02-05', 'Silver'),
(11, 'Gary', 'Lucero', 'ssnyder@hotmail.com', '001-842-595-7853', '2024-10-08', 'Silver'),
(12, 'Matthew', 'Romero', 'jennifer22@gmail.com', '556.328.91896', '2022-04-07', 'Bronze'),
(13, 'Ronald', 'Thompson', 'hramos@hayes.biz', '298-487-2483', '2023-07-31', 'Bronze'),
(14, 'Suzanne', 'Anderson', 'michaelcole@ruiz-ware.com', '+1-018-029-7257', '2023-11-02', 'Bronze'),
(15, 'Mary', 'Kelly', 'matthewmurphy@gmail.com', '(845)934-9x286', '2021-01-20', 'Bronze'),
(16, 'John', 'George', 'burnettlauren@gmail.com', '+1-708-200-4286', '2022-05-17', 'Bronze'),
(17, 'James', 'Rodriguez', 'brownbrian@blair-sanford.com', '8826047658', '2022-11-25', 'Gold'),
(18, 'Steven', 'Burnett', 'zblackburn@yahoo.com', '(055)912-6726x1246', '2020-01-28', 'Gold'),
(19, 'Jonathan', 'White', 'millsseth@choi-kelly.org', '755-979-1934x772', '2022-02-06', 'Bronze'),
(20, 'Christopher', 'Santiago', 'heidimaddox@hotmail.com', '118-589-6973x058', '2021-10-16', 'Silver'),
(21, 'John', 'Diaz', 'gsmith@hotmail.com', '369.915.4337', '2022-09-17', 'Gold'),
(22, 'Curtis', 'Rose', 'ryanmartinez@moore.com', '(921)461-2128', '2021-12-14', 'Bronze'),
(23, 'Charles', 'Hughes', 'jonesangela@frank-lynn.com', '(152)603-5387x8994', '2024-07-29', 'Silver'),
(24, 'Sarah', 'Cooke', 'whitedennis@tucker.org', '(641)830-6756x56741', '2024-12-15', 'Bronze'),
(25, 'Luis', 'Harrison', 'melvin70@gmail.com', '516.509.9493', '2021-08-19', 'Silver'),
(26, 'Annette', 'Greene', 'aaron68@hall.com', '(733)734-1847x1078', '2025-04-12', 'Bronze'),
(27, 'Melissa', 'Jacobson', 'becklarry@gmail.com', '562-245-7784x4729', '2023-04-28', 'Bronze'),
(28, 'Julie', 'Gardner', 'adamsrodney@hall.com', '+1-014-029-3206x188', '2024-03-31', 'Gold'),
(29, 'Margaret', 'Taylor', 'lfuller@hotmail.com', '(299)340-8900x297', '2021-09-06', 'Bronze'),
(30, 'Erika', 'Mckee', 'wsmith@gmail.com', '(160)040-7321', '2021-05-25', 'Silver'),
(31, 'Donna', 'Whitney', 'justinnicholson@gmail.com', '7086491657', '2022-08-07', 'Gold'),
(32, 'Kristina', 'Wade', 'ashley30@richards-young.com', '603-604-2831x303', '2024-03-16', 'Silver'),
(33, 'Joshua', 'Green', 'ihartman@yahoo.com', '988-232-8285x00933', '2024-05-14', 'Silver'),
(34, 'John', 'Leblanc', 'herickson@green.info', '229.016.2527x20209', '2022-12-24', 'Silver'),
(35, 'Nicholas', 'Campbell', 'ghernandez@hotmail.com', '(982)215-6626', '2022-06-06', 'Gold'),
(36, 'Christopher', 'Hicks', 'ryan48@gmail.com', '884.881.7758', '2021-04-03', 'Silver'),
(37, 'Craig', 'Miller', 'scampbell@johnson.net', '390-328-7286x021', '2024-04-30', 'Silver'),
(38, 'Jennifer', 'Bailey', 'dwright@hotmail.com', '001-992-011-9250', '2022-09-07', 'Silver'),
(39, 'Emma', 'Davis', 'lisalester@hotmail.com', '911.706.3025', '2021-06-04', 'Gold'),
(40, 'Michael', 'Wilson', 'lmerritt@wallace-wang.com', '462.021.3233', '2025-01-14', 'Bronze'),
(41, 'Sarah', 'Church', 'deniseramos@gmail.com', '(840)285-3653x61868', '2021-03-14', 'Silver'),
(42, 'Carolyn', 'Stevenson', 'george62@garrison.net', '040.179.1155', '2024-07-26', 'Silver'),
(43, 'Sarah', 'Cole', 'amandamartin@hotmail.com', '481-651-5206x4800', '2024-07-27', 'Silver'),
(44, 'Jeremiah', 'Lozano', 'bethany38@lopez.net', '846-327-7426', '2023-01-02', 'Bronze'),
(45, 'Leslie', 'Boyd', 'cartermorgan@scott-franco.com', '+1-583-786-3525', '2022-10-22', 'Silver'),
(46, 'Carrie', 'Anderson', 'stevenlivingston@yahoo.com', '+1-086-709-5530x6149', '2024-08-23', 'Gold'),
(47, 'Jared', 'Davis', 'mooretodd@cook.com', '001-069-544-8807x2397', '2022-08-29', 'Bronze'),
(48, 'James', 'Soto', 'patriciaburns@yahoo.com', '129.857.8193x421', '2023-01-27', 'Gold'),
(49, 'Cody', 'Kline', 'bradfordleslie@hotmail.com', '+1-710-706-3703x7998', '2022-06-28', 'Bronze'),
(50, 'Jennifer', 'Perkins', 'austinowens@hill.info', '762.009.1882', '2020-10-19', 'Silver');

select * from assignment.customers;

-- Inserting data into assignment.Products table
INSERT INTO assignment.Products 
(product_id, product_name, category, price, supplier, stock_quantity) 
VALUES
(1, 'Laptop', 'Electronics', 999.99, 'Dell', 50),
(2, 'Smartphone', 'Electronics', 799.99, 'Samsung', 150),
(3, 'Washing Machine', 'Appliances', 499.99, 'LG', 30),
(4, 'Headphones', 'Accessories', 199.99, 'Sony', 100),
(5, 'Refrigerator', 'Appliances', 1200.00, 'Whirlpool', 40),
(6, 'Smart TV', 'Electronics', 1500.00, 'Samsung', 20),
(7, 'Microwave', 'Appliances', 180.00, 'Panasonic', 75),
(8, 'Blender', 'Appliances', 50.00, 'Ninja', 200),
(9, 'Gaming Console', 'Electronics', 350.00, 'Sony', 60),
(10, 'Wireless Mouse', 'Accessories', 25.00, 'Logitech', 300),
(11, 'Keyboard', 'Accessories', 49.99, 'Logitech', 250),
(12, 'Monitor', 'Electronics', 250.00, 'Acer', 120),
(13, 'External Hard Drive', 'Electronics', 80.00, 'Seagate', 90),
(14, 'Tablet', 'Electronics', 400.00, 'Apple', 70),
(15, 'Smartwatch', 'Electronics', 199.99, 'Apple', 120);

select * from assignment.products;

-- Inserting data into assignment.Sales table
INSERT INTO assignment.Sales 
(sale_id, customer_id, product_id, quantity_sold, sale_date, total_amount) 
VALUES
(1, 1, 1, 1, '2023-07-15', 999.99),
(2, 2, 2, 2, '2023-08-20', 1599.98),
(3, 3, 3, 1, '2023-09-10', 499.99),
(4, 4, 4, 3, '2023-07-25', 599.97),
(5, 5, 5, 1, '2023-06-18', 1200.00),
(6, 6, 6, 1, '2023-10-05', 1500.00),
(7, 7, 7, 1, '2023-08-01', 180.00),
(8, 8, 8, 2, '2023-09-02', 100.00),
(9, 9, 9, 1, '2023-10-10', 350.00),
(10, 10, 10, 3, '2023-11-12', 75.00),
(11, 11, 11, 2, '2023-12-01', 100.00),
(12, 12, 12, 1, '2023-12-07', 250.00),
(13, 13, 13, 1, '2024-01-15', 80.00),
(14, 14, 14, 1, '2024-02-05', 400.00),
(15, 15, 15, 1, '2024-01-05', 199.99);

-- Inserting data into assignment.Inventory table
INSERT INTO assignment.inventory 
(product_id, stock_quantity) 
VALUES
(1, 50),
(2, 150),
(3, 30),
(4, 100),
(5, 40),
(6, 20),
(7, 75),
(8, 200),
(9, 60),
(10, 300),
(11, 250),
(12, 120),
(13, 90),
(14, 70),
(15, 120);

-- Select all data from assignment.Customers table
SELECT * FROM assignment.Customers;

-- Select all data from assignment.Products table
SELECT * FROM assignment.Products;

-- Select all data from assignment.Sales table
SELECT * FROM assignment.Sales;

-- Select all data from assignment.Inventory table
SELECT * FROM assignment.Inventory;

-- 1. Write a query to select all data from the `Customers` table.

select * from assignment.Customers;

-- 2. Write a query to select the total number of products from the `Products` table.
select count(*) from assignment.Products;


-- 3. Write a query to select the product name and its price from the `Products` table where the price is greater than 500.
---SELECT * FROM assignment.Products;
select product_name, price  FROM assignment.Products
where price > 500;

-- 4. Write a query to find the average price of all products from the `Products` table.
select avg(price) FROM assignment.Products;

-- 5. Write a query to find the total sales amount from the `Sales` table.
---SELECT * FROM assignment.Sales;
select sum(total_amount) from assignment.Sales;

-- 6. Write a query to select distinct membership statuses from the `Customers` table.
---select * from assignment.Customers;
select distinct membership_status from  assignment.Customers;

-- 7. Write a query to concatenate first and last names of all customers and show the result as `full_name`.
---select * from assignment.Customers;

select concat(first_name, ' ', last_name) as full_name
from assignment.Customers;


-- 8. Write a query to find all products in the `Products` table where the category is 'Electronics'.
SELECT * FROM assignment.Products
where category = 'Electronics';


-- 9. Write a query to find the highest price from the `Products` table.
select max(price) from assignment.Products;

-- 10. Write a query to count the number of sales for each product from the `Sales` table.
SELECT product_id, count(product_id) FROM assignment.Sales
group by product_id;

-- 11. Write a query to find the total quantity sold for each product from the `Sales` table.
---SELECT * FROM assignment.Sales;
select product_id, sum(quantity_sold) from assignment.Sales
group by product_id;

-- 12. Write a query to find the lowest price of products in the `Products` table.
select min(price) from assignment.Products;

-- 13. Write a query to find customers who have purchased products with a price greater than 1000.
--select * from assignment.customers;
--select * from assignment.products;
--select * from assignment.sales;

select * from assignment.customers 
where customer_id in (select customer_id from assignment.sales
where total_amount > 1000);

-- 14. Write a query to join the `Sales` and `Products` tables on product_id, and select the product name and total sales amount.
--select * from assignment.products;
--select * from assignment.sales;

select p.product_name, s.total_amount 
from assignment.sales s
join assignment.products p
on p.product_id = s.product_id;


-- 15. Write a query to join the `Customers` and `Sales` tables and find the total amount spent by each customer.
--select * from assignment.customers;
--select * from assignment.sales;

select c.first_name, c.last_name, s.total_amount from assignment.sales s
join assignment.customers c
on s.customer_id = c.customer_id;



-- 16. Write a query to join the `Customers`, `Sales`, and `Products` tables, and show each customer's first and last name, product name, and quantity sold.
--select * from assignment.customers;
--select * from assignment.products;
--select * from assignment.sales;

select c.first_name, c.last_name, p.product_name, s.quantity_sold
from assignment.customers c
join  assignment.sales s
on c.customer_id = s.customer_id
join assignment.products p
on p.product_id = s.product_id;

-- 17. Write a query to perform a self-join on the `Customers` table and find all pairs of customers who have the same membership status.
--select * from assignment.customers;

select concat(c1.first_name, ' & ', c2.first_name) as name_pair, c1.membership_status as status from assignment.customers c1
join assignment.customers c2
on c1.membership_status = c2.membership_status
where c1.customer_id != c2.customer_id;


-- 18. Write a query to join the `Sales` and `Products` tables, and calculate the total number of sales for each product.

--select * from assignment.products;
--select * from assignment.sales;

select p.product_name, count(sale_id) as total_sales
from assignment.sales s
join assignment.products p
on s.product_id = p.product_id
group by p.product_name;

-- 19. Write a query to find the products in the `Products` table where the stock quantity is less than 10.

select * from assignment.products 
where stock_quantity < 10;

-- 20. Write a query to join the `Sales` table and the `Products` table, and find products with sales greater than 5.
--select * from assignment.products;
--select * from assignment.sales;

select p.product_name, count(s.sale_id) 
from assignment.sales s
join assignment.products p
on s.product_id = p.product_id
group by p.product_name
having count(s.sale_id) > 5;


-- 21. Write a query to select customers who have purchased products that are either in the 'Electronics' or 'Appliances' category.
--select * from assignment.products;
--select * from assignment.customers;
--select * from assignment.sales;

select c.first_name, c.customer_id from 
assignment.customers c
join assignment.sales s
on s.customer_id = c.customer_id
join assignment.products p
on s.product_id = p.product_id
where p.category in ('Electronics', 'Appliances')
order by c.first_name, c.customer_id;


-- 22. Write a query to calculate the total sales amount per product and group the result by product name.
--select * from assignment.products;
--select * from assignment.sales;

select p.product_name, sum(p.price * s.quantity_sold)
from assignment.products p
join assignment.sales s
on s.product_id = p.product_id
group by p.product_name;

-- 23. Write a query to join the `Sales` table with the `Customers` table and select customers who made a purchase in the year 2023.

--select * from assignment.sales;
--select * from assignment.customers;

select distinct c.first_name, c.last_name, s.sale_date from 
assignment.customers c
join assignment.sales s
on s.customer_id = c.customer_id
where s.sale_date >= '2023-01-01' and s.sale_date < '2024-01-01' ;

-- 24. Write a query to find the customers with the highest total sales in 2023.


with sale_2023 as (
select c.first_name, c.last_name, s.total_amount from 
assignment.customers c
join assignment.sales s
on s.customer_id = c.customer_id
where s.sale_date >= '2023-01-01' and s.sale_date < '2024-01-01'
order by  s.total_amount desc)
select  *  from sale_2023
limit 1;



-- 25. Write a query to join the `Products` and `Sales` tables and select the most expensive product sold.

select p.product_name, s.total_amount as expen
from assignment.products p
join assignment.sales s
on s.product_id = p.product_id
order by expen desc
limit 1;

-- 26. Write a query to find the total number of customers who have purchased products worth more than 500.


with total_customer as (select c.first_name, s.total_amount
from assignment.customers c
join assignment.sales s
on s.customer_id = c.customer_id
where total_amount > 500)
select count(*) from total_customer;

-- 27. Write a query to join the `Products`, `Sales`, and `Customers` tables and find the total number of sales made by customers who are in the 'Gold' membership tier.
--select * from assignment.products;
--select * from assignment.customers;
--select * from assignment.sales;

select  count(s.sale_id)  from 
assignment.customers c
join assignment.sales s
on s.customer_id = c.customer_id
join assignment.products p
on s.product_id = p.product_id
where c.membership_status = 'Gold';




-- 28. Write a query to join the `Products` and `Inventory` tables and find all products that have low stock (less than 10).
select * from assignment.products;
select * from assignment.inventory;

select p.product_name from assignment.products p
join assignment.inventory i
on p.product_id = i.product_id 
where i.stock_quantity < 10;

-- 29. Write a query to find customers who have purchased more than 5 products and show the total quantity of products they have bought.


with cumlative as (select  c.first_name, count(p.product_id), sum(s.quantity_sold) as tot  from 
assignment.customers c
join assignment.sales s
on s.customer_id = c.customer_id
join assignment.products p
on s.product_id = p.product_id
group by c.first_name)
select * from cumlative 
where tot > 5;

-- 30. Write a query to find the average quantity sold per product.

select p.product_name, avg(s.quantity_sold)  av
from assignment.products p
join assignment.sales s
on s.product_id = p.product_id
group by p.product_name;

-- 31. Write a query to find the number of sales made in the month of December 2023.


select count(*) from assignment.sales
where sale_date >= '2023-12-01' and sale_date <='2023-12-31';


-- 32. Write a query to find the total amount spent by each customer in 2023 and list the customers in descending order.


select c.first_name, s.customer_id, sum(s.total_amount)
from assignment.customers c
join assignment.sales s
on s.customer_id = c.customer_id
where s.sale_date >= '2023-01-01' and s.sale_date < '2024-01-01'
group by c.first_name, s.customer_id
order by sum(s.total_amount) desc;

-- 33. Write a query to find all products that have been sold but have less than 5 units left in stock.

--select * from assignment.products;
--select * from assignment.customers;
--select * from assignment.sales;


select p.product_name, p.stock_quantity
from assignment.products p
join assignment.sales s      
on s.product_id = p.product_id
where p.stock_quantity < 5;

-- 34. Write a query to find the total sales for each product and order the result by the highest sales.
select * from assignment.sales;
select * from assignment.products;

select p.product_name, p.product_id, s.sale_id,  sum(s.total_amount) AS total_sales
from assignment.products p
join assignment.sales s      
on s.product_id = p.product_id
group by p.product_name, p.product_id, s.sale_id
order by s.total_amount desc;


-- 35. Write a query to find all customers who bought products within 7 days of their registration date.
--select * from assignment.customers;

select distinct c.first_name, s.customer_id
from assignment.customers c
join assignment.sales s
on s.customer_id = c.customer_id
where (s.sale_date - c.registration_date ) <= 7;

-- 36. Write a query to join the `Sales` table with the `Products` table and filter the results by products priced between 100 and 500.
--select * from assignment.products;
--select * from assignment.sales;

select p.product_name, p.price
from assignment.products p
join assignment.sales s      
on s.product_id = p.product_id
where p.price between 100 and 500;


-- 37. Write a query to find the most frequent customer who made purchases from the `Sales` table.
select * from assignment.sales;

SELECT c.customer_id, c.first_name, count(*) as pch
from assignment.customers c
join assignment.sales s
on c.customer_id = s.customer_id
group by  c.customer_id, c.first_name
order by  pch DESC
limit 1;

-- 38. Write a query to find the total quantity of products sold per customer.


select  c.customer_id, c.first_name, sum(s.quantity_sold) as tot_qnt  from 
assignment.customers c
join assignment.sales s
on s.customer_id = c.customer_id
group by c.customer_id, c.first_name;

-- 39. Write a query to find the products with the highest stock and lowest stock, and display them together in a single result set.

select product_name, stock_quantity from assignment.products where stock_quantity = (select stock_quantity from assignment.products
order by stock_quantity desc
limit 1)
union all 
select product_name, stock_quantity from assignment.products where stock_quantity = (select stock_quantity from assignment.products
order by stock_quantity asc
limit 1);

-- 40. Write a query to find products whose names contain the word 'Phone' and their total sales.
--select product_name from assignment.products where product_name like '%phone%';

select p.product_name, s.total_amount
from assignment.products p
join assignment.sales s      
on s.product_id = p.product_id
where product_name like '%phone%';

 

-- 41. Write a query to perform an `INNER JOIN` between `Customers` and `Sales`, then display the total sales amount and the product names for customers in the 'Gold' membership status.


select  p.product_name, sum(s.total_amount) as tot from 
assignment.customers c
join assignment.sales s
on s.customer_id = c.customer_id
join assignment.products p
on s.product_id = p.product_id 
where c.membership_status ='Gold'
group by p.product_name;

-- 42. Write a query to find the total sales of products by category.

select p.category, sum(s.total_amount)
from assignment.products p
join assignment.sales s      
on s.product_id = p.product_id
group by p.category;

-- 43. Write a query to join the `Products` table with the `Sales` table, and calculate the total sales for each product, grouped by month and year.
--select * from assignment.products;
--select * from assignment.sales;

select p.product_name, sum(s.total_amount), to_char(s.sale_date, 'YYYY-MM' )
from assignment.products p
join assignment.sales s      
on s.product_id = p.product_id
group by p.product_name, to_char(s.sale_date, 'YYYY-MM');

-- 44. Write a query to join the `Sales` and `Inventory` tables and find products that have been sold but still have stock remaining.
--select * from assignment.sales;
--select * from assignment.inventory;
--select * from assignment.products;

select s.product_id from assignment.sales s
join assignment.inventory  i
on i.product_id = s.product_id
where s.quantity_sold < i.stock_quantity;

-- 45. Write a query to find the top 5 customers who have made the highest purchases.
select * from assignment.customers;
select * from assignment.sales;

select  c.first_name, c.customer_id, s.total_amount   from 
assignment.customers c
join assignment.sales s
on s.customer_id = c.customer_id
order by s.total_amount desc
limit 5;

-- 46. Write a query to calculate the total number of unique products sold in 2023.

select distinct p.product_id, count(*)
from assignment.products p
join assignment.sales s      
on s.product_id = p.product_id
where s.sale_date between '2023-01-01' and '2023-12-31'
group by p.product_id;

-- 47. Write a query to find the products that have not been sold in the last 6 months.
--select * from assignment.products;
--select * from assignment.sales;

select product_id, product_name from assignment.products
where not exists (
select p.product_id, p.product_name
from assignment.products p
join assignment.sales s      
on s.product_id = p.product_id
where s.sale_date >= current_date - interval '6 months');


-- 48. Write a query to select the products with a price range between $200 and $800, and find the total quantity sold for each.
--select * from assignment.sales;
--select * from assignment.products;

select p.product_name, sum(s.quantity_sold)
from  assignment.products p
join assignment.sales s 
on p.product_id = s.product_id
where p.price between 200 and 800
group by p.product_id, p.product_name;

-- 49. Write a query to find the customers who spent the most money in the year 2023.
select  c.first_name, c.customer_id, s.total_amount   from 
assignment.customers c
join assignment.sales s
on s.customer_id = c.customer_id
where s.sale_date between '2023-01-01' and '2023-12-31'
order by s.total_amount desc;

-- 50. Write a query to select the products that have been sold more than 100 times and have a price greater than 200.

select p.product_id, p.product_name, p.price, sum(s.quantity_sold)  total_sold
from assignment.products p
join assignment.sales s 
on p.product_id = s.product_id
where p.price > 200
group by p.product_id, p.product_name, p.price
having sum(s.quantity_sold) > 100;


-- =====================================================
-- PART 2
-- =====================================================
-- =====================================================
-- SUBQUERY QUESTIONS
-- =====================================================

-- 51. Which customers have spent more than the average spending of all customers?
--select * from assignment.sales;
----select * from assignment.products;
--select * from assignment.customers;

select c.customer_id, c.first_name from assignment.customers c
join assignment.sales s
on s.customer_id = c.customer_id 
where s.total_amount >
(select avg(total_amount) from assignment.sales);


-- 52. Which products are priced higher than the average price of all products?

select  product_name from assignment.products
where price > (select avg(price) from assignment.products);

-- 53. Which customers have never made a purchase?
--select * from assignment.sales;
--select * from assignment.customers;

select first_name from assignment.customers  
where customer_id not in (select customer_id from assignment.sales);



-- 54. Which products have never been sold?

select product_name from assignment.products 
where product_id not in (select product_id from assignment.sales);


-- 55. Which customer made the single most expensive purchase?
select * from assignment.sales;
select * from assignment.customers;

select first_name from assignment.customers
where customer_id = (select customer_id from assignment.sales 
where total_amount = (select max(total_amount) from assignment.sales));


-- 56. Which products have total sales greater than the average total sales across all products?
--select * from assignment.sales;
--select * from assignment.products;

select product_name from assignment.products p
join assignment.sales s 
on p.product_id = s.product_id 
group by p.product_id, p.product_name 
having sum(s.total_amount) > 
(select avg(total_sales) from (
select sum(total_amount) total_sales 
from assignment.sales
group by p.product_id));

-- 57. Which customers registered earlier than the average registration date?
--select * from assignment.customers;

select first_name from assignment.customers where registration_date <(
select to_timestamp(avg(extract(epoch from registration_date))) 
:: date from assignment.customers);

-- 58. Which products have a price higher than the average price within their own category?
select * from assignment.products;

select product_name, category, price from assignment.products p where price >(
select avg(price) from assignment.products p1
where  p1.category = p.category)
order by category, price desc;


-- 59. Which customers have spent more than the customer with ID = 10?

select first_name from assignment.customers 
where customer_id in (
select customer_id from  assignment.sales where total_amount > 
(select total_amount from assignment.sales
where customer_id = 10));

-- 60. Which products have total quantity sold greater than the overall average quantity sold?
--select * from assignment.products;
--select * from assignment.sales;
 
select p.product_name, p.product_id, sum(s.quantity_sold) tot_prod_sum from assignment.products p
join assignment.sales s
on s.product_id = p.product_id 
group by p.product_name, p.product_id
having sum(s.quantity_sold) >
(select avg(tot_qnt) from 
(select sum(quantity_sold) tot_qnt from assignment.sales
group by product_id))
order by tot_prod_sum desc;



-- =====================================================
-- COMMON TABLE EXPRESSIONS (CTEs)
-- =====================================================

-- 61. Create an intermediate result that calculates the total amount spent by each customer,
--     then determine which customers are the top 5 highest spenders.
--select * from assignment.products;
select * from assignment.sales;
select * from assignment.customers;

with ind_cust as (select customer_id, sum(total_amount) amt from assignment.sales
group by customer_id
)
select c.first_name, ic.customer_id, ic.amt from assignment.customers c
join ind_cust ic    
on c.customer_id = ic.customer_id
order by ic.amt desc
limit 5;

-- 62. Create an intermediate result that calculates total quantity sold per product,
--     then determine which products are the top 3 most sold.

--select * from assignment.products;
--select * from assignment.sales;

with ind_prod as (select product_id, sum(quantity_sold) qnt from assignment.sales
group by product_id
)
select p.product_name, ip.qnt from assignment.products p
join ind_prod ip
on p.product_id = ip.product_id
order by ip.qnt desc
limit 3;

-- 63. Create an intermediate result showing total sales per product category,
--     then determine which category generates the highest revenue.

--select * from assignment.products;
--select * from assignment.sales;

with sa_prod as (select s.product_id, sum(s.total_amount) sum_tot, p.category from assignment.sales s
join assignment.products p
on s.product_id = p.product_id
group by p.category, s.product_id
order by sum_tot
)
select sum(sa_prod.sum_tot), sa_prod.category from sa_prod 
group by sa_prod.category
order by sum(sa_prod.sum_tot) desc
limit 1;





-- 64. Create an intermediate result that calculates the number of purchases per customer,
--     then identify customers who purchased more than twice.

--select * from assignment.customers;
--select * from assignment.sales;

with cust_pur as (select count(sale_id) count_sale, customer_id from  assignment.sales
group by customer_id
)
select c.customer_id, c.first_name, cp.count_sale from cust_pur cp
join assignment.customers c 
on cp.customer_id = c.customer_id 
where cp.count_sale > 2;

-- 65. Create an intermediate result that calculates the total quantity sold per product,
--     then determine which products sold more than the average quantity sold.

--select * from assignment.sales;
--select * from assignment.products;

with prod_qnt as (select p.product_id, p.product_name, sum(s.quantity_sold) sqs
from assignment.sales s 
join assignment.products p
on s.product_id = p.product_id 
group by p.product_id, p.product_name
)
select pq.product_name from prod_qnt pq
where pq.sqs > (select avg(sqs) from prod_qnt);


-- 66. Create an intermediate result that calculates total spending per customer,
--     then determine which customers spent more than the average spending.

--select * from assignment.sales;
--select * from assignment.customers;

with tot_cust as (select c.customer_id, c.first_name, sum(s.total_amount) sum_tot_amt
from assignment.sales s
join assignment.customers c
on c.customer_id = s.customer_id 
group by c.customer_id, c.first_name
)
select customer_id, first_name from tot_cust 
where tot_cust.sum_tot_amt > (select avg(sum_tot_amt) from tot_cust);

-- 67. Create an intermediate result that calculates total revenue per product,
--     then list the products ordered from highest revenue to lowest.

--select * from assignment.sales;
--select * from assignment.products;

with rev_prod as (select p.product_id, p.product_name, sum(s.total_amount) rev_tot
from assignment.sales s 
join assignment.products p
on s.product_id = p.product_id 
group by p.product_id, p.product_name
)
select * from rev_prod 
order by rev_tot desc;


-- 68. Create an intermediate result showing monthly sales totals,
--     then determine which month had the highest revenue.

--select * from assignment.sales;

with mnt_sales as (select extract (month from sale_date) mnth, total_amount from assignment.sales
group by mnth, total_amount
order by total_amount desc
)
select mnth from mnt_sales
limit 1;


-- 69. Create an intermediate result that calculates the number of sales per product,
--     then determine which products were purchased by more than three customers.
--select * from assignment.sales;
--select * from assignment.products;


with prod_sale as (select count(distinct s.customer_id) cc, p.product_id, p.product_name from assignment.sales s
join assignment.products p
on p.product_id = s.product_id
group by p.product_id,  p.product_name
)
select product_name  from prod_sale ps
where ps.cc > 3;

-- 70. Create an intermediate result showing total quantity sold per product,
--     then identify products that sold less than the average quantity sold.

--select * from assignment.sales;
--select * from assignment.products;

with tot_qnt_sold as (select product_id, sum(quantity_sold) s_qnt_sold from assignment.sales
group by product_id
)
select p.product_name, t.product_id from  assignment.products p
join tot_qnt_sold t
on t.product_id = p.product_id 
where t.s_qnt_sold < (select avg(s_qnt_sold) from tot_qnt_sold);


-- =====================================================
-- WINDOW FUNCTION QUESTIONS
-- =====================================================

-- 71. Rank customers based on the total amount they have spent.
--select * from assignment.customers;
--select * from assignment.sales;

select customer_id, first_name, total_amount,
dense_rank() over(order by total_amount) cust_rank
from(
select s.customer_id, c.first_name, sum(s.total_amount) total_amount
from assignment.sales s
join assignment.customers c 
on c.customer_id = s.customer_id
group by s.customer_id, c.first_name
) 
order by cust_rank desc;



-- 72. Rank products based on total quantity sold.

select product_id, product_name, quantity_sold,
dense_rank() over(order by quantity_sold) prod_rank
from(
select p.product_id, p.product_name, sum(s.quantity_sold) quantity_sold
from assignment.sales s 
join assignment.products p
on s.product_id = p.product_id 
group by p.product_id, p.product_name)
order by prod_rank;

-- 73. Identify the 3rd highest spending customer.

select customer_id, first_name, sum_tot_amt, cust_rank
from (
select customer_id, first_name, sum_tot_amt,
dense_rank() over(order by sum_tot_amt) cust_rank
from(
select c.customer_id, c.first_name, sum(s.total_amount) sum_tot_amt
from assignment.sales s
join assignment.customers c
on c.customer_id = s.customer_id 
group by c.customer_id, c.first_name))
where cust_rank = 3
order by cust_rank desc;


-- 74. Identify the 2nd most expensive product.
--select * from assignment.products;

select product_name, price, rank_price
from(
select product_name, price,
dense_rank() over(order by price desc) rank_price
from assignment.products)
where rank_price = 2
order by rank_price;

-- 75. Show the ranking of products within each category based on price.

select product_name, price, category,
dense_rank() over(partition by category order by price desc) rank_price
from assignment.products;

-- 76. Show the ranking of customers based on the number of purchases they made.

select first_name, rank_count, customer_id 
from(
select first_name, count_sale, customer_id,
dense_rank() over(order by count_sale desc) rank_count
from(
select c.first_name, count(s.sale_id) count_sale, s.customer_id from  assignment.sales s
join assignment.customers c 
on s.customer_id = c.customer_id
group by s.customer_id, c.first_name))
order by rank_count;



-- 77. Show the running total of sales amounts ordered by sale_date.


select sale_date, total_amount,
sum(total_amount) over(order by sale_date) running_tot
from  assignment.sales;

-- 78. Show the previous sale amount for each sale ordered by sale_date.
--select * from assignment.sales;

select sale_date, total_amount,
lag(total_amount) over (order by sale_date) prev_amount
from  assignment.sales;

-- 79. Show the next sale amount for each sale ordered by sale_date.

select sale_date, total_amount,
lead(total_amount) over (order by sale_date) next_amount
from  assignment.sales;

-- 80. Divide customers into 4 groups based on total spending.

select customer_id, first_name, sum_tot_amt, grp
from (
select customer_id, first_name, sum_tot_amt,
ntile(4) over(order by sum_tot_amt) grp
from(
select c.customer_id, c.first_name, sum(s.total_amount) sum_tot_amt
from assignment.sales s
join assignment.customers c
on c.customer_id = s.customer_id 
group by c.customer_id, c.first_name));

-- =====================================================
-- ADVANCED ANALYTICAL QUESTIONS
-- =====================================================

-- 81. Which customers bought products in more than one category?

--select * from assignment.customers;
--select * from assignment.products;
--select * from assignment.sales;

with cust_sale as (select c.customer_id, c.first_name, count(distinct p.category) dc
from assignment.sales s 
join assignment.customers c  
on c.customer_id = s.customer_id
join assignment.products p
on s.product_id = p.product_id
group by c.customer_id, c.first_name
having count(distinct p.category) > 1)
select customer_id, first_name, dc 
from cust_sale;


-- 82. Which customers purchased products within 7 days of registering?

select c.customer_id, c.first_name from assignment.customers c 
join assignment.sales s  
on s.customer_id = c.customer_id
where (s.sale_date - c.registration_date) <= 7 and  s.sale_date >= c.registration_date;

-- 83. Which products have lower stock remaining than the average stock quantity?


select product_name, product_id from assignment.products
where stock_quantity < (select avg(stock_quantity) from assignment.products);

-- 84. Which customers purchased the same product more than once?

with cust_prod_pch as (
select c.customer_id, c.first_name, s.product_id, count(s.sale_id) pch_count
from assignment.customers c 
join assignment.sales s 
on c.customer_id = s.customer_id 
group by c.customer_id, c.first_name, s.product_id
having count(s.sale_id) > 1
)
select distinct customer_id, first_name
from cust_prod_pch 
order by customer_id;

-- 85. Which product categories generated the highest total revenue?

select p.category, sum(s.total_amount) tot_amt from assignment.products p  
join assignment.sales s 
on s.product_id = p.product_id 
group by p.category
order by tot_amt desc
limit 1;


-- 86. Which products are among the top 3 most sold products?
select * from assignment.products;
select * from assignment.sales;

select p.product_name, p.product_id, sum(s.quantity_sold) qs from assignment.products p  
join assignment.sales s 
on s.product_id = p.product_id 
group by p.product_name, p.product_id
order by qs desc
limit 3;

-- 87. Which customers purchased the most expensive product?

select * from assignment.customers;

select c.first_name, c.customer_id from assignment.customers c
join assignment.sales s
on s.customer_id = c.customer_id 
join assignment.products p
on p.product_id = s.product_id 
where p.price = (select max(price) from assignment.products);



-- 88. Which products were purchased by the highest number of unique customers?
select p.product_id, p.product_name, count(distinct s.customer_id) ci
from assignment.products p
join assignment.sales s
on s.product_id = p.product_id 
group by p.product_id, p.product_name
order by ci desc
limit 1;


-- 89. Which customers made purchases above the average sale amount?
--select * from assignment.sales;
--select * from assignment.customers;

select s.customer_id, c.first_name
from assignment.customers c
join assignment.sales s
on s.customer_id = c.customer_id 
where s.total_amount > (select avg(total_amount) from assignment.sales);

-- 90. Which customers purchased more products than the average quantity purchased per customer?
select * from assignment.sales;

select s.customer_id, c.first_name, sum(s.quantity_sold) qs
from assignment.customers c
join assignment.sales s
on s.customer_id = c.customer_id 
group by s.customer_id, c.first_name
having sum(s.quantity_sold) > (
select avg(tp) from (
select sum(s.quantity_sold) tp from assignment.sales 
group by customer_id)
);



-- =====================================================
-- ADVANCED WINDOW + ANALYTICAL PROBLEMS
-- =====================================================

-- 91. Which customers rank in the top 10% of spending?
with cust_spending as (
select c.customer_id, c.first_name, sum(s.total_amount) tot_amt
from assignment.customers c
join assignment.sales s
on s.customer_id = c.customer_id 
group by c.customer_id, c.first_name)
select  customer_id, first_name, tot_amt from (
select customer_id, first_name, tot_amt, 
ntile(10) over(order by tot_amt desc) tenth_spent,
percent_rank() over(order by tot_amt desc) perc_spent
from cust_spending)
where tenth_spent = 1 or perc_spent <= 0.10;

-- 92. Which products contribute to the top 50% of total revenue?

with prod_revenue as (
select p.product_id, p.product_name,
sum(s.total_amount) as revenue
from assignment.products p
join assignment.sales s on p.product_id = s.product_id
group by p.product_id, p.product_name
),
ranked_prod as (
select product_id, product_name, revenue,
sum(revenue) over (order by revenue desc) as running_total,
sum(revenue) over () as total_revenue
from prod_revenue
)
select * from ranked_prod 
where running_total <= (
select min(running_total) 
from ranked_prod 
where running_total >= total_revenue * 0.5
)
order by revenue desc;

-- 93. Which customers made purchases in consecutive months?

with mth_pur as (
select distinct c.customer_id, c.first_name,
extract(year from s.sale_date) * 12 + extract(month from s.sale_date) as mth_num
from assignment.customers c
join assignment.sales s on c.customer_id = s.customer_id
),
gaps as (
select customer_id, first_name, mth_num,
mth_num - row_number() over (partition by customer_id order by mth_num) as grp
from mth_pur
)
select distinct customer_id, first_name
from gaps
group by customer_id, first_name, grp
having count(*) >= 2
order by customer_id;

-- 94. Which products experienced the largest difference between stock quantity and total quantity sold?

with product_tot as (
select p.product_id, p.product_name, p.stock_quantity,
coalesce(sum(s.quantity_sold), 0) as total_sold
from assignment.products p
left join assignment.sales s on p.product_id = s.product_id
group by p.product_id, p.product_name, p.stock_quantity
)
select product_id, product_name, stock_quantity, total_sold,
abs(stock_quantity - total_sold) as diff
from  product_tot 
order by diff desc
limit 1;

-- 95. Which customers have spending above the average spending of their membership tier?

with cust_spending as (
select c.customer_id, c.first_name, c.membership_status,
sum(s.total_amount) as total_spent
from assignment.customers c
join assignment.sales s on c.customer_id = s.customer_id
group by c.customer_id, c.first_name, c.membership_status
),
tier_avgs as (
select membership_status,
avg(total_spent) as avg_tier_spending
from cust_spending
group by membership_status
)
select cs.customer_id, cs.first_name, cs.membership_status, cs.total_spent
from cust_spending cs
join tier_avgs ta on cs.membership_status = ta.membership_status
where cs.total_spent > ta.avg_tier_spending
order by cs.total_spent desc;

-- 96. Which products have higher sales than the average sales within their category?

with prod_sales as (
select p.product_id, p.product_name, p.category,
sum(s.total_amount) as total_sales
from assignment.products p
join assignment.sales s on p.product_id = s.product_id
group by p.product_id, p.product_name, p.category
),
cat_avgs as (
select category,
avg(total_sales) as avg_category_sales
from prod_sales
group by category
)
select ps.product_id, ps.product_name, ps.category, ps.total_sales
from prod_sales ps
join cat_avgs ca on ps.category = ca.category
where ps.total_sales > ca.avg_category_sales
order by ps.total_sales desc;

-- 97. Which customer made the largest single purchase relative to their total spending?
with customer_purchases as (
select s.customer_id, c.first_name,
s.total_amount,
sum(s.total_amount) over (partition by s.customer_id) as total_spent
from assignment.sales s
join assignment.customers c
on s.customer_id = c.customer_id
),
purchase_ratios as (
select customer_id, first_name, total_amount,
total_amount / total_spent as ratio
from customer_purchases
)
select customer_id, first_name, total_amount as largest_purchase, ratio
from purchase_ratios
where ratio = (select max(ratio) from purchase_ratios)
order by customer_id;


-- 98. Which products rank among the top 3 most sold products within each category?

with category_rank as (
select p.category, p.product_id, p.product_name,
sum(s.quantity_sold) as total_sold,
row_number() over (partition by p.category order by sum(s.quantity_sold) desc) as rn
from assignment.products p
join assignment.sales s 
on p.product_id = s.product_id
group by p.category, p.product_id, p.product_name
)
select category, product_id, product_name, total_sold
from category_rank
where rn <= 3
order by category, rn;

-- 99. Which customers are tied for the highest total spending?

with customer_totals as (
select c.customer_id, c.first_name,
sum(s.total_amount) as total_spent
from assignment.customers c
join assignment.sales s on c.customer_id = s.customer_id
group by c.customer_id, c.first_name
),
max_spending as (
select max(total_spent) as highest_amount
from customer_totals
)
select ct.customer_id, ct.first_name, ct.total_spent
from customer_totals ct
cross join max_spending m
where ct.total_spent = m.highest_amount
order by ct.customer_id;

-- 100. Which products generated sales every year present in the dataset?

with yearly_sales as (
select p.product_id, p.product_name,
extract(year from s.sale_date) as sale_year
from assignment.products p
join assignment.sales s 
on p.product_id = s.product_id
),
all_years as (
select distinct extract(year from sale_date) as year
from assignment.sales
)
select distinct p.product_id, p.product_name
from assignment.products p
join yearly_sales ys on p.product_id = ys.product_id
join all_years ay on ay.year = ys.sale_year
group by p.product_id, p.product_name
having count(distinct ay.year) = (select count(distinct year) from all_years);






