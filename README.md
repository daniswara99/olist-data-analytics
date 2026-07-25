# 📊 Olist SQL & Power BI Analysis

An end-to-end **Data Analytics** project using **PostgreSQL** and **Power BI** to analyze business performance using the **Olist Brazilian E-Commerce Public Dataset**.

---

# 📌 Project Overview

This project demonstrates an end-to-end data analytics workflow, starting from database design, SQL-based data analysis, and interactive dashboard development in Power BI.

The project covers:

- Database Design
- Data Import
- Data Cleaning & Validation
- SQL Business Analysis
- SQL Views
- Interactive Power BI Dashboard
- Business Insights

**Dataset**

Olist Brazilian E-Commerce Public Dataset

https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

---

# 🎯 Business Objectives

This project aims to answer several business questions, including:

- How is the overall business performance?
- How does revenue change over time?
- Which product categories generate the highest revenue?
- Who are the most valuable customers?
- Which sellers contribute the highest sales?
- How efficient is the delivery process?
- How satisfied are customers with their purchases?

---

# 🛠 Tech Stack

- PostgreSQL
- DBeaver
- SQL
- Power BI
- Git
- GitHub

---

# 📂 Repository Structure

```text
olist-sql-powerbi-analysis/
│
├── dashboard/
│   └── Olist_Analytics.pbix
│
├── data/
│   ├── olist_customers_dataset.csv
│   ├── olist_orders_dataset.csv
│   ├── ...
│
├── docs/
│   └── data_dictionary.md
│
├── images/
│   ├── erd.png
│   ├── executive-overview.png
│   ├── customer-seller-analysis.png
│   ├── delivery-operations.png
│   └── customer-review-analysis.png
│
├── sql/
│   ├── 01_create_database.sql
│   ├── 02_create_tables.sql
│   ├── 03_constraints.sql
│   ├── 04_import_data.sql
│   ├── 05_data_quality.sql
│   ├── 06_business_queries.sql
│   ├── 07_views.sql
│   └── 08_functions.sql
│
├── .gitignore
└── README.md
```

---

# 🗄 Database Schema

The following Entity Relationship Diagram (ERD) illustrates the relational structure of the Olist database.

![Entity Relationship Diagram](images/erd.png)

---

# 📝 SQL Analysis

This project demonstrates various SQL techniques, including:

- Database Design
- CREATE TABLE
- Primary Key & Foreign Key
- Data Import
- Data Cleaning
- Data Validation
- JOIN
- GROUP BY
- Aggregate Functions
- CASE WHEN
- Common Table Expressions (CTE)
- Window Functions
- SQL Views

**Total Business Queries:** **30+**

---

# 📈 Dashboard Preview

## 1. Executive Overview

![Executive Overview](images/executive-overview.png)

Provides an overall summary of business performance through key performance indicators such as:

- Total Revenue
- Total Orders
- Total Customers
- Average Review Score
- Monthly Revenue Trend
- Delivery Performance
- Top Product Categories
- Order Status Distribution

---

## 2. Customer & Seller Analysis

![Customer & Seller Analysis](images/customer-seller-analysis.png)

Analyzes customer behavior and seller performance through:

- Top Customer Spending
- Average Customer Spending
- Top Seller Revenue
- Average Seller Revenue
- Top 10 Sellers by Revenue
- Top 10 Customers by Spending
- Average Order Value by Seller
- Customer Spending Distribution

---

## 3. Delivery & Operations

![Delivery & Operations](images/delivery-operations.png)

Evaluates logistics and delivery performance using:

- Average Delivery Days
- On-Time Orders
- Late Orders
- Average Review Score
- Monthly Delivery Trend
- Delivery Performance
- Slowest Delivery States
- Average Delivery Days by Product Category

---

## 4. Customer Review Analysis

![Customer Review Analysis](images/customer-review-analysis.png)

Analyzes customer satisfaction through:

- Average Review Score
- Total Reviews
- Five-Star Reviews
- One-Star Reviews
- Review Score Distribution
- Monthly Review Trend
- Rating Breakdown
- Top 10 Categories by Average Review

---

# 💡 Key Business Insights

Key findings from the analysis include:

- Total revenue reached approximately **16 million**, generated from more than **99 thousand orders**.
- Approximately **91.89%** of orders were delivered on time, indicating an efficient delivery process.
- The average customer review score is **4.09**, with most customers giving **5-star ratings**.
- **Health & Beauty**, **Watches & Gifts**, and **Bed Bath Table** are the highest revenue-generating product categories.
- States such as **RR**, **AP**, and **AM** experience the longest average delivery times, indicating opportunities for logistics improvement.
- The highest-spending customer purchased more than **14 thousand**, while the top seller generated over **230 thousand** in total revenue.

---

# 🚀 Getting Started

### 1. Clone the Repository

```bash
git clone https://github.com/daniswara99/olist-sql-powerbi-analysis.git
```

### 2. Import Dataset

Import all CSV files into PostgreSQL.

### 3. Execute SQL Scripts

Run the SQL scripts in the following order:

```
01_create_database.sql
02_create_tables.sql
03_constraints.sql
04_import_data.sql
05_data_quality.sql
06_business_queries.sql
07_views.sql
08_functions.sql
```

### 4. Open the Dashboard

Open the following file using **Microsoft Power BI Desktop**:

```
dashboard/Olist_Analytics.pbix
```

---

# 📊 Skills Demonstrated

- SQL
- PostgreSQL
- Relational Database Design
- Data Cleaning
- Data Validation
- SQL Query Optimization
- Common Table Expressions (CTE)
- Window Functions
- SQL Views
- Business Analysis
- Data Modeling
- Power BI
- Dashboard Design
- Data Visualization
- KPI Development
- Business Intelligence
- Data Storytelling

---

# 📬 Contact

**GitHub**

https://github.com/daniswara99

**LinkedIn**

https://www.linkedin.com/in/gadingdaniswarawibowo/

---

If you find this project useful, consider giving it a ⭐ on GitHub.