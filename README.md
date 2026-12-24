# E-commerce Sales Analysis

## Project Overview
This project explores an e-commerce sales dataset using **MySQL and Microsoft Power BI**. The goal is to analyse sales performance, product performance, customer activity, order statuses, and payment methods, and present useful business insights through an interactive dashboard.

The dataset is synthetic and was created for portfolio and learning purposes.

## Tools Used
- MySQL — Data exploration and SQL analysis
- Microsoft Power BI — Data modelling, DAX calculations, and dashboard development
- GitHub — Project documentation and version control

## Dataset
The project contains five CSV datasets:

| Dataset | Records |
|---|---:|
| Customers | 350 |
| Products | 30 |
| Orders | 1,450 |
| Order Items | 3,614 |
| Payments | 1,360 |

**Data period:** January 2024 – November 2026.

## Business Questions
1. How does revenue change over time?
2. Which product categories generate the most revenue?
3. Which products are the top revenue contributors?
4. Which cities generate the most revenue?
5. What is the distribution of order statuses?
6. Which payment methods are most frequently recorded?
7. How much revenue is generated per delivered order on average?

## Key Performance Indicators

| Metric | Result |
|---|---:|
| Total Revenue | 180.68M |
| Delivered Orders | 983 |
| Average Order Value | 183.80K |
| Total Customers in Dataset | 350 |
| Total Quantity Sold | 4,934 |
| Cancelled + Returned Rate | 9.9% |

Revenue and quantity sold are calculated using delivered orders. Total orders and the cancellation/return rate use all 1,450 orders.

## Dashboard Features
- Monthly Revenue Trend
- Revenue by Product Category
- Top 10 Products by Revenue
- Revenue by City
- Order Status Distribution
- Payment Method Distribution
- Interactive date, city, and product category filters

## Methodology
1. Explored the datasets using SQL.
2. Examined relationships between the tables.
3. Built a relational data model in Power BI.
4. Created DAX measures for key business metrics.
5. Designed an interactive dashboard to communicate the results.

Revenue is calculated as:

`Quantity × Unit Price × (1 − Discount Rate)`

## Data Limitations
- The dataset is synthetic and does not represent actual business transactions.
- The payments table contains 1,360 records compared with 1,450 orders. Therefore, payment-method analysis covers recorded payment records, not every order.
- Revenue is reported without a currency symbol because the dataset does not specify a currency.

## Project Files
- `powerbi/` — Power BI dashboard file
- `screenshots/` — Dashboard screenshot
- `sql/` — SQL analysis queries

## Conclusion
This project demonstrates the use of SQL for data exploration and Power BI for data modelling, analytical calculations, and interactive data visualisation.

The project is part of my continuous development in data analytics and my effort to build practical, business-focused analytical skills.

**Author:** Tomi Balogun
