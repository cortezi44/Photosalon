USE photosalon;

-- Запит 1
SELECT * FROM customer ORDER BY last_name;

-- Запит 2
SELECT DISTINCT position FROM employee ORDER BY position;

-- Запит 3
SELECT service_name, price FROM service ORDER BY service_name;

-- Запит 4
SELECT * FROM service WHERE price BETWEEN 100 AND 500 ORDER BY price;

-- Запит 5
SELECT * FROM service WHERE service_name LIKE '%фото%' OR description LIKE '%фото%';

-- Запит 6
SELECT * FROM orders WHERE status IN ('нове','у роботі') AND quantity > 0 ORDER BY order_date DESC;

-- Запит 7
SELECT * FROM customer WHERE email IS NULL;
