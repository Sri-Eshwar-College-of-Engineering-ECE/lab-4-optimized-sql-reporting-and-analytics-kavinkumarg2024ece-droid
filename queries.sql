-- Sales Trend
SELECT 
    MONTH(order_date) AS month,
    COUNT(*) AS total_orders
FROM orders
GROUP BY MONTH(order_date);

-- Top Products
SELECT 
    p.product_name,
    SUM(oi.quantity) AS total_sold
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sold DESC;

-- Customer Behavior
SELECT 
    c.name,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.name
ORDER BY total_orders DESC;

-- CTE
WITH product_sales AS (
    SELECT 
        product_id,
        SUM(quantity) AS total_sales
    FROM order_items
    GROUP BY product_id
)
SELECT * FROM product_sales;

-- Window Function
SELECT 
    product_id,
    SUM(quantity) AS total_sales,
    RANK() OVER (ORDER BY SUM(quantity) DESC) AS rank_position
FROM order_items
GROUP BY product_id;