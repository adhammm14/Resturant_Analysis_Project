SELECT MIN(order_date), MAX(order_date) FROM `sql-practice-501906.restaurant_data.order_details`;

SELECT COUNT(DISTINCT order_id) FROM `sql-practice-501906.restaurant_data.order_details`
WHERE order_date>= (SELECT MIN(order_date) FROM `sql-practice-501906.restaurant_data.order_details`) 
AND order_date<=(SELECT MAX(order_date) FROM `sql-practice-501906.restaurant_data.order_details`);

SELECT COUNT(item_id) FROM `sql-practice-501906.restaurant_data.order_details`
WHERE order_date>= (SELECT MIN(order_date) FROM `sql-practice-501906.restaurant_data.order_details`) 
AND order_date<=(SELECT MAX(order_date) FROM `sql-practice-501906.restaurant_data.order_details`);


SELECT order_id, COUNT(item_id) AS num_items FROM `sql-practice-501906.restaurant_data.order_details`
WHERE order_date>= (SELECT MIN(order_date) FROM `sql-practice-501906.restaurant_data.order_details`) 
AND order_date<=(SELECT MAX(order_date) FROM `sql-practice-501906.restaurant_data.order_details`)
GROUP BY order_id
ORDER BY num_items DESC;

-- WITH orders_list AS  (
  SELECT order_id, COUNT(item_id) AS num_items FROM `sql-practice-501906.restaurant_data.order_details`
  WHERE order_date>= (SELECT MIN(order_date) FROM `sql-practice-501906.restaurant_data.order_details`) 
  AND order_date<=(SELECT MAX(order_date) FROM `sql-practice-501906.restaurant_data.order_details`)
  GROUP BY order_id
  HAVING num_items>12
  ORDER BY num_items DESC
  -- )

-- SELECT *
-- FROM orders_list
-- WHERE num_items > 12;