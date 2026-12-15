USE photosalon;

-- 1. Замовлення, послуги, категорії та клієнти
SELECT o.orders_id, s.service_name, k.category_name, c.first_name, c.last_name, o.order_date FROM orders o JOIN service s ON o.service_id=s.service_id JOIN category k ON s.category_id=k.category_id JOIN customer c ON o.customer_id=c.customer_id ORDER BY o.orders_id;

-- 2. Працівники та послуги за період
SELECT e.first_name, e.last_name, s.service_name, o.order_date FROM employee e JOIN orders o ON e.employee_id=o.employee_id JOIN service s ON o.service_id=s.service_id WHERE o.order_date >= '2023-07-01' AND o.order_date < '2023-10-02' ORDER BY o.orders_id;

-- 3. Клієнти з замовленнями та без них
SELECT c.customer_id, c.last_name, c.first_name, o.orders_id, o.order_date FROM customer c LEFT JOIN orders o ON c.customer_id=o.customer_id UNION ALL SELECT c.customer_id, c.last_name, c.first_name, o.orders_id, o.order_date FROM orders o LEFT JOIN customer c ON o.customer_id=c.customer_id WHERE c.customer_id IS NULL ORDER BY orders_id;
