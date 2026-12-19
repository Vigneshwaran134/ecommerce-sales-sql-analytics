# E-Commerce Sales & Customer Order Analytics (SQL)

A beginner-to-advanced **MySQL** mini project that models an e-commerce business and answers real business questions about customers, products, orders, revenue and payments using SQL.

> **Project:** E-Commerce Sales and Customer Order Management System
> **Role:** Data Analyst (student practical assignment)
> **Database:** MySQL 8.0+

---

## Business Scenario

An e-commerce company wants to understand its customer orders, product sales, revenue, payment methods and delivery performance. As the data analyst, I designed the database, imported the dataset, and wrote SQL queries to produce business insights.

## Skills Demonstrated

| Area | Concepts used |
|---|---|
| Database design | Primary keys, foreign keys, `NOT NULL`, `UNIQUE`, `CHECK`, `DEFAULT`, `ON DELETE CASCADE` |
| Data loading | Importing CSV files with `LOAD DATA LOCAL INFILE` |
| Querying | `WHERE`, `LIKE`, `UPDATE`, `DELETE`, transactions (`ROLLBACK`) |
| Aggregation | `SUM`, `AVG`, `COUNT`, `GROUP BY`, `HAVING` |
| Joins | `INNER JOIN`, `LEFT JOIN`, multi-table reports |
| Subqueries | Scalar, correlated, `IN` / `NOT IN` |
| Window functions | `RANK`, `DENSE_RANK`, `ROW_NUMBER`, running totals |
| CTEs | `WITH` clauses for readable multi-step analysis |
| Conditional logic | `CASE WHEN` segmentation |
| Reusable logic | Views and stored procedures |

## Database Schema

Five related tables:

```
Customers (customer_id PK, customer_name, city, email UNIQUE)
Products  (product_id PK, product_name, category, price, stock)
Orders    (order_id PK, customer_id FK, order_date, order_status)
Order_Items (item_id PK, order_id FK, product_id FK, quantity, discount)
Payments  (payment_id PK, order_id FK, payment_method, amount, payment_status)
```

Relationships:
- One customer places many orders.
- One order contains many order items (and has one payment).
- One product appears in many order items.

## Dataset

The `data/` folder contains five CSV files:

| File | Rows |
|---|---|
| `customers.csv` | 50 |
| `products.csv` | 15 |
| `orders.csv` | 150 |
| `order_items.csv` | 227 |
| `payments.csv` | 150 |

The data is synthetic and covers January to December 2026. It includes customers who never ordered, a product that was never sold, cancelled orders, and a mix of Delivered, Shipped and Pending orders, so that every query returns meaningful results.

## Repository Structure

```
ecommerce-sql-analytics/
├── README.md
├── data/
│   ├── customers.csv
│   ├── products.csv
│   ├── orders.csv
│   ├── order_items.csv
│   └── payments.csv
└── sql/
    ├── 01_table_creation.sql
    ├── 02_basic_queries.sql
    ├── 03_aggregate_functions.sql
    ├── 04_joins.sql
    ├── 05_subqueries.sql
    ├── 06_window_functions.sql
    ├── 07_cte.sql
    ├── 08_case_when.sql
    └── 09_views_stored_procedures.sql
```

## Tasks Covered

1. **Basic SQL operations:** filter customers and products, monthly orders, name patterns, update stock, delete cancelled orders
2. **Aggregate functions:** total revenue, average price, order counts, best-selling product, category-wise sales
3. **Joins:** customer orders, product quantities, customers with no orders, payment details, full report
4. **Subqueries:** above-average prices, above-average order counts, second-highest price, never-ordered products
5. **Window functions:** product sales ranking, top 3 customers, running daily total, per-customer order sequence, category contribution
6. **CTEs:** top 5 customers, monthly revenue, repeat customers, category performance
7. **CASE WHEN:** customer segments (Premium / Regular / Basic), price bands, payment and delivery labels
8. **Views and stored procedures:** customer order view, monthly sales summary, procedures to fetch orders, update prices, add customers and delete cancelled orders

## How to Run

1. Install MySQL 8.0 or later and MySQL Workbench.
2. Clone this repository:
   ```bash
   git clone https://github.com/<your-username>/ecommerce-sql-analytics.git
   ```
3. Enable local file loading:
   ```sql
   SET GLOBAL local_infile = 1;
   ```
   In Workbench, also add `OPT_LOCAL_INFILE=1` under Connection → Advanced.
4. Run `sql/01_table_creation.sql` to create the database and tables.
5. Load the CSV files from `data/` in this order, so foreign keys are satisfied:
   `Customers` → `Products` → `Orders` → `Order_Items` → `Payments`
   (use `LOAD DATA LOCAL INFILE`, or right-click a table → **Table Data Import Wizard**).
6. Run the remaining files in `sql/` in numeric order.

## Revenue Convention

Where revenue is calculated from order items, it is:

```
revenue = quantity × price × (1 − discount / 100)
```

and cancelled orders are excluded.

## Tools

MySQL 8.0 · MySQL Workbench · CSV · Git & GitHub

## Author

**Vigneshwaran P**
Data Analyst student | SQL, data analysis
[LinkedIn](https://www.linkedin.com/in/vigneshwaran-p13/) · [GitHub](https://github.com/Vigneshwaran134)
