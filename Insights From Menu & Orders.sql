WITH menu_orders AS (
  SELECT * 
  FROM `sql-practice-501906.restaurant_data.order_details`
  LEFT JOIN `sql-practice-501906.restaurant_data.menu_items`
  ON SAFE_CAST(item_id AS INT64) = menu_item_id
  )

SELECT item_name, category, COUNT(order_details_id) AS num_orders
FROM menu_orders
GROUP BY item_name, category
ORDER BY num_orders DESC;


WITH menu_orders AS (
  SELECT * 
  FROM `sql-practice-501906.restaurant_data.order_details`
  LEFT JOIN `sql-practice-501906.restaurant_data.menu_items`
  ON SAFE_CAST(item_id AS INT64) = menu_item_id
  )

SELECT order_id, sum(price) AS total_spend
FROM menu_orders
GROUP BY order_id
ORDER BY total_spend DESC;


WITH items_numbers AS(
  SELECT item_id, COUNT(*) AS number_of_orders
  FROM `sql-practice-501906.restaurant_data.order_details`
  GROUP BY item_id)

SELECT item_id, item_name, number_of_orders 
FROM items_numbers
INNER JOIN `sql-practice-501906.restaurant_data.menu_items`
ON SAFE_CAST(item_id AS INT64) = menu_item_id
ORDER BY number_of_orders DESC;


