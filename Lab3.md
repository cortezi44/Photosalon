# Лабораторна робота №3 — Фотосалон (варіант №32)

## Фізична модель бази даних

Визначено таблиці, типи даних, первинні та зовнішні ключі.

![Фізична модель](photosalon_Lab3.png)

## Зв’язки (N:1)

- `service.category_id` → `category.category_id`
- `orders.customer_id` → `customer.customer_id`
- `orders.employee_id` → `employee.employee_id`
- `orders.service_id` → `service.service_id`

## Особливості

Типи даних визначено на основі атрибутів лабораторної №2. Телефон зберігається як текст, грошові суми — DECIMAL. Одне замовлення містить одну послугу.

SQL-скрипт для MySQL 8.0.16+: [photosalon.sql](photosalon.sql). Діаграма підготовлена програмно, не експортована з DBDesigner.

## Висновок

Розроблено фізичну модель бази даних та SQL-скрипт створення таблиць і зв’язків.
