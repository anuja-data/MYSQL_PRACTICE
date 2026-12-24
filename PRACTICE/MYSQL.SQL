-- 1. DATABASE COMMANDS (DDL)
SHOW DATABASES;
CREATE DATABASE IF NOT EXISTS agricyle_db;
USE agricyle_db;
-- DROP DATABASE agricyle_db; -- Warning: Deletes entire database


-- 2. TABLE CREATION & CONSTRAINTS (DDL)
CREATE TABLE IF NOT EXISTS buyers (
    buyer_id INT PRIMARY KEY AUTO_INCREMENT,
    buyer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    city VARCHAR(50) DEFAULT 'Pune',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS waste (
    waste_id INT PRIMARY KEY AUTO_INCREMENT,
    crop_name VARCHAR(100) NOT NULL,
    price_per_kg DECIMAL(10, 2) CHECK (price_per_kg > 0),
    quantity_kg INT NOT NULL,
    distance INT NOT NULL,
    status ENUM('Available', 'Sold', 'Pending') DEFAULT 'Available'
);

CREATE TABLE IF NOT EXISTS orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    buyer_id INT,
    waste_id INT,
    order_quantity INT NOT NULL,
    total_price DECIMAL(10, 2) NOT NULL,
    order_status VARCHAR(50) DEFAULT 'In Progress',
    order_date DATE DEFAULT (CURRENT_DATE),
    FOREIGN KEY (buyer_id) REFERENCES buyers(buyer_id) ON DELETE CASCADE,
    FOREIGN KEY (waste_id) REFERENCES waste(waste_id) ON DELETE CASCADE
);

-- Inspect table structure
SHOW TABLES;
DESCRIBE buyers;


-- 3. ALTER & DROP TABLE COMMANDS (DDL)
ALTER TABLE buyers ADD COLUMN phone VARCHAR(15);
ALTER TABLE buyers MODIFY COLUMN phone VARCHAR(20);
ALTER TABLE buyers RENAME COLUMN phone TO contact_no;
ALTER TABLE buyers DROP COLUMN contact_no;

-- TRUNCATE TABLE orders; -- Clears all rows, keeps table structure
-- DROP TABLE orders;     -- Deletes table completely



-- 4. INSERT DATA (DML - CREATE)
INSERT INTO buyers (buyer_name, email, city)
VALUES ('Green Earth', 'contact@greenearth.com', 'Pune');

INSERT INTO buyers (buyer_name, email, city)
VALUES 
    ('Eco Farms', 'info@ecofarms.com', 'Mumbai'),
    ('AgriTech Solutions', 'hello@agritech.in', 'Nashik'),
    ('BioFuel Corp', 'support@biofuel.com', 'Pune');

INSERT INTO waste (crop_name, price_per_kg, quantity_kg, distance, status)
VALUES 
    ('Rice Straw', 4.00, 500, 8, 'Available'),
    ('Corn Stalks', 3.00, 300, 14, 'Available'),
    ('Rice Husk', 5.00, 450, 20, 'Available'),
    ('Sugarcane Bagasse', 6.50, 800, 35, 'Sold');

INSERT INTO orders (buyer_id, waste_id, order_quantity, total_price, order_status)
VALUES 
    (1, 1, 100, 400.00, 'In Progress'),
    (1, 2, 50, 150.00, 'Delivered'),
    (2, 3, 200, 1000.00, 'In Progress');



-- 5. SELECT, FILTERING & OPERATORS (DQL - READ)

-- Select all columns or specific columns
SELECT * FROM waste;
SELECT crop_name, price_per_kg, distance FROM waste;

-- Distinct values
SELECT DISTINCT city FROM buyers;

-- WHERE with Comparison & Logical Operators (AND, OR, NOT)
SELECT * FROM waste WHERE status = 'Available' AND distance <= 25;
SELECT * FROM buyers WHERE city = 'Pune' OR city = 'Mumbai';
SELECT * FROM waste WHERE NOT status = 'Sold';

-- IN, BETWEEN, IS NULL
SELECT * FROM buyers WHERE city IN ('Pune', 'Nashik');
SELECT * FROM waste WHERE price_per_kg BETWEEN 3.00 AND 5.00;
SELECT * FROM buyers WHERE email IS NOT NULL;

-- Pattern Matching with LIKE (% = any characters, _ = single character)
SELECT * FROM waste WHERE crop_name LIKE 'Rice%';
SELECT * FROM buyers WHERE buyer_name LIKE '%Farms%';



-- 6. SORTING & PAGINATION
SELECT * FROM waste ORDER BY distance ASC;
SELECT * FROM waste ORDER BY price_per_kg DESC;
SELECT * FROM waste WHERE status = 'Available' ORDER BY distance ASC LIMIT 2;
SELECT * FROM waste LIMIT 2 OFFSET 1;



-- 7. UPDATE & DELETE (DML)
UPDATE waste 
SET price_per_kg = 4.50, status = 'Available' 
WHERE waste_id = 1;

DELETE FROM orders WHERE order_id = 3;


-- 8. AGGREGATE FUNCTIONS, GROUP BY & HAVING
SELECT 
    COUNT(*) AS total_listings,
    SUM(quantity_kg) AS total_stock_kg,
    AVG(price_per_kg) AS avg_price,
    MIN(distance) AS nearest_km,
    MAX(distance) AS farthest_km
FROM waste;

-- Group by status and filter groups using HAVING
SELECT status, COUNT(*) AS item_count, SUM(quantity_kg) AS total_qty
FROM waste
GROUP BY status
HAVING SUM(quantity_kg) > 400;


-- 9. JOINS (COMBINING MULTIPLE TABLES)
-- INNER JOIN: Only matching records in both tables
SELECT 
    o.order_id,
    b.buyer_name,
    w.crop_name,
    o.order_quantity,
    o.total_price,
    o.order_status
FROM orders o
INNER JOIN buyers b ON o.buyer_id = b.buyer_id
INNER JOIN waste w ON o.waste_id = w.waste_id;

-- LEFT JOIN: All buyers, even if they have no orders
SELECT b.buyer_name, o.order_id, o.total_price
FROM buyers b
LEFT JOIN orders o ON b.buyer_id = o.buyer_id;

-- RIGHT JOIN: All orders and matching buyer details
SELECT b.buyer_name, o.order_id, o.total_price
FROM buyers b
RIGHT JOIN orders o ON b.buyer_id = o.buyer_id;


-- 10. SUBQUERIES, VIEWS & INDEXES
-- Subquery: Waste items priced above average
SELECT crop_name, price_per_kg
FROM waste
WHERE price_per_kg > (SELECT AVG(price_per_kg) FROM waste);

-- Create a Virtual View
CREATE OR REPLACE VIEW available_nearby_waste AS
SELECT waste_id, crop_name, price_per_kg, distance
FROM waste
WHERE status = 'Available' AND distance <= 25;

SELECT * FROM available_nearby_waste;

-- Create an Index for faster lookups
CREATE INDEX idx_waste_status ON waste(status);



-- 11. TRANSACTIONS (ACID CONTROL)
START TRANSACTION;
UPDATE waste SET quantity_kg = quantity_kg - 50 WHERE waste_id = 1;
INSERT INTO orders (buyer_id, waste_id, order_quantity, total_price) VALUES (1, 1, 50, 225.00);
COMMIT;    -- Save changes permanently
-- ROLLBACK; -- Undo changes if something goes wrong
