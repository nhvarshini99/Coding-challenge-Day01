create database swiggy;
use swiggy;
create table customers(cust_id int primary key, name varchar(50) not null, city varchar(50) not null);
INSERT INTO Customers (cust_id, name, city) VALUES 
(1, 'Arjun', 'Bengaluru'), 
(2, 'Sneha', 'Hyderabad'), 
(3, 'Rahul', 'Chennai'), 
(4, 'Priya', 'Bengaluru'), 
(5, 'Kiran', 'Mumbai'), 
(6, 'Divya', 'Bengaluru'), 
(7, 'Vikram', 'Hyderabad'), 
(8, 'Asha', 'Chennai'), 
(9, 'Manoj', 'Pune'), 
(10, 'Swathi', 'Bengaluru');
select * from customers;
CREATE TABLE Orders ( 
    order_id INT PRIMARY KEY, 
    cust_id INT, 
    restaurant VARCHAR(50), 
    amount DECIMAL(10,2), 
    order_date DATE,
    FOREIGN KEY (cust_id) REFERENCES Customers(cust_id) 
); 
describe orders;
INSERT INTO Orders (order_id, cust_id, restaurant, amount, order_date) VALUES 
(101, 1, 'Meghana Foods', 550.00, '2025-01-01'), 
(102, 2, 'Paradise Biryani', 780.00, '2025-01-03'), 
(103, 3, 'KFC', 420.00, '2025-01-05'), 
(104, 1, 'Empire Restaurant', 300.00, '2025-01-08'), 
(105, 4, 'Meghana Foods', 950.00, '2025-01-10'), 
(106, 6, 'Truffles', 1100.00, '2025-01-11'), 
(107, 7, 'Kritunga', 650.00, '2025-01-12'), 
(108, 4, 'KFC', 350.00, '2025-01-14'), 
(109, 9, 'Burger King', 270.00, '2025-01-15'), 
(110, 10, 'Meghana Foods', 1250.00, '2025-01-16'); 
select * from orders;

##1. List all customers who have placed at least one order.
select c.name , count(o.cust_id) 
from customers c left join orders o on c.cust_id=o.cust_id 
group by c.name having count(o.cust_id)>=1;

##2. Find the total amount spent by each customer.
select c.name, sum(o.amount) from customers c left join orders o on c.cust_id=o.cust_id 
group by c.name;

##3. Display the top 3 customers based on total spending.
select c.name, sum(o.amount) as 'Total Spending' from customers c left join orders o on c.cust_id=o.cust_id 
group by c.name order by sum(o.amount) desc limit 3;

##4. Retrieve all orders placed in the last 7 days (from latest order date). 
SELECT *
FROM orders
WHERE order_date >= (
    SELECT MAX(order_date) FROM orders
) - INTERVAL 7 DAY;

##5. Show customers who have never placed an order. 
select * from customers c where c.cust_id not in (select o.cust_id from orders o);

##6. Find the restaurant that received the highest number of orders. 
select restaurant, count(*) as total_orders from orders 
group by restaurant order by total_orders desc limit 1;

##7. List customers from “Bengaluru” who spent more than ₹1000. 
select * from customers;
select * from orders;
select c.name, sum(o.amount) as total_spent from customers c 
join orders o on c.cust_id=o.cust_id where city='bengaluru'
group by name having total_spent>1000;

##8. Show the total number of orders placed per city.
select c.city, count(o.order_id) as no_of_orders from customers c 
left join orders o on c.cust_id=o.cust_id group by city;

##9. Find the average order amount for each restaurant.
 select restaurant, avg(amount) as avg_amount from orders group by restaurant;
 
##10. Identify customers who placed more than 5 orders.
select c.name, count(*) as no_of_orders from customers c join orders o 
on c.cust_id=o.cust_id group by name having no_of_orders>5;
