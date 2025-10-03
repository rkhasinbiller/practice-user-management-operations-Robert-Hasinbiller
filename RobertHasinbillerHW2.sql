
USE online_store;


SELECT
  o.id AS order_id,
  CONCAT(c.first_name, ' ', c.last_name) AS customer,
  o.total_amount,
  o.order_date
FROM orders o
JOIN customers c ON c.id = o.customer_id
ORDER BY o.id;


SELECT
  o.id AS order_id,
  COALESCE(CONCAT(c.first_name, ' ', c.last_name), 'Guest') AS customer,
  o.total_amount,
  o.order_date
FROM orders o
LEFT JOIN customers c ON c.id = o.customer_id
ORDER BY o.id;


SELECT
  c.id,
  CONCAT(c.first_name, ' ', c.last_name) AS customer,
  COUNT(o.id) AS orders_count
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.id
GROUP BY c.id, c.first_name, c.last_name
ORDER BY orders_count DESC, customer;


SELECT
  c.id,
  CONCAT(c.first_name, ' ', c.last_name) AS customer,
  IFNULL(SUM(o.total_amount), 0) AS total_spent
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.id
GROUP BY c.id, c.first_name, c.last_name
ORDER BY total_spent DESC;


SELECT
  c.id,
  CONCAT(c.first_name, ' ', c.last_name) AS customer,
  COUNT(o.id) AS orders_count
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.id
GROUP BY c.id, c.first_name, c.last_name
HAVING COUNT(o.id) >= 2
ORDER BY orders_count DESC;


SELECT
  c.id,
  CONCAT(c.first_name, ' ', c.last_name) AS customer,
  SUM(o.total_amount) AS total_spent
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.id
GROUP BY c.id, c.first_name, c.last_name
HAVING SUM(o.total_amount) > (SELECT AVG(total_amount) FROM orders)
ORDER BY total_spent DESC;
