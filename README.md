# 📊 E-commerce SQL Analytics Case Study

## 🎯 Project Overview

This project simulates a real-world E-commerce analytics scenario, focusing on:
- **Business performance analysis**
- **Customer behavior**
- **Operational efficiency**

The goal is to demonstrate SQL skills from **Basic to Expert level**, commonly required for **Junior / Fresher Data Analyst** roles in Fintech, E-commerce, and Data teams.

---

## 🗂 Database Schema

### 1️⃣ customers
| Field | Description |
|-------|-------------|
| customer_id | Unique customer ID |
| gender | Customer gender |
| city | City of residence |
| created_at | Account creation date |

### 2️⃣ orders
| Field | Description |
|-------|-------------|
| order_id | Order ID |
| customer_id | Customer ID |
| order_date | Order date |
| status | delivered / cancelled / refunded |
| total_amount | Total order value |

### 3️⃣ order_items
| Field | Description |
|-------|-------------|
| order_item_id | Order item ID |
| order_id | Order ID |
| product_id | Product ID |
| price | Unit price |
| quantity | Quantity purchased |

### 4️⃣ products
| Field | Description |
|-------|-------------|
| product_id | Product ID |
| category | Product category |
| brand | Brand name |

---

## 🚀 Getting Started

### Step 1: Create Database
```sql
source schema/schema.sql;
```

### Step 2: Load Sample Data
```sql
source schema/sample_data.sql;
```

### Step 3: Practice Queries
Work through the queries in order:
1. `queries/level_1_basic.sql` - Questions 1-4
2. `queries/level_2_intermediate.sql` - Questions 5-8
3. `queries/level_3_advanced.sql` - Questions 9-12
4. `queries/level_4_expert.sql` - Questions 13-15

---

## 📝 Query Levels

### 🔹 LEVEL 1 — BASIC SQL
**Objective**: Test basic filtering, sorting, aggregation, and JOIN
- Q1: Retrieve all customers living in Hanoi
- Q2: Get the 10 most recent orders
- Q3: Count the number of customers by city
- Q4: Join customers and orders to show basic order details

### 🔸 LEVEL 2 — INTERMEDIATE SQL
**Objective**: Test GROUP BY, Aggregation, HAVING
- Q5: Calculate total revenue by order status
- Q6: Find customers with total order value > 50M VND
- Q7: Calculate monthly revenue for 2024
- Q8: Top 5 best-selling products

### 🔶 LEVEL 3 — ADVANCED SQL
**Objective**: Test Window Functions
- Q9: Rank customers by total spending
- Q10: Calculate revenue percentage by city
- Q11: Compare current month vs previous month revenue
- Q12: Find top 3 products per category

### 🔴 LEVEL 4 — EXPERT SQL
**Objective**: Test CTE, Subquery, CASE
- Q13: Customer segmentation by spending tier
- Q14: Find customers with above-average order value
- Q15: Cohort retention analysis

---

## 📁 Project Structure

```
sql_practice/
├── README.md                          # This file
├── schema/
│   ├── schema.sql                     # Database table definitions
│   └── sample_data.sql                # Sample data
└── queries/
    ├── level_1_basic.sql              # Basic queries (Q1-Q4)
    ├── level_2_intermediate.sql       # Intermediate queries (Q5-Q8)
    ├── level_3_advanced.sql           # Advanced queries (Q9-Q12)
    └── level_4_expert.sql             # Expert queries (Q13-Q15)
```

---

## 💡 Tips for Success

- Read each question carefully before writing your query
- Test your queries with the sample data
- Pay attention to performance with larger datasets
- Use `EXPLAIN` to understand query execution plans
- Practice writing clean, readable SQL code

---

## 📊 Sample Data Overview

- **50 customers** across 5 Vietnamese cities
- **25 products** across multiple categories
- **100 orders** with various statuses
- **150+ order items** with realistic pricing

---

## 📝 License

MIT License - Free to use for learning purposes
