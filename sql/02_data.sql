-- Только для новой базы с пустыми таблицами и исходными последовательностями.
-- Случайные значения при каждом запуске меняются.
BEGIN;

-- 1. КОФЕЙНИ

INSERT INTO branches (branch_name, city, opening_date)
VALUES
('Central Coffee', 'Moscow', '2022-03-15'),
('Morning Cup', 'Moscow', '2023-06-10'),
('Urban Beans', 'Moscow', '2021-11-20'),
('Green Corner', 'Moscow', '2024-02-01'),
('Riverside Coffee', 'Moscow', '2022-08-12'),
('Oak & Bean', 'Moscow', '2023-04-20'),
('Daily Grind', 'Moscow', '2021-09-05'),
('Corner Roast', 'Moscow', '2024-05-18'),
('Bloom Coffee', 'Moscow', '2022-12-01'),
('North Star Coffee', 'Moscow', '2025-01-15');


-- 2. СОТРУДНИКИ

INSERT INTO employees
(branch_id, employee_name, email, position)
VALUES
-- Central Coffee
(1, 'Anna Petrova', 'anna.petrova@coffee.ru', 'Barista'),
(1, 'Ivan Smirnov', 'ivan.smirnov@coffee.ru', 'Barista'),
(1, 'Maria Volkova', 'maria.volkova@coffee.ru', 'Manager'),
(1, 'Pavel Sokolov', 'pavel.sokolov@coffee.ru', 'Barista'),
(1, 'Elena Morozova', 'elena.morozova@coffee.ru', 'Barista'),

-- Morning Cup
(2, 'Dmitry Ivanov', 'dmitry.ivanov@coffee.ru', 'Barista'),
(2, 'Olga Kuznetsova', 'olga.kuznetsova@coffee.ru', 'Manager'),
(2, 'Artem Popov', 'artem.popov@coffee.ru', 'Barista'),
(2, 'Sofia Lebedeva', 'sofia.lebedeva@coffee.ru', 'Barista'),
(2, 'Nikita Kozlov', 'nikita.kozlov@coffee.ru', 'Barista'),

-- Urban Beans
(3, 'Alexandra Novikova', 'alex.novikova@coffee.ru', 'Manager'),
(3, 'Maxim Fedorov', 'maxim.fedorov@coffee.ru', 'Barista'),
(3, 'Victoria Morozova', 'victoria.morozova@coffee.ru', 'Barista'),
(3, 'Kirill Pavlov', 'kirill.pavlov@coffee.ru', 'Barista'),
(3, 'Daria Egorova', 'daria.egorova@coffee.ru', 'Barista'),

-- Green Corner
(4, 'Andrey Mikhailov', 'andrey.mikhailov@coffee.ru', 'Manager'),
(4, 'Polina Orlova', 'polina.orlova@coffee.ru', 'Barista'),
(4, 'Roman Volkov', 'roman.volkov@coffee.ru', 'Barista'),
(4, 'Alina Belova', 'alina.belova@coffee.ru', 'Barista'),
(4, 'Sergey Antonov', 'sergey.antonov@coffee.ru', 'Barista'),

-- Riverside Coffee
(5, 'Irina Sokolova', 'irina.sokolova@coffee.ru', 'Manager'),
(5, 'Mikhail Lebedev', 'mikhail.lebedev@coffee.ru', 'Barista'),

-- Oak & Bean
(6, 'Ekaterina Orlova', 'ekaterina.orlova@coffee.ru', 'Manager'),
(6, 'Denis Volkov', 'denis.volkov@coffee.ru', 'Barista'),

-- Daily Grind
(7, 'Natalia Smirnova', 'natalia.smirnova@coffee.ru', 'Manager'),
(7, 'Roman Ivanov', 'roman.ivanov@coffee.ru', 'Barista'),

-- Corner Roast
(8, 'Alina Petrova', 'alina.petrova@coffee.ru', 'Manager'),
(8, 'Maxim Orlov', 'maxim.orlov@coffee.ru', 'Barista'),

-- Bloom Coffee
(9, 'Sofia Ivanova', 'sofia.ivanova@coffee.ru', 'Manager'),
(9, 'Alexey Morozov', 'alexey.morozov@coffee.ru', 'Barista'),

-- North Star Coffee
(10, 'Elena Volkova', 'elena.volkova@coffee.ru', 'Manager'),
(10, 'Pavel Ivanov', 'pavel.ivanov@coffee.ru', 'Barista'),

-- Сотрудник без продаж
(10, 'Alexey Reserve', 'alexey.reserve@coffee.ru', 'Barista');


-- 3. КАТЕГОРИИ ТОВАРОВ

INSERT INTO categories (category_name)
VALUES
('Coffee'),
('Tea'),
('Desserts'),
('Bakery'),
('Other Drinks'),
('Breakfast'),
('Sandwiches'),
('Smoothies'),
('Cold Coffee'),
('Seasonal Specials');


-- 4. ТОВАРЫ

INSERT INTO products
(category_id, product_name, price)
VALUES

-- Coffee
(1, 'Espresso', 150),
(1, 'Americano', 190),
(1, 'Cappuccino', 250),
(1, 'Latte', 280),
(1, 'Flat White', 270),
(1, 'Mocha', 300),

-- Tea
(2, 'Black Tea', 180),
(2, 'Green Tea', 180),
(2, 'Earl Grey', 200),
(2, 'Fruit Tea', 230),
(2, 'Matcha Latte', 320),
(2, 'Herbal Tea', 210),

-- Desserts
(3, 'Cheesecake', 350),
(3, 'Brownie', 280),
(3, 'Tiramisu', 390),
(3, 'Carrot Cake', 320),
(3, 'Macarons', 250),
(3, 'Chocolate Muffin', 220),

-- Bakery
(4, 'Croissant', 180),
(4, 'Cinnamon Roll', 220),
(4, 'Sandwich', 320),
(4, 'Bagel', 200),
(4, 'Banana Bread', 240),
(4, 'Toast', 190),

-- Other Drinks
(5, 'Hot Chocolate', 290),
(5, 'Lemonade', 250),
(5, 'Orange Juice', 270),
(5, 'Milkshake', 330),
(5, 'Iced Tea', 230),
(5, 'Cocoa', 240),

-- Breakfast
(6, 'Oatmeal', 260),
(6, 'Granola Bowl', 320),
(6, 'Cheese Pancakes', 350),

-- Sandwiches
(7, 'Chicken Panini', 390),
(7, 'Avocado Toast', 420),
(7, 'Turkey Sandwich', 370),

-- Smoothies
(8, 'Berry Smoothie', 350),
(8, 'Banana Smoothie', 300),
(8, 'Mango Smoothie', 370),

-- Cold Coffee
(9, 'Iced Latte', 290),
(9, 'Frappe', 330),
(9, 'Cold Brew', 280),

-- Seasonal Specials
(10, 'Pumpkin Latte', 360),
(10, 'Gingerbread Latte', 380),
(10, 'Berry Tea Special', 310);


-- 5. ГЕНЕРАЦИЯ 600 ПРОДАЖ

WITH generated_sales AS MATERIALIZED (
    SELECT
        gs AS sale_num,

        -- Первые 10 продаж гарантируют
        -- наличие продаж у каждой кофейни.
        -- Остальные распределяются случайно.

        CASE
            WHEN gs <= 10 THEN gs
            ELSE floor(random() * 10)::int + 1
        END AS branch_id,

        -- Случайный товар из 45
        floor(random() * 45)::int + 1 AS product_id,

        -- Дата продажи: январь-июнь 2026
        DATE '2026-01-01'
        + floor(random() * 181)::int
        + floor(random() * 14)::int
          * INTERVAL '1 hour'
        + floor(random() * 60)::int
          * INTERVAL '1 minute'
        + INTERVAL '8 hours'
        AS sale_date,

        -- Количество товаров в продаже
        CASE
            WHEN random() < 0.75 THEN 1
            WHEN random() < 0.90 THEN 2
            ELSE 3
        END AS quantity

    FROM generate_series(1, 600) AS gs
)

INSERT INTO sales
(branch_id, employee_id, product_id, sale_date,
 quantity, total_amount)

SELECT
    gs.branch_id,
    e.employee_id,
    p.product_id,
    gs.sale_date,
    gs.quantity,
    p.price * gs.quantity AS total_amount

FROM generated_sales gs

JOIN products p
    ON p.product_id = gs.product_id

CROSS JOIN LATERAL (
    SELECT employee_id
    FROM employees
    WHERE branch_id = gs.branch_id
      AND employee_name <> 'Alexey Reserve'
    ORDER BY random()
    LIMIT 1
) e;


-- 6. ПРОВЕРКА ДАННЫХ

SELECT 'Branches' AS table_name, COUNT(*) AS records
FROM branches

UNION ALL

SELECT 'Employees', COUNT(*)
FROM employees

UNION ALL

SELECT 'Categories', COUNT(*)
FROM categories

UNION ALL

SELECT 'Products', COUNT(*)
FROM products

UNION ALL

SELECT 'Sales', COUNT(*)
FROM sales;


-- Продажи по кофейням

SELECT
    b.branch_name,
    COUNT(s.sale_id) AS sales_count,
    SUM(s.quantity) AS items_sold,
    SUM(s.total_amount) AS total_revenue

FROM branches b

LEFT JOIN sales s
    ON b.branch_id = s.branch_id

GROUP BY b.branch_id, b.branch_name

ORDER BY total_revenue DESC;

COMMIT;