CREATE DATABASE IF NOT EXISTS pizzahut;

USE pizzahut;

create table orders(
order_id int not null,
order_date date not null,
order_time time not null,
primary key (order_id) );


create table order_details(
order_details_id int not null,
order_id int not null,
pizza_id text not null,
quantity int not null,
primary key (order_details_id) );


-- Retrieve the total number of orders placed.
select count(order_id) from orders;


-- Calculate the total revenue generated from pizza sales.
select 
sum(order_details.quantity * pizzas.price) as total_sales
from order_details join pizzas
on pizzas.pizza_id = order_details.pizza_id;


-- Identify the highest-priced pizza.
SELECT 
    pizza_types.name, pizzas.price
FROM
    pizza_types
        JOIN
    pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
ORDER BY pizzas.price DESC
LIMIT 1;


-- Identify the most common pizza size ordered.
SELECT
    pizzas.size,
    COUNT(*) AS total_records,
    SUM(order_details.quantity) AS total_pizzas
FROM pizzas
JOIN order_details
    ON pizzas.pizza_id = order_details.pizza_id
GROUP BY pizzas.size
ORDER BY total_pizzas DESC
LIMIT 1;


-- List the top 5 most ordered pizza types along with their quantities.
SELECT
    pizza_types.name,
    SUM(order_details.quantity) AS total_quantity
FROM pizza_types
JOIN pizzas
    ON pizza_types.pizza_type_id = pizzas.pizza_type_id
JOIN order_details
    ON pizzas.pizza_id = order_details.pizza_id
GROUP BY
    pizza_types.name
ORDER BY
    total_quantity DESC
LIMIT 5;

-- Join the necessary tables to find the total quantity of each pizza category ordered.
SELECT
    pizza_types.category,
    SUM(order_details.quantity) AS quantity
FROM pizza_types
JOIN pizzas
    ON pizza_types.pizza_type_id = pizzas.pizza_type_id
JOIN order_details
    ON pizzas.pizza_id = order_details.pizza_id
GROUP BY pizza_types.category
ORDER BY quantity DESC;


-- Determine the distribution of orders by hour of the day.
select hour(order_time)as hour , count(order_id)as order_count from orders
group by hour(order_time);


-- Join relevant tables to find the category-wise distribution of pizzas.
select category , count(name) from pizza_types
group by category;



-- Group the orders by date and calculate the average number of pizzas ordered per day.
select round(avg(sum_quantity),0) avg_pizzas_ordered_per_day from
(select orders.order_date , sum(order_details.quantity) as sum_quantity
from orders join order_details
on orders.order_id = order_details.order_id
group by orders.order_date)
as order_quantity;


-- Determine the top 3 most ordered pizza types based on revenue.
select pizza_types.name , sum(pizzas.price * order_details.quantity) as revenue
from pizza_types join pizzas
on pizza_types.pizza_type_id = pizzas.pizza_type_id
join order_details
on pizzas.pizza_id = order_details.pizza_id
group by pizza_types.name order by revenue desc limit 3;


-- Calculate the percentage contribution of each pizza type to total revenue.
SELECT pizza_types.name,
       CONCAT(ROUND(SUM(pizzas.price * order_details.quantity) /
       (SELECT SUM(pizzas.price * order_details.quantity)
        FROM order_details JOIN pizzas
        ON pizzas.pizza_id = order_details.pizza_id) * 100, 2), '%') AS revenue_percentage
FROM pizza_types
JOIN pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
JOIN order_details ON pizzas.pizza_id = order_details.pizza_id
GROUP BY pizza_types.name
ORDER BY SUM(pizzas.price * order_details.quantity) DESC;
    
  
  
-- Analyze the cumulative revenue generated over time.
SELECT order_date, ROUND(revenue, 2) AS daily_revenue,
       ROUND(SUM(revenue) OVER (ORDER BY order_date
       ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW), 2) AS cumulative_revenue
FROM (
    SELECT orders.order_date, SUM(order_details.quantity * pizzas.price) AS revenue
    FROM orders
    JOIN order_details ON orders.order_id = order_details.order_id
    JOIN pizzas ON order_details.pizza_id = pizzas.pizza_id
    GROUP BY orders.order_date
) AS daily_sales
ORDER BY order_date;
 
 
 
 
 
 
-- Determine the top 3 most ordered pizza types based on revenue for each pizza category.
SELECT category, name, revenue
FROM (
    SELECT category, name, revenue,
           RANK() OVER (PARTITION BY category ORDER BY revenue DESC) AS rn
    FROM (
        SELECT pizza_types.category, pizza_types.name,
               SUM(order_details.quantity * pizzas.price) AS revenue
        FROM pizza_types
        JOIN pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
        JOIN order_details ON pizzas.pizza_id = order_details.pizza_id
        GROUP BY pizza_types.category, pizza_types.name
    ) AS a
) AS b
WHERE rn <= 3
ORDER BY category, revenue DESC;





