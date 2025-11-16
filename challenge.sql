-- challenge.sql 
-- Tool used: VSCode + SQLTools (Sqlite)
-- Validation: Ran each query in SQLTools on bais_sqlite.db


-- TASK 1 - Top 5 Customers by Total Spend
SELECT
    c.first_name || ' ' || c.last_name AS customer_full_name,
    SUM(oi.quantity * oi.unit_price) AS total_spend
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
GROUP BY c.id
ORDER BY total_spend DESC
LIMIT 5;


-- TASK 2 - Total Revenue by Product Category
SELECT
    p.category,
    SUM(oi.quantity * oi.unit_price) AS revenue
FROM products p
JOIN order_items oi ON p.id = oi.product_id
JOIN orders o ON o.id = oi.order_id
GROUP BY p.category
ORDER BY revenue DESC;


-- TASK 3 - Employees Earning Above Department Average
WITH dept_avg AS (
    SELECT
        department_id,
        AVG(salary) AS dept_avg_salary
    FROM employees
    GROUP BY department_id
)
SELECT
    e.first_name,
    e.last_name,
    d.name AS department_name,
    e.salary AS employee_salary,
    da.dept_avg_salary
FROM employees e
JOIN departments d ON e.department_id = d.id
JOIN dept_avg da ON e.department_id = da.department_id
WHERE e.salary > da.dept_avg_salary
ORDER BY d.name, e.salary DESC;


-- TASK 4 - Cities with Most Loyal Customers
SELECT
    city,
    COUNT(*) AS gold_customer_count
FROM customers
WHERE loyalty_level = 'Gold'
GROUP BY city
ORDER BY gold_customer_count DESC, city;