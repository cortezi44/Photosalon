-- Laboratory 3: photosalon

CREATE DATABASE IF NOT EXISTS `photosalon` CHARACTER SET utf8mb4;

USE `photosalon`;

CREATE TABLE `customer` (
  `customer_id` INT NOT NULL AUTO_INCREMENT,
  `first_name` VARCHAR(30) NOT NULL,
  `last_name` VARCHAR(30) NOT NULL,
  `phone_number` VARCHAR(20) NOT NULL,
  `email` VARCHAR(100) NULL,
  PRIMARY KEY (`customer_id`)
) ENGINE=InnoDB;

CREATE TABLE `employee` (
  `employee_id` INT NOT NULL AUTO_INCREMENT,
  `first_name` VARCHAR(30) NOT NULL,
  `last_name` VARCHAR(30) NOT NULL,
  `position` VARCHAR(40) NOT NULL,
  `phone_number` VARCHAR(20) NOT NULL,
  PRIMARY KEY (`employee_id`)
) ENGINE=InnoDB;

CREATE TABLE `category` (
  `category_id` INT NOT NULL AUTO_INCREMENT,
  `category_name` VARCHAR(60) NOT NULL,
  PRIMARY KEY (`category_id`)
) ENGINE=InnoDB;

CREATE TABLE `service` (
  `service_id` INT NOT NULL AUTO_INCREMENT,
  `category_id` INT NOT NULL,
  `service_name` VARCHAR(80) NOT NULL,
  `description` VARCHAR(255) NOT NULL,
  `price` DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (`service_id`),
  FOREIGN KEY (`category_id`) REFERENCES `category` (`category_id`),
  CHECK (price >= 0)
) ENGINE=InnoDB;

CREATE TABLE `orders` (
  `orders_id` INT NOT NULL AUTO_INCREMENT,
  `customer_id` INT NOT NULL,
  `employee_id` INT NOT NULL,
  `service_id` INT NOT NULL,
  `order_date` DATETIME NOT NULL,
  `quantity` INT NOT NULL,
  `status` VARCHAR(20) NOT NULL,
  `total_price` DECIMAL(12,2) NOT NULL,
  PRIMARY KEY (`orders_id`),
  FOREIGN KEY (`customer_id`) REFERENCES `customer` (`customer_id`),
  FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`),
  FOREIGN KEY (`service_id`) REFERENCES `service` (`service_id`),
  CHECK (quantity > 0),
  CHECK (total_price >= 0),
  CHECK (status IN ('нове', 'у роботі', 'виконане', 'скасоване'))
) ENGINE=InnoDB;

ALTER TABLE customer ADD UNIQUE (email);
ALTER TABLE category ADD UNIQUE (category_name);
ALTER TABLE service ADD UNIQUE (category_id, service_name);
ALTER TABLE orders ALTER COLUMN quantity SET DEFAULT 1, ALTER COLUMN status SET DEFAULT 'нове';
