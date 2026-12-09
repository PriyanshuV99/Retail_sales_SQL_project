# Retail Sales Analysis (SQL Project)

## Project Overview

This project uses SQL to explore a retail sales dataset and answer practical business questions about sales performance, customer behaviour, product categories, and purchasing patterns.

The analysis is written for **PostgreSQL** and uses a table named `retail_sales`.

## Project Objectives

- Inspect the retail sales data and understand its structure.
- Identify and remove records containing `NULL` values.
- Calculate the number of transactions and unique customers.
- Explore sales performance across product categories.
- Compare customer demographics across categories.
- Identify high-value transactions and top customers.
- Examine sales by date, month, category, gender, and time of day.

## Dataset Description

The SQL script creates a table with the following columns:

| Column | Description |
|---|---|
| `transactions_id` | Unique transaction identifier; primary key |
| `sale_date` | Date of the transaction |
| `sale_time` | Time of the transaction |
| `customer_id` | Customer identifier |
| `gender` | Customer gender recorded in the dataset |
| `age` | Customer age |
| `category` | Product category |
| `quantiy` | Quantity purchased (column name as defined in the source SQL) |
| `price_per_unit` | Price per unit |
| `cogs` | Cost of goods sold |
| `total_sale` | Total value of the transaction |

> **Note:** The source SQL spells the quantity column `quantiy`. The README and queries retain that exact spelling so they match the supplied table definition. Consider renaming it to `quantity` in the database if you want to standardize the schema.

## Tools and Technologies

- **Database:** PostgreSQL
- **Language:** SQL
- **SQL concepts:** `CREATE TABLE`, `SELECT`, `COUNT`, `DISTINCT`, `WHERE`, `DELETE`, `GROUP BY`, aggregate functions (`SUM`, `AVG`, `COUNT`), `ORDER BY`, `LIMIT`, `CASE`, and date/time extraction and formatting.

## Analysis Performed

### 1. Data inspection and cleaning
- Displayed the records and counted rows.
- Checked for missing values across the table's columns.
- Deleted rows containing a `NULL` value in any of the listed columns.

### 2. Overall dataset metrics
- Counted total sales records/transactions.
- Counted distinct customers.
- Listed the distinct product categories.

### 3. Transaction and category analysis
- Retrieved transactions made on **5 November 2022**.
- Filtered clothing transactions on that date.
- Filtered clothing purchases in November 2022 with a quantity of at least four.
- Calculated total sales and transaction counts for each category.
- Counted transactions for each category and gender.

### 4. Customer analysis
- Calculated average customer age by gender for the Beauty category.
- Identified the top three customers by total sales.
- Counted distinct customers purchasing from each category.

### 5. Sales and time analysis
- Retrieved transactions with a total sale of at least 1,000.
- Included a query intended to identify average sales by month and the best-performing month.
- Included a `CASE` expression intended to classify transactions into time-of-day shifts.

## Key Business Questions

This project is designed to answer questions such as:

1. How many transactions and unique customers are present in the dataset?
2. Which product categories are available?
3. What are the total sales and number of orders for each category?
4. How do transaction counts vary by category and gender?
5. What is the average age of customers purchasing Beauty products, by gender?
6. Which transactions have a total value of 1,000 or more?
7. Who are the top three customers based on total spending?
8. How many unique customers purchase from each category?
9. Which month has the highest average sales?
10. How are transactions distributed across time-of-day shifts?

## Conclusion

The SQL script establishes a workflow for cleaning and exploring retail transaction data. It covers transaction-level filtering, category-level sales summaries, customer segmentation, high-value purchases, customer rankings, and time-based analysis.

These analyses can help a retail business investigate:
- which categories contribute most to sales;
- how purchasing activity differs across customer groups;
- which customers account for the highest total spend;
- how large transactions are distributed; and
- when customer purchases occur.

**Important:** The SQL file contains queries, but it does not include the dataset or query result tables. Therefore, no numerical findings (such as the best-selling category, highest-performing month, or actual top customers) can be stated from the SQL script alone. Run the queries against your dataset before adding quantified findings to this section.

## How to Run the Project

1. Install or open PostgreSQL using a client such as pgAdmin or DBeaver.
2. Create or select the database where you want to run the project.
3. Load your retail sales dataset into the `retail_sales` table, ensuring the column names and data types match the table definition in `queries.sql`.
4. Open `queries.sql` in your SQL editor.
5. Run the table creation statement if the table does not already exist.
6. Execute the inspection, cleaning, and analysis queries.
7. Review the result sets and record any business findings you want to add to the conclusion.

> **Data safety:** The cleaning section contains a `DELETE` statement that permanently removes rows with `NULL` values from the table. Run it only after making a backup or working on a copy of your data.

## Repository Structure

```text
retail-sales-analysis/
├── queries.sql       # Table creation, data cleaning, and analysis queries
└── README.md         # Project overview, objectives, methodology, and conclusion
```

## Notes and Query Checks

Before publishing or presenting the analysis, review these two queries in `queries.sql`:

- **Average sales by month:** The current query groups by `sale_date`, so it groups by individual dates rather than calendar months. To calculate monthly averages, group by a year-month expression (for example, `DATE_TRUNC('month', sale_date)`).
- **Time-of-day shift classification:** The current `CASE` checks `EXTRACT(HOUR FROM sale_time) > 12` before checking `BETWEEN 12 AND 17`. As a result, hours 13–23 are labelled `Morning`, and the `Afternoon` condition cannot catch those hours. Review the condition order and labels to match the intended shift definitions.

These checks are documented so that readers can distinguish the current SQL implementation from the intended business questions.

## Author

Add your name and profile links here.

- **Name:** Your Name
- **GitHub:** [Your GitHub Profile](https://github.com/)
- **LinkedIn:** [Your LinkedIn Profile](https://www.linkedin.com/)
