-- 1. Продажи по кофейням и товарам
-- количество проданных товаров и выручку

SELECT
    b.branch_name,
    p.product_name,
    SUM(s.quantity) AS total_quantity,
    SUM(s.total_amount) AS total_revenue

FROM sales s
JOIN branches b
    ON s.branch_id = b.branch_id
JOIN products p
    ON s.product_id = p.product_id

GROUP BY b.branch_name, p.product_name
ORDER BY total_revenue DESC;

-- 2. Поиск сотрудников без продаж

SELECT
    e.employee_id,
    e.employee_name,
    b.branch_name

FROM employees e
JOIN branches b
    ON e.branch_id = b.branch_id
LEFT JOIN sales s
    ON e.employee_id = s.employee_id

WHERE s.sale_id IS NULL
ORDER BY b.branch_name, e.employee_name;

-- 3. Самые востребованные товары
-- товары, проданные в количестве не менее 20 штук

SELECT
    p.product_name,
    SUM(s.quantity) AS total_quantity,
    SUM(s.total_amount) AS total_revenue

FROM products p
JOIN sales s
    ON p.product_id = s.product_id

GROUP BY p.product_name

HAVING SUM(s.quantity) >= 20

ORDER BY total_quantity DESC, p.product_name
LIMIT 5;

-- 4. Кофейни с выручкой выше средней по сети

SELECT
    b.branch_name,
    SUM(s.total_amount) AS branch_revenue

FROM branches b
JOIN sales s
    ON b.branch_id = s.branch_id

GROUP BY b.branch_id, b.branch_name

HAVING SUM(s.total_amount) > (
    SELECT AVG(branch_revenue)
    FROM (
        SELECT SUM(total_amount) AS branch_revenue
        FROM sales
        GROUP BY branch_id
    ) AS branch_totals
)

ORDER BY branch_revenue DESC;

-- 5. Выручка по категориям товаров

SELECT
    c.category_name,
    SUM(s.quantity) AS items_sold,
    SUM(s.total_amount) AS total_revenue,
    ROUND(AVG(s.total_amount), 2) AS avg_sale_amount

FROM categories c
JOIN products p
    ON c.category_id = p.category_id
JOIN sales s
    ON p.product_id = s.product_id

GROUP BY c.category_name

ORDER BY total_revenue DESC;

-- 6. Динамика продаж по месяцам

SELECT
    DATE_TRUNC('month', sale_date) AS month,
    COUNT(*) AS sales_count,
    SUM(quantity) AS items_sold,
    SUM(total_amount) AS monthly_revenue

FROM sales

GROUP BY DATE_TRUNC('month', sale_date)

ORDER BY month;


