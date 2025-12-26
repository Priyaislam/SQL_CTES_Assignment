-- ASSIGNMENT 3: Subqueries in the WHERE clause

-- View all products from Wicked Choccy's
SELECT	*
FROM	products
WHERE	factory = "Wicked Choccy's";

-- Return products where the unit price is less than
-- the unit price of all products from Wicked Choccy's
SELECT	*
FROM	products
WHERE	unit_price <
		ALL (SELECT	unit_price
			 FROM	products
			 WHERE	factory = "Wicked Choccy's");

-- ASSIGNMENT 4: CTEs

-- View the orders and products tables
SELECT * FROM orders;
SELECT * FROM products;

SELECT o.order_id, o.product_id, o.units, p.unit_price,
       o.units * p.unit_price AS amount_spent
FROM orders o LEFT JOIN products p
     ON o.product_id = p.product_id;

-- Return all order over $200
SELECT o.order_id, 
       SUM(o.units * p.unit_price) AS total_amount_spent
FROM orders o LEFT JOIN products p
     ON o.product_id = p.product_id
GROUP BY o.order_id
HAVING total_amount_spent > 200
ORDER BY total_amount_spent DESC;

-- Return the num of  order over $200
WITH tas AS (SELECT o.order_id, 
       SUM(o.units * p.unit_price) AS total_amount_spent
FROM orders o LEFT JOIN products p
     ON o.product_id = p.product_id
GROUP BY o.order_id
HAVING total_amount_spent > 200
ORDER BY total_amount_spent DESC)

SELECT COUNT(*)
FROM tas

-- Assignment 5:

WITH fp AS (SELECT	factory, product_name FROM	products),
     fn AS (SELECT	 factory, COUNT(product_id) AS num_products
             FROM	 products
             GROUP BY factory)
SELECT	fp.factory, fp.product_name, fn.num_products
FROM    fp LEFT JOIN fn
ON fp.factory = fn.factory
ORDER BY fp.factory, fp.product_name;