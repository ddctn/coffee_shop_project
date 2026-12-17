
-- 1. Таблица кофеен
CREATE TABLE branches (
    branch_id SERIAL PRIMARY KEY,
    branch_name VARCHAR(100) NOT NULL UNIQUE,
    city VARCHAR(100) NOT NULL,
    opening_date DATE NOT NULL
);

-- 2. Таблица сотрудников
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    branch_id INTEGER NOT NULL REFERENCES branches(branch_id),
    employee_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    position VARCHAR(50) NOT NULL
);

-- 3. Таблица категорий
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE
);

-- 4. Таблица товаров
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INTEGER NOT NULL REFERENCES categories(category_id),
    product_name VARCHAR(100) NOT NULL UNIQUE,
    price NUMERIC(10,2) NOT NULL CHECK (price > 0)
);

-- 5. Таблица продаж
CREATE TABLE sales (
    sale_id SERIAL PRIMARY KEY,
    branch_id INTEGER NOT NULL REFERENCES branches(branch_id),
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    sale_date TIMESTAMP NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    total_amount NUMERIC(10,2) NOT NULL CHECK (total_amount > 0)
);
