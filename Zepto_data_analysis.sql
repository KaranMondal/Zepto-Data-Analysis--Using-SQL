CREATE DATABASE zepto_project;
USE zepto_project;

#Row Count
SELECT COUNT(*) FROM zepto_v2;

#Adding Primary Key Column
ALTER TABLE zepto_v2 ADD COLUMN sku_id INT AUTO_INCREMENT PRIMARY KEY FIRST;

#Renaming category column
ALTER TABLE zepto_v2 CHANGE COLUMN ï»¿Category category TEXT;

#Viewing First 10 values of the Table
SELECT * FROM zepto_v2 LIMIT 10;

#Null values count
SELECT COUNT(*) FROM zepto_v2 WHERE category IS NUll or name is null or mrp is null or discountPercent is null or availableQuantity is null or discountedSellingPrice is null or weightInGms is null or outOfStock is null or quantity is null;

#Different Product Categories
SELECT distinct category FROM zepto_v2 ORDER BY category;

#Products in stock vs out of stock
SELECT outOfStock, Count(sku_id) FROM zepto_v2 GROUP BY outOfStock;

#Maximum Selling Products
SELECT name, COUNT(sku_id) AS "Number of SKUs" FROM zepto_v2 GROUP BY name HAVING count(sku_id) ORDER BY COUNT(sku_id) DESC;

#Products with Price=0. If present then deleting
SELECT * FROM zepto_v2 WHERE mrp = 0;
DELETE from zepto_v2 where mrp = 0;

#Updating mrp from paise to rupee
UPDATE zepto_v2 SET mrp = mrp/100.00, discountedSellingPrice = discountedSellingPrice/100.00;
SELECT mrp, discountedSellingPrice FROM zepto_v2;

#Q1. Find the top 10 best-value products based on the discount percentage.
SELECT * FROM zepto_v2 ORDER BY discountPercent DESC LIMIT 10;

#02.What are the Products with High MRP but Out of Stock
SELECT sku_id, name, mrp, outOfStock FROM zepto_v2 WHERE outOfStock = 'TRUE' and mrp > 300 ORDER BY mrp DESC;

#Q3.Calculate Estimated Revenue for each category
SELECT category, SUM(discountedSellingPrice * availableQuantity) AS total_revenue FROM zepto_v2 GROUP BY category ORDER BY total_revenue DESC;

#Q4. Find all products where MRP is greater than 500 and discount is less than 10%.
SELECT category, name, mrp, discountPercent FROM zepto_v2 Where mrp > 500 and  discountPercent < 10 order by discountPercent DESC;

#Q5. Identify the top 5 categories offering the highest average discount percentage.
SELECT category, AVG(discountPercent) AS avg_disc FROM zepto_v2 GROUP BY category ORDER BY avg_disc DESC LIMIT 5;

#Q6. Find the price per gram for products above 100g and sort by best value.
SELECT category, discountedSellingPrice, discountedSellingprice/weightInGms as pricepergm FROM zepto_v2 WHERE weightInGms > 100 ORDER BY pricepergm DESC;

#Q7.Group the products into categories like Low, Medium, Bulk.
SELECT DISTINCT name, weightInGms, CASE WHEN weightInGms < 1000 THEN 'Low' WHEN weightInGms < 5000 THEN 'Medium' ELSE 'Bulk' END AS wtCategory FROM zepto_v2;

#Q8. What is the Total Inventory Weight Per Category
SELECT category, SUM(weightInGms*availableQuantity) AS totalWTInGms from zepto_v2 GROUP BY category ORDER BY SUM(weightInGms) DESC;

