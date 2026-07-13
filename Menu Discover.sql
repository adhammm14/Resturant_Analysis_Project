SELECT count(*) From `sql-practice-501906.restaurant_data.menu_items`;

SELECT * From `sql-practice-501906.restaurant_data.menu_items`
where price = (SELECT MIN(price) From `sql-practice-501906.restaurant_data.menu_items`);

SELECT * From `sql-practice-501906.restaurant_data.menu_items`
where price = (SELECT MAX(price) From `sql-practice-501906.restaurant_data.menu_items`);

SELECT * From `sql-practice-501906.restaurant_data.menu_items`
WHERE category = 'Italian'
ORDER BY price
LIMIT 1;

SELECT * From `sql-practice-501906.restaurant_data.menu_items`
WHERE category = 'Italian'
ORDER BY price DESC
LIMIT 1;

SELECT category, count(*), AVG(price) as AVG_PRICE FROM `sql-practice-501906.restaurant_data.menu_items` 
GROUP BY category
ORDER BY AVG_PRICE;

