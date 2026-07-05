--CREATE DATABASE

CREATE DATABASE ZEPTO_INVENTORY;
USE ZEPTO_INVENTORY;

-- TABLE CREATION AND SCHEMA SETUP
CREATE TABLE ZEPTO (
    Category VARCHAR(100),
    Name VARCHAR(150),
    MRP INT,
    DiscountPercent INT,
    AvailableQuantity INT,
    DiscountedSellingPrice INT,
    WeightInGms INT,
    OutOfStock VARCHAR(10),
    Quantity INT
);

-- Import data from CSV into ZEPTO table
BULK INSERT ZEPTO
FROM "C:\Users\VIKAS RAJBHAR\Downloads\Zepto Inventory SQL Analysis\dataset\zepto_v2.csv"
WITH
(
    FORMAT = 'CSV',      -- Read file as a CSV
    FIRSTROW = 2,        -- Skip header row
    FIELDQUOTE = '"',    -- Handle quoted text correctly
    CODEPAGE = '65001'   -- Read UTF-8 encoded file
);

               
--EXPLORATORY DATA ANALYSIS (EDA)
                  


-- Q1. Display the first 10 records.
SELECT TOP 10 *FROM ZEPTO;


-- Q2. How many total products are available?
SELECT COUNT(*) AS Total_Products
FROM ZEPTO;


-- Q3. Are there any NULL values in the dataset?
SELECT
    COUNT(CASE WHEN Category IS NULL THEN 1 END) AS Category_Nulls,
    COUNT(CASE WHEN Name IS NULL THEN 1 END) AS Name_Nulls,
    COUNT(CASE WHEN MRP IS NULL THEN 1 END) AS MRP_Nulls,
    COUNT(CASE WHEN DiscountPercent IS NULL THEN 1 END) AS DiscountPercent_Nulls,
    COUNT(CASE WHEN AvailableQuantity IS NULL THEN 1 END) AS AvailableQuantity_Nulls,
    COUNT(CASE WHEN DiscountedSellingPrice IS NULL THEN 1 END) AS DiscountedSellingPrice_Nulls,
    COUNT(CASE WHEN WeightInGms IS NULL THEN 1 END) AS WeightInGms_Nulls,
    COUNT(CASE WHEN OutOfStock IS NULL THEN 1 END) AS OutOfStock_Nulls,
    COUNT(CASE WHEN Quantity IS NULL THEN 1 END) AS Quantity_Nulls
FROM ZEPTO;


-- Q4. Are there any duplicate products?
SELECT Name, COUNT(*) AS Duplicate_Count
FROM ZEPTO
GROUP BY Name
HAVING COUNT(*) > 1;


-- Q5. How many unique product categories are there?
SELECT COUNT(DISTINCT Category) AS Total_Categories
FROM ZEPTO;


-- Q6. List all unique categories.
SELECT DISTINCT Category
FROM ZEPTO;


-- Q7. How many products are available in each category?
SELECT Category,COUNT(*) AS Product_Count
FROM ZEPTO
GROUP BY Category
ORDER BY Product_Count DESC;


-- Q8. What are the minimum, maximum and average MRP?
SELECT
    MIN(MRP) AS Minimum_MRP,
    MAX(MRP) AS Maximum_MRP,
    AVG(MRP) AS Average_MRP
FROM ZEPTO;


-- Q9. What are the minimum, maximum and average discount percentages?
SELECT
    MIN(DiscountPercent) AS Minimum_Discount,
    MAX(DiscountPercent) AS Maximum_Discount,
    AVG(DiscountPercent) AS Average_Discount
FROM ZEPTO;


-- Q10. How many products are in stock and out of stock?
SELECT OutOfStock,COUNT(*) AS Total_Products
FROM ZEPTO
GROUP BY OutOfStock;


-- Q11. What is the total available inventory quantity?
SELECT SUM(AvailableQuantity) AS Total_Available_Quantity
FROM ZEPTO;


-- Q12. Which are the top 10 most expensive products?
SELECT TOP 10 *
FROM ZEPTO
ORDER BY MRP DESC;


-- Q13. Which are the top 10 cheapest products?
SELECT TOP 10 *
FROM ZEPTO
ORDER BY MRP ASC;


-- Q14. Which products have the highest discounts?
SELECT TOP 10 *
FROM ZEPTO
ORDER BY DiscountPercent DESC;


-- Q15. What is the average MRP for each category?
SELECT Category, AVG(MRP) AS Average_MRP
FROM ZEPTO
GROUP BY Category
ORDER BY Average_MRP DESC;


---------------------------------BUSINESS INSIGHT QUESTIONS--------------------------------------------------------------
 

-- Q1. Find the top 10 best-value products based on the discount percentage.
SELECT TOP 10 Name,MRP,DiscountPercent,DiscountedSellingPrice
FROM ZEPTO
ORDER BY DiscountPercent DESC;

-- Q2. Which products have a high MRP but are currently out of stock?
SELECT DISTINCT Category,Name,mrp
FROM ZEPTO
WHERE OutOfStock= 'TRUE' AND mrp>300
ORDER BY mrp DESC;

-- Q3. Calculate the estimated revenue for each category.(DiscountedSellingPrice × AvailableQuantity)
SELECT Category,
SUM(DiscountedSellingPrice * AvailableQuantity) AS TOTAL_REVENUE
FROM ZEPTO
GROUP BY Category
ORDER BY TOTAL_REVENUE;

-- Q4. Find all products where MRP is greater than 500 and the discount is less than 10%.
SELECT DISTINCT Category,Name,mrp,DiscountPercent
FROM ZEPTO
WHERE mrp > 500 AND DiscountPercent<10
ORDER BY mrp DESC,DiscountPercent DESC ;


-- Q5. Identify the top 5 categories offering the highest average discount percentage.
SELECT TOP 5 Category,
AVG(DiscountPercent) AS AVG_DISCOUNT
FROM ZEPTO
GROUP BY Category
ORDER BY AVG_DISCOUNT DESC;

-- Q6. Calculate the price per gram for products weighing more than 100 grams and rank them by best value.

SELECT Name,WeightInGms,DiscountedSellingPrice,
    CAST(DiscountedSellingPrice * 1.0 / WeightInGms AS DECIMAL(10,2)) AS Price_Per_Gram,
    RANK() OVER (
        ORDER BY CAST(DiscountedSellingPrice * 1.0 / WeightInGms AS DECIMAL(10,2))
    ) AS Product_Rank
FROM ZEPTO
WHERE WeightInGms > 100;

-- Q7. Classify products into Low, Medium, and Bulk categories based on their weight.
SELECT DISTINCT  Name,WeightInGms,
CASE WHEN WeightInGms <1000 THEN 'Low'
     WHEN WeightInGms <5000 THEN 'Medium'
     ELSE 'Bulk'
    END AS WEIGHT_CATEGORY
FROM ZEPTO;
     
-- Q8. Calculate the total inventory weight available in each category.
SELECT Category,
SUM(WeightInGms*AvailableQuantity) AS TOTAL_WEIGHT
FROM ZEPTO
GROUP BY Category;


-- Q9. Find products whose discounted selling price is less than 50% of their MRP.
SELECT Name,Category,MRP,DiscountedSellingPrice
FROM ZEPTO
WHERE DiscountedSellingPrice < (MRP * 0.5)
ORDER BY MRP DESC; 

-- Q10. Identify categories where the average available quantity is below the overall average.

SELECT Category,
    AVG(AvailableQuantity) AS Avg_Available_Quantity
FROM ZEPTO
GROUP BY Category
HAVING AVG(AvailableQuantity) <
(
    SELECT AVG(AvailableQuantity)
    FROM ZEPTO
);
-- Q11. Find the top 10 products with the highest estimated inventory value.
-- (MRP × AvailableQuantity)

SELECT TOP 10 Name, Category, MRP, AvailableQuantity,
    (MRP * AvailableQuantity) AS Inventory_Value
FROM ZEPTO
ORDER BY Inventory_Value DESC;

-- Q12. Rank products within each category based on their discount percentage.

SELECT Category,Name,DiscountPercent,
    RANK() OVER
    (PARTITION BY Category ORDER BY DiscountPercent DESC) AS Product_Rank
FROM ZEPTO;

