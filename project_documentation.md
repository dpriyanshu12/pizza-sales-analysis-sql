\# Pizza Sales Analysis Using SQL



\## 1. Project Overview



This project analyzes pizza sales data using MySQL to identify sales trends, customer ordering patterns, product performance, and revenue distribution.



The objective is to use SQL queries to transform raw sales data into meaningful business insights that can support better business decisions.



\## 2. Project Objectives



\- Calculate total orders and overall sales revenue.

\- Identify the highest-priced and most popular pizzas.

\- Analyze pizza sales by size and category.

\- Understand order distribution by hour and date.

\- Identify top-performing pizza types based on quantity and revenue.

\- Calculate the percentage contribution of each pizza type to total revenue.

\- Analyze daily and cumulative revenue.

\- Identify the top three revenue-generating pizzas within each category.



\## 3. Tools and Technologies



\- \*\*Database:\*\* MySQL

\- \*\*SQL Environment:\*\* MySQL Workbench

\- \*\*Language:\*\* SQL

\- \*\*Version Control:\*\* Git and GitHub



\## 4. Database Structure



The project uses four relational tables:



| Table | Description |

|---|---|

| `orders` | Contains order IDs, order dates, and order times. |

| `order\_details` | Contains order detail IDs, order IDs, pizza IDs, and quantities. |

| `pizzas` | Contains pizza IDs, pizza type IDs, sizes, and prices. |

| `pizza\_types` | Contains pizza type IDs, pizza names, and categories. |



\### Table Relationships



\- `orders.order\_id` connects with `order\_details.order\_id`.

\- `pizzas.pizza\_id` connects with `order\_details.pizza\_id`.

\- `pizza\_types.pizza\_type\_id` connects with `pizzas.pizza\_type\_id`.



These relationships allow the analysis to combine order, product, and pricing information.



\## 5. Business Questions and SQL Analysis



The project addresses the following 13 business questions:



1\. Retrieve the total number of orders placed.

2\. Calculate the total revenue generated from pizza sales.

3\. Identify the highest-priced pizza.

4\. Identify the most common pizza size ordered.

5\. List the top five most ordered pizza types along with their quantities.

6\. Find the total quantity of each pizza category ordered.

7\. Determine the distribution of orders by hour of the day.

8\. Find the category-wise distribution of pizza types in the product catalogue.

9\. Calculate the average number of pizzas ordered per day.

10\. Determine the top three pizza types based on revenue.

11\. Calculate the percentage contribution of each pizza type to total revenue.

12\. Analyze cumulative revenue generated over time.

13\. Determine the top three revenue-generating pizza types within each category.



\## 6. SQL Concepts Used



The analysis applies several SQL concepts:



\- SELECT, WHERE, ORDER BY and GROUP BY

\- Aggregate functions: COUNT(), SUM(), AVG(), ROUND()

\- JOIN operations

\- Subqueries

\- Date and time functions

\- String functions

\- Window functions

\- RANK() and PARTITION BY

\- Cumulative calculations using window functions



\## 7. Key Findings



The following results were verified during the analysis:



| Metric | Result |

|---|---:|

| Total orders placed | 21,350 |

| Total revenue | 817,860.05 |

| Average pizzas ordered per day (rounded) | 138 |

| Most common pizza size | Large (L) |

| Total pizzas ordered in Large size | 18,956 |



\### Additional Observations



\- The database contains 21,350 orders and 48,620 order-detail records.

\- The product catalogue contains 96 pizza variants and 32 pizza types.

\- Revenue contribution analysis identifies Thai Chicken Pizza as the highest contributor, at 5.31%.

\- The cumulative revenue analysis shows how daily sales build up over time.

\- Category-wise ranking identifies the leading revenue-generating pizza types in each category.



\## 8. Business Value



This analysis can help a pizza business:



\- Understand which products generate the most revenue.

\- Identify popular pizza sizes and categories.

\- Understand customer ordering patterns by time.

\- Evaluate product performance.

\- Support menu planning and sales strategies.

\- Monitor revenue performance over time.



\## 9. Conclusion



This project demonstrates how MySQL can be used to analyze relational sales data and extract meaningful business insights.



By applying joins, aggregate functions, subqueries, and window functions, the analysis answers 13 business questions related to sales performance, product popularity, and revenue trends.



The project strengthened practical SQL skills and provided hands-on experience in solving business-oriented data analysis problems.



\## 10. Project Files



\- `pizza\_sales\_analysis.sql` – SQL queries used for the analysis.

\- `README.md` – Project introduction and overview.

\- `documentation/` – Detailed project documentation.

\- `screenshots/` – Query outputs and analysis evidence.

\- `pizza\_sales/` – Dataset files.



\---



\*\*Project:\*\* Pizza Sales Analysis Using SQL  

\*\*Database:\*\* MySQL  

\*\*Author:\*\* Priyanshu Dhal

