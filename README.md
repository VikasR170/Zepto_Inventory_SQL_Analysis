# 🛒 Zepto Inventory SQL Analysis

A real-world SQL project built using **Microsoft SQL Server 2025** to analyze Zepto's inventory dataset. This project demonstrates how SQL can be used to import, explore, validate, and analyze retail inventory data to generate meaningful business insights.

---

## 📌 Project Overview

Retail companies manage thousands of products across different categories, making it essential to understand pricing, discounts, inventory levels, and stock availability.

In this project, I analyzed Zepto's product inventory dataset using SQL Server to answer business questions related to inventory management and product pricing.

The project follows a complete data analysis workflow, from importing raw CSV data to generating business insights using SQL.

---

## 🎯 Problem Statement

Businesses need quick answers to questions such as:

- Which products offer the best discounts?
- Which expensive products are currently out of stock?
- Which categories generate the highest inventory value?
- Which categories have low stock availability?
- Which products provide the best value based on price per gram?

This project solves these problems using SQL queries and analytical techniques.

---

## 💡 Solution

To answer these business questions, I:

- Imported CSV data into SQL Server using **BULK INSERT**
- Validated and explored the dataset
- Performed Exploratory Data Analysis (EDA)
- Used SQL queries to generate business insights
- Applied aggregate functions, subqueries, CASE statements, and window functions to analyze the data

---

## 📊 Dataset

The dataset contains product inventory information from **Zepto**, including:

- Product Category
- Product Name
- Maximum Retail Price (MRP)
- Discount Percentage
- Discounted Selling Price
- Available Quantity
- Weight (in grams)
- Stock Status
- Quantity

### Dataset Source

Kaggle – Zepto Inventory Dataset

https://www.kaggle.com/datasets/palvinder2006/zepto-inventory-dataset

---

## 🛠️ Tools & Technologies

- Microsoft SQL Server 2025
- SQL Server Management Studio (SSMS)
- Git
- GitHub

---

## 🗄️ Database Schema

| Column | Data Type |
|----------|-----------|
| Category | VARCHAR(100) |
| Name | VARCHAR(150) |
| MRP | INT |
| DiscountPercent | INT |
| AvailableQuantity | INT |
| DiscountedSellingPrice | INT |
| WeightInGms | INT |
| OutOfStock | VARCHAR(10) |
| Quantity | INT |

---

## 📥 Data Import

The dataset was imported using SQL Server's **BULK INSERT** feature.

During data import, I handled:

- CSV file format
- UTF-8 encoding
- Header rows
- Field delimiters
- Data validation

---

# 🔍 Exploratory Data Analysis (EDA)

Performed the following analysis:

- View sample records
- Count total products
- Check for NULL values
- Detect duplicate products
- Count unique categories
- List all product categories
- Count products by category
- Calculate minimum, maximum, and average MRP
- Analyze discount statistics
- Compare in-stock and out-of-stock products
- Calculate total inventory quantity
- Identify the most expensive products
- Identify the least expensive products
- Find products with the highest discounts
- Calculate average MRP by category

---

# 📈 Business Insights

Business questions answered include:

- Top 10 best-value products based on discount percentage
- High-priced products currently out of stock
- Estimated revenue by category
- Products with high MRP but low discounts
- Categories offering the highest average discounts
- Price-per-gram analysis to identify value-for-money products
- Product classification based on weight
- Total inventory weight by category
- Products selling below 50% of MRP
- Categories with below-average inventory
- Products with the highest inventory value
- Ranking products within each category based on discounts

---

## 💻 SQL Concepts Used

This project demonstrates:

- SELECT
- WHERE
- ORDER BY
- DISTINCT
- Aggregate Functions
- GROUP BY
- HAVING
- CASE WHEN
- Subqueries
- Window Functions (`RANK()`)
- CAST()
- BULK INSERT

---

## 📁 Project Structure

```
Zepto-Inventory-SQL-Analysis
│
├── README.md
├── Zepto_Ecommerce_SQL_Project.sql
│
├── dataset
│   └── zepto_v2.csv
│
└── images
    ├── project_screenshot1.png
    └── project_screenshot2.png
```

---

## 🚀 How to Run

1. Clone this repository.
2. Open SQL Server Management Studio.
3. Create a new database.
4. Execute the SQL script.
5. Update the CSV file path in the `BULK INSERT` statement.
6. Run the EDA and Business Insight queries.

---

## 📚 Key Learnings

Through this project, I gained practical experience in:

- Importing external datasets into SQL Server
- Exploring and validating real-world data
- Writing analytical SQL queries
- Solving business problems using SQL
- Applying aggregate and window functions
- Performing inventory and pricing analysis

---

## 📸 Project Screenshots

Example outputs are available in the **images** folder.

---

## 🌟 Project Highlights

- ✔ End-to-end SQL analysis project
- ✔ Built using Microsoft SQL Server 2025
- ✔ Real-world retail inventory dataset
- ✔ Exploratory Data Analysis (EDA)
- ✔ Business-driven SQL queries
- ✔ Window Functions (`RANK()`)
- ✔ Subqueries and CASE statements
- ✔ Ready for Data Analyst portfolio

---

## 👨‍💻 Author

**Vikas Rajbhar**

If you found this project useful or interesting, feel free to ⭐ star this repository.