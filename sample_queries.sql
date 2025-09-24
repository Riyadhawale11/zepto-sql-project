-- ===========================================
-- Zepto SQL Project: Sample Queries
-- ===========================================

-- 1. Add primary key to table
ALTER TABLE zepto_v2
ADD sku_id SERIAL PRIMARY KEY;

-- 2. Count total rows
SELECT COUNT(*) FROM zepto_v2;

-- 3. Check for null values in important columns
SELECT COUNT(*) FROM zepto_v2
WHERE name IS NULL
   OR Category IS NULL
   OR mrp IS NULL
   OR discountPercent IS NULL
   OR availableQuantity IS NULL
   OR discountedSellingPrice IS NULL
   OR weightInGms IS NULL
   OR outOfStock IS NULL
   OR quantity IS NULL;

-- 4. Distinct product categories
SELECT DISTINCT Category
FROM zepto_v2
GROUP BY Category;

-- 5. Products in stock vs out of stock
SELECT outOfStock, COUNT(sku_id)
FROM zepto_v2
GROUP BY outOfStock;

-- 6. Product names appearing multiple times
SELECT name, COUNT(sku_id) AS number_of_sku
FROM zepto_v2
GROUP BY name
HAVING COUNT(sku_id) > 1
ORDER BY number_of_sku DESC;

-- 7. Products with price = 0 (to clean)
SELECT * FROM zepto_v2
WHERE mrp = 0 OR discountedSellingPrice = 0;

-- 8. Delete products with zero MRP
SET SQL_SAFE_UPDATES = 0;
DELETE FROM zepto_v2
WHERE mrp = 0;

-- 9. Convert prices from paise to rupees
UPDATE zepto_v2
SET mrp = mrp / 100.0,
    discountedSellingPrice = discountedSellingPrice / 100.0;

-- 10. Top 10 best-value products (highest discount)
SELECT DISTINCT name, mrp, discountPercent
FROM zepto_v2
ORDER BY discountPercent DESC
LIMIT 10;

-- 11. High MRP products that are out of stock
SELECT DISTINCT name, mrp
FROM zepto_v2
WHERE outOfStock = TRUE AND mrp > 300
ORDER BY mrp DESC;

-- 12. Estimated revenue per category
SELECT category,
       SUM(discountedSellingPrice * availableQuantity) AS total_revenue
FROM zepto_v2
GROUP BY category
ORDER BY total_revenue;

-- 13. Products with MRP > 500 and discount < 10%
SELECT DISTINCT name, mrp, discountPercent
FROM zepto_v2
WHERE mrp > 500 AND discountPercent < 10
ORDER BY mrp DESC, discountPercent DESC;

-- 14. Top 5 categories with highest average discount
SELECT category,
       ROUND(AVG(discountPercent), 2) AS avg_discount
FROM zepto_v2
GROUP BY category
ORDER BY avg_discount DESC
LIMIT 5;

-- 15. Price per gram for products above 100g
SELECT DISTINCT name, weightInGms, discountedSellingPrice,
       ROUND(discountedSellingPrice / weightInGms, 2) AS price_per_gram
FROM zepto_v2
WHERE weightInGms >= 100
ORDER BY price_per_gram;

-- 16. Categorize products by weight
SELECT DISTINCT name, weightInGms,
       CASE 
           WHEN weightInGms < 1000 THEN 'Low'
           WHEN weightInGms < 5000 THEN 'Medium'
           ELSE 'Bulk'
       END AS weight_category
FROM zepto_v2;

-- 17. Total inventory weight per category
SELECT category,
       SUM(weightInGms * availableQuantity) AS total_weight
FROM zepto_v2
GROUP BY category
ORDER BY total_weight;
