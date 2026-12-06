<div align="center">

#  Brazilian E-Commerce (Olist) End-to-End SQL Analysis

[![MySQL](https://img.shields.io/badge/MySQL-8.0%2B-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![SQL](https://img.shields.io/badge/Language-SQL%20(CTEs%20%7C%20Window%20Functions)-orange?style=for-the-badge)](https://github.com/AlapakaSandeep-91)
[![Records](https://img.shields.io/badge/Dataset-1.55M%2B%20Records%20(9%20Tables)-2ea44f?style=for-the-badge)](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)
[![Author](https://img.shields.io/badge/Author-Alapaka%20Sandeep-blue?style=for-the-badge)](https://github.com/AlapakaSandeep-91)

*An end-to-end relational database engineering, data cleaning, and business intelligence project uncovering revenue drivers, logistics bottlenecks, and customer retention opportunities across 99,441+ Brazilian e-commerce orders.*

</div>

---

## 📊 Executive KPI Scorecard

| Metric | Value | Business Context |
| :--- | :---: | :--- |
| **Total Clean Delivered Orders** | **96,470** | Excludes canceled/in-transit orders & 8 anomalous NULL-delivery records |
| **Unique Customers** | **93,350** | Tracked across `customer_unique_id` for true retention modeling |
| **Gross Merchandise Value (GMV)** | **R$ 15,418,394.83** | R$ 13.22M Product Revenue + R$ 2.20M Freight Revenue |
| **Average Order Value (AOV)** | **R$ 159.83** | Driven by credit card installment purchasing (avg. 3.5x) |
| **On-Time Delivery Rate** | **93.34%** | 4.29 ★ average rating vs. 2.27 ★ for late deliveries |
| **Repeat Buyer Rate** | **3.00%** | 2,801 repeat buyers generating **1.92x higher LTV** (R$ 308.53) |

---

## 🗂️ Project Architecture & SQL Pipeline

> **1. Ingestion (`01_schema_and_data_load.sql`)** ➔ **2. Cleaning (`02_data_cleaning.sql`)** ➔ **3. KPIs & Revenue (`03_business_kpis.sql`)** ➔ **4. Delivery & Reviews (`04_delivery_and_reviews.sql`)** ➔ **5. Retention & Sellers (`05_customer_retention_and_sellers.sql`)** ➔ **6. Strategy (`06_executive_storytelling_and_recommendations.sql`)**

| File | Description | Key SQL Techniques Used |
| :--- | :--- | :--- |
| **`01_schema_and_data_load.sql`** | Creates `olist_ecommerce` schema and bulk-loads 9 CSV datasets | `CREATE TABLE`, Composite PKs, `LOAD DATA LOCAL INFILE`, `NULLIF()` |
| **`02_data_cleaning.sql`** | Audits dirty records, deduplicates 1M+ geo rows, standardizes text | `CASE WHEN`, `LEFT JOIN`, `GROUP BY` deduplication, `CREATE VIEW` |
| **`03_business_kpis.sql`** | Evaluates GMV, AOV, Black Friday peak, category freight %, and payments | Multi-table `JOIN`s, `DATE_FORMAT()`, `SUM() OVER()` window share |
| **`04_delivery_and_reviews.sql`** | Quantifies how late shipping destroys customer star ratings by state | `DATEDIFF()`, conditional aggregation, `LEFT JOIN` |
| **`05_customer_retention_and_sellers.sql`** | Segments one-time vs. repeat buyers and ranks top regional merchants | Common Table Expressions (`WITH`), `RANK() OVER (PARTITION BY ...)` |
| **`06_executive_storytelling_and_recommendations.sql`** | Self-contained executive report and data-backed business recommendations | Structured documentation & analytical synthesis |

---

## 🔍 Key Analytical Findings

### 1. Delivery Delays Are the #1 Driver of 1-Star Reviews
| Delivery Status | Orders | Share | Avg. Transit Days | Avg. Review Score | 1-Star Review % |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **On-Time / Early** | 89,442 | 93.34% | 10.9 days | **4.29 ★** | 6.6% |
| **Late Delivery** | 6,381 | 6.66% | 33.8 days | **2.27 ★** | **53.7%** |

* **Regional Bottlenecks:** While **São Paulo (`SP`)** averages **8.7 days** (`4.25 ★`), major markets like **Rio de Janeiro (`RJ`)** suffer a **12.1% late rate** (`3.96 ★`) and **Bahia (`BA`)** averages **19.3 days** (`3.93 ★`).

### 2. Category Revenue vs. Logistics Cost Trade-Off
* **Top Revenue Leaders:** `health_beauty` (**R$ 1.23M**), `watches_gifts` (**R$ 1.17M**), and `bed_bath_table` (**R$ 1.02M**, #1 in unit volume with 10,953 items).
* **Freight Burden:** Compact, high-value items (`watches_gifts`) keep shipping at just **8.4%** of product price, whereas bulky categories like `furniture_decor` (**23.7%**) and `housewares` (**23.2%**) incur nearly **3x higher** relative freight costs.

### 3. Customer Retention & Payment Behavior
* **Installment Culture:** `credit_card` drives **78.46%** of total paid volume (**R$ 12.10M**) across an average of **3.5 installments**, followed by `boleto` (**17.96%**).
* **LTV Multiplier:** Although **97.00%** of buyers purchased only once, the **3.00% repeat buyers** generated nearly **double the Lifetime Value** (**R$ 308.53** vs. **R$ 160.73**).

---

## 🚀 Strategic Recommendations

1. **Resolve RJ & Northeast Carrier Bottlenecks:** Partner with regional 3PLs and incentivize seller fulfillment hubs near Rio de Janeiro (`RJ`) and Bahia (`BA`) to cut late deliveries below 5% and lift regional ratings above `4.1 ★`.
2. **Launch 30-Day Post-Purchase Retention Flows:** Target the 90,549 one-time buyers with automated second-order vouchers in high-repeat categories (`health_beauty`, `bed_bath_table`) to lift repeat purchase rate from `3%` to `8–10%`.
3. **Optimize Bulky-Category Freight Subsidies:** Introduce bundled cart thresholds or seller freight co-op rates for `furniture_decor` and `housewares` (>23% freight ratio) to reduce checkout abandonment.
4. **Pre-Stage Q4 Inventory & Installment Promos:** Pre-position top SP/MG/PR seller stock before October and highlight 3x–6x credit card installments to capture seasonal Black Friday demand (`+53%` MoM GMV spike in November).

---

## 🛠️ How to Reproduce
1. Clone this repository and download the [Olist Brazilian E-Commerce Dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) into `D:/SQL_Project/`.
2. Enable `local_infile = 1` in MySQL 8.0+ and execute scripts `01` through `05` sequentially in **MySQL Workbench**.

---

<div align="center">

**Developed by [Alapaka Sandeep](https://github.com/AlapakaSandeep-91)** • *B.Tech in Artificial Intelligence & Data Science*

</div>
