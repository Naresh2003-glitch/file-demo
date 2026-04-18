# Q1. Total Revenue
-- select sum(amount) as total_revenue from orders;

# Q2. Total orders per customer
-- select customer_id, count(amount) as total_orders from orders
-- group by customer_id;

# Q3. Top customer by spending
-- select customer_id, sum(amount) as total_spend from orders
-- group by customer_id
-- order by spending_amount desc
-- limit 1; 

# Q4. Customer name with total spending
-- select c.name, sum(o.amount) as total_spend
-- from customers c
-- join orders o
-- on c.customer_id = o.customer_id
-- group by c.name;

# Q5. Customers who never ordered
-- select c.name from customers c
-- left join orders o
-- on c.customer_id = o.customer_id
-- where o.customer_id is null;

# Q6. Monthly revenue
-- select extract(month from order_date) as month,sum(amount) as revanue from orders
-- group by month;

# Q7. Total revenue per product
-- select product_id, sum(quantity * price) as revenue
-- from order_items
-- group by product_id;

# Q8. Most sold product (by quantity)
-- select product_id,sum(quantity) total_qty from order_items
-- group by product_id
-- order by total_qty desc
-- limit 1;

# Q9. Revenue by category
-- select p.category, sum(o.quantity * o.price) as revenue
-- from products p
-- join order_items o
-- on p.product_id = o.product_id
-- group by p.category ;

# Q10. Highest revenue generating product
-- select p.product_name, sum(o.quantity * o.price) as revenue from order_items o
-- join products p
-- on o.product_id = p.product_id
-- group by product_name
-- order by revenue desc
-- limit 1;

# Q11. Repeat customers 
-- select customer_id, count(*) from orders
-- group by customer_id
-- having count(*) > 1;

# Q12. Average order value per customer
-- select customer_id, avg(amount) as order_value from orders
-- group by customer_id;

# Q13. Running total of revenue
-- select order_date, sum(amount) over (order by order_date) as running_total from orders;

# Q14. Rank customers by spending
-- select customer_id, sum(amount) as total_spend,
-- rank() over(order by sum(amount) desc) as rnk 
-- from orders
-- group by customer_id;





select * from products;
select * from order_items;
select * from customers;
select * from orders;