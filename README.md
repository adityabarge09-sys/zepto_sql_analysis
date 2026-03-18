Zepto Data Analysis (SQL Project)

📌 Project Overview

This project focuses on analyzing product data from a Zepto-like grocery delivery platform using SQL.
The goal is to clean the dataset, explore patterns, and extract useful business insights such as pricing, discounts, inventory, and revenue.

📂 Dataset

Table Name: zepto_v2

Contains product-level data including:

Product Name

Category

MRP

Discount Percentage

Selling Price

Available Quantity

Weight

Stock Availability

🛠️ Tools Used

MySQL

SQL (Data Cleaning + Analysis)

⚙️ Steps Performed
1. Database Setup

Created database zeepto

Loaded dataset into table zepto_v2

Added primary key column uid

2. Data Cleaning

Checked for NULL values across important columns

Removed invalid records (e.g., products with MRP = 0)

Converted price from paise to rupees

3. Data Exploration

Checked unique product categories

Identified duplicate product names

Analyzed stock availability

4. Data Transformation

Created calculated columns like:

Price per gram

Weight categories (Low, Medium, Bulk)

📊 Business Insights (SQL Queries)
🔹 Top 10 Best Value Products

Based on highest discount percentage

🔹 High MRP but Out of Stock Products

Products priced above ₹300 but unavailable

🔹 Estimated Revenue by Category

Revenue = Selling Price × Available Quantity

🔹 Expensive Products with Low Discount

MRP > ₹500 and Discount < 10%

🔹 Top 5 Categories by Average Discount

Categories offering best deals

🔹 Best Value Products by Price per Gram

Products above 100g sorted by efficiency

🔹 Product Segmentation

Classified into:

Low (< 1kg)

Medium (< 5kg)

Bulk (> 5kg)

🔹 Total Inventory Weight per Category

Helps understand stock distribution

📁 SQL File

All queries and operations are available in the SQL file:
👉

🚀 How to Use

Open MySQL / Workbench

Run the SQL script

Explore queries step-by-step

Modify queries for deeper insights

🎯 Key Learnings

Data Cleaning in SQL

Writing analytical queries

Aggregations & Grouping

Business-driven problem solving

📌 Conclusion

This project demonstrates how SQL can be used to transform raw e-commerce data into meaningful insights that help in pricing strategy, inventory management, and customer value optimization.
