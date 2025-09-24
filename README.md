# Zepto SQL Project

This is a MySQL project based on the Zepto grocery dataset.  
It includes data cleaning, analysis, and useful queries on the `zepto_v2` table.

---

## Database Setup

1. Create the database:
```sql
CREATE DATABASE ZEPTO_SQL;
USE ZEPTO_SQL;
2.Import the table using the SQL dump file:
-- Open MySQL Workbench or terminal
-- Run the file: zepto_project.sql

3.Add a primary key:
ALTER TABLE zepto_v2
ADD sku_id SERIAL PRIMARY KEY;

4.Queries & Analysis

Count total rows and check for null values

Identify distinct product categories

Products in stock vs out of stock

Remove products with zero price

Convert prices from paise to rupees

Top 10 best-value products

High MRP but out-of-stock products

Estimated revenue per category

Products grouped by weight category

Total inventory weight per category

(All queries are in sample_queries.sql)

#How to Run

Open MySQL Workbench or terminal.

Import the database:

mysql -u root -p < zepto_project.sql


Run the queries in sample_queries.sql for analysis.
Files in this project

zepto_project.sql → Database dump

sample_queries.sql → SQL queries

README.md → Project explanation