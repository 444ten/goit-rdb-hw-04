-- =====================================================================
-- ПУНКТ 1: Створення бази даних та таблиць (DDL)
-- =====================================================================
CREATE SCHEMA IF NOT EXISTS LibraryManagement;
USE LibraryManagement;

CREATE TABLE authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    author_name VARCHAR(255) NOT NULL
);

CREATE TABLE genres (
    genre_id INT AUTO_INCREMENT PRIMARY KEY,
    genre_name VARCHAR(255) NOT NULL
);

CREATE TABLE books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    publication_year YEAR,
    author_id INT,
    genre_id INT,
    FOREIGN KEY (author_id) REFERENCES authors(author_id),
    FOREIGN KEY (genre_id) REFERENCES genres(genre_id)
);

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255)
);

CREATE TABLE borrowed_books (
    borrow_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT,
    user_id INT,
    borrow_date DATE,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES books(book_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);


-- =====================================================================
-- ПУНКТ 2: Заповнення таблиць тестовими даними (DML)
-- =====================================================================
INSERT INTO authors (author_name) VALUES ('Джордж Орвелл'), ('Рей Бредбері');

INSERT INTO genres (genre_name) VALUES ('Антиутопія'), ('Наукова фантастика');

INSERT INTO books (title, publication_year, author_id, genre_id) 
VALUES ('1984', 1949, 1, 1), ('Марсіанські хроніки', 1950, 2, 2);

INSERT INTO users (username, email) 
VALUES ('Іван Коваленко', 'ivan@example.com'), ('Марія Шевченко', 'maria@example.com');

INSERT INTO borrowed_books (book_id, user_id, borrow_date, return_date) 
VALUES (1, 1, '2023-10-01', '2023-10-15'), (2, 2, '2023-10-05', NULL);


-- =====================================================================
-- ПУНКТ 3: Перехід до бази з Теми 3 та об'єднання всіх таблиць
-- =====================================================================
USE test_db; 

SELECT *
FROM order_details od
INNER JOIN orders o ON od.order_id = o.id
INNER JOIN customers c ON o.customer_id = c.id
INNER JOIN products p ON od.product_id = p.id
INNER JOIN categories cat ON p.category_id = cat.id
INNER JOIN employees e ON o.employee_id = e.employee_id
INNER JOIN shippers s ON o.shipper_id = s.id
INNER JOIN suppliers sup ON p.supplier_id = sup.id;


-- =====================================================================
-- ПУНКТ 4: Виконання умовних запитів
-- =====================================================================

-- Пункт 4.1: Визначення кількості рядків за допомогою COUNT
SELECT COUNT(*) AS total_rows
FROM order_details od
INNER JOIN orders o ON od.order_id = o.id
INNER JOIN customers c ON o.customer_id = c.id
INNER JOIN products p ON od.product_id = p.id
INNER JOIN categories cat ON p.category_id = cat.id
INNER JOIN employees e ON o.employee_id = e.employee_id
INNER JOIN shippers s ON o.shipper_id = s.id
INNER JOIN suppliers sup ON p.supplier_id = sup.id;

-- Пункт 4.2: Зміна декількох INNER JOIN на LEFT JOIN
SELECT COUNT(*) AS total_rows_left_join
FROM order_details od
LEFT JOIN orders o ON od.order_id = o.id
LEFT JOIN customers c ON o.customer_id = c.id
LEFT JOIN products p ON od.product_id = p.id
LEFT JOIN categories cat ON p.category_id = cat.id
LEFT JOIN employees e ON o.employee_id = e.employee_id
LEFT JOIN shippers s ON o.shipper_id = s.id
LEFT JOIN suppliers sup ON p.supplier_id = sup.id;

-- "Кількість рядків у запитах 4.1 та 4.2 не змінилася, 
-- оскільки всі записи в таблицях мають строгу посилальну цілісність 
-- (відсутні замовлення без клієнтів, товари без категорій тощо)."

-- Пункти 4.3 - 4.7: Об'єднаний фінальний запит
SELECT 
    cat.name AS category_name,                        -- Вибір імені категорії
    COUNT(*) AS row_count,                            -- Пункт 4.4: Порахувати кількість рядків у групі
    AVG(od.quantity) AS avg_quantity                  -- Пункт 4.4: Знайти середню кількість товару
FROM order_details od
INNER JOIN orders o ON od.order_id = o.id
INNER JOIN customers c ON o.customer_id = c.id
INNER JOIN products p ON od.product_id = p.id
INNER JOIN categories cat ON p.category_id = cat.id
INNER JOIN employees e ON o.employee_id = e.employee_id
INNER JOIN shippers s ON o.shipper_id = s.id
INNER JOIN suppliers sup ON p.supplier_id = sup.id
WHERE e.employee_id > 3 AND e.employee_id <= 10       -- Пункт 4.3: Фільтр по employee_id
GROUP BY cat.name                                     -- Пункт 4.4: Згрупувати за іменем категорії
HAVING AVG(od.quantity) > 21                          -- Пункт 4.5: Відфільтрувати групи (середня кількість > 21)
ORDER BY row_count DESC                               -- Пункт 4.6: Відсортувати за спаданням кількості рядків
LIMIT 4 OFFSET 1;                                    -- Пункт 4.7: Чотири рядки з пропущеним першим рядком

