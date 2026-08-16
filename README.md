# OLAP Sales Data Warehouse

A compact **OLAP and data warehousing project** that implements a dimensional sales model using MySQL, Docker, SQL, and Jupyter Notebook.

The project demonstrates how transactional sales data can be organized into a **star schema** and analyzed through business-oriented aggregate queries involving products, stores, customers, dates, revenue, profit, and discounts.

## Overview

The objective of this project is to explore the fundamentals of:

* Online Analytical Processing (OLAP)
* Data warehousing
* Dimensional modeling
* Star schemas
* Fact and dimension tables
* Analytical SQL
* Aggregations
* Business intelligence queries

The data warehouse represents a retail sales scenario in which transactions can be analyzed across several dimensions.

## Architecture

The dimensional model consists of one central fact table and four dimensions:

```text
                    ┌──────────────┐
                    │   dim_date   │
                    └──────┬───────┘
                           │
                           │
┌───────────────┐    ┌─────▼───────┐    ┌───────────────┐
│  dim_product  │───▶│ fact_sales  │◀───│   dim_store   │
└───────────────┘    └─────▲───────┘    └───────────────┘
                           │
                           │
                    ┌──────┴───────┐
                    │ dim_customer │
                    └──────────────┘
```

This structure follows the classic **star-schema architecture** commonly used in analytical data warehouses.

## Fact Table

### `fact_sales`

The central fact table contains quantitative information about each sales transaction.

Measures include:

* Quantity sold
* Unit price
* Discount amount
* Sales amount
* Cost amount
* Profit amount

The table also contains foreign keys connecting every transaction to its corresponding dimensions:

* Date
* Product
* Store
* Customer

## Dimensions

### Date Dimension

`dim_date` contains temporal attributes including:

* Date
* Day of week
* Day of month
* Month
* Month name
* Quarter
* Year
* Weekend indicator
* Holiday indicator

This allows sales to be analyzed across multiple time levels.

### Product Dimension

`dim_product` contains information about:

* Product ID
* Product name
* Category
* Subcategory
* Brand
* Unit price
* Unit cost
* Effective date
* Expiration date
* Current-version indicator

The effective and expiration attributes allow the model to represent temporal changes in product information.

### Store Dimension

`dim_store` contains:

* Store ID
* Store name
* City
* Region
* Country
* Store type
* Opening date
* Closing date
* Active status

This dimension enables geographical and store-level analysis.

### Customer Dimension

`dim_customer` contains:

* Customer ID
* Customer name
* Email
* City
* Region
* Country
* Customer segment
* Effective date
* Expiration date
* Current-version indicator

Customer segmentation makes it possible to compare purchasing behavior across different customer groups.

## Sample Dataset

The project includes sample retail data covering:

### Products

Examples include:

* Deluxe Laptop
* Basic Tablet
* Wireless Headphones
* Office Chair
* Desk Lamp

### Stores

Sample stores are located in cities including:

* New York
* Los Angeles
* Chicago
* Houston
* Miami

### Customer Segments

The dataset contains customer categories such as:

* Regular
* Premium

### Sales

The fact table contains transactions with measures for:

* Units sold
* Revenue
* Discounts
* Costs
* Profit

## Analytical Queries

The project includes several OLAP-style SQL queries designed to answer business questions.

### Sales by Product Category

Calculates:

* Total sales
* Total profit

for each product category.

```sql
SELECT
    p.category,
    SUM(f.sales_amount) AS total_sales,
    SUM(f.profit_amount) AS total_profit
FROM fact_sales f
JOIN dim_product p
    ON f.product_key = p.product_key
GROUP BY p.category
ORDER BY total_sales DESC;
```

### Monthly Sales by Region

Analyzes revenue according to:

* Year
* Month
* Region

This allows geographical sales trends to be compared over time.

### Sales by Customer Segment

Compares customer groups according to:

* Number of customers
* Total sales
* Total profit
* Profit margin

### Store Performance

Measures store performance using:

* Number of transactions
* Units sold
* Sales
* Profit

### Weekend vs. Weekday Sales

Transactions are classified according to whether they occurred during:

* Weekdays
* Weekends

The analysis compares:

* Number of transactions
* Total sales
* Average transaction value

### Top-Selling Products

Products are ranked according to:

* Units sold
* Revenue

### Store Profit Margins

Stores can be compared according to:

```text
profit margin = total profit / total sales × 100
```

### Discount Analysis

The project also evaluates the impact of discounts by comparing:

* Discounted transactions
* Full-price transactions

Metrics include:

* Number of transactions
* Revenue
* Profit
* Average discount
* Profit margin

## Project Structure

```text
olap-sales-data-warehouse/
│
├── 01_create_schema.sql
├── 02_load_sample_data.sql
├── Queries.ipynb
├── docker-compose.yml
├── LICENSE
└── README.md
```

## Database Schema

The database schema is created using:

```text
01_create_schema.sql
```

This script creates:

```text
dw.dim_date
dw.dim_product
dw.dim_store
dw.dim_customer
dw.fact_sales
```

Indexes are also created on the foreign-key columns of the sales fact table to improve analytical query performance.

## Loading Sample Data

Sample data is inserted using:

```text
02_load_sample_data.sql
```

The script populates all four dimensions and the sales fact table.

## Infrastructure

The database environment is containerized with Docker Compose.

The stack contains:

* MySQL 8
* Adminer

The configuration is defined in:

```text
docker-compose.yml
```

## Running the Project

### 1. Start the containers

From the project directory:

```bash
docker compose up -d
```

Check that the containers are running:

```bash
docker compose ps
```

## 2. Open Adminer

Adminer is available at:

```text
http://localhost:8080
```

The MySQL server is exposed through:

```text
localhost:3306
```

Using the provided Docker configuration, the development credentials are:

```text
Server: db
Username: root
Password: example
```

> These credentials are intended only for local development and educational use.

## 3. Create the Data Warehouse

Execute:

```text
01_create_schema.sql
```

to create the dimensional model.

Then execute:

```text
02_load_sample_data.sql
```

to populate the warehouse with sample data.

## 4. Run the Analytical Queries

The OLAP exercises and query explanations are available in:

```text
Queries.ipynb
```

Start Jupyter Notebook with:

```bash
jupyter notebook
```

and open the notebook.

Alternatively, the SQL queries can be executed directly through Adminer.

## Technologies

* MySQL 8
* SQL
* Docker
* Docker Compose
* Adminer
* Jupyter Notebook

## Data Engineering Concepts

The project demonstrates several fundamental data-engineering and analytics concepts:

* Data warehouses
* OLAP
* Dimensional modeling
* Star schemas
* Fact tables
* Dimension tables
* Measures
* Business dimensions
* Aggregate queries
* SQL joins
* Grouping
* Analytical metrics
* Profitability analysis
* Customer segmentation
* Temporal analysis
* Business intelligence

## Learning Objectives

The main learning objectives of the project are to understand how analytical databases differ from transactional systems and how data should be modeled to efficiently support business-oriented queries.

In particular, the project explores:

1. Designing a dimensional data model.
2. Creating fact and dimension tables.
3. Connecting dimensions through surrogate keys.
4. Loading analytical data.
5. Querying a star schema.
6. Aggregating business metrics.
7. Using Docker to deploy a reproducible database environment.
8. Translating business questions into SQL analytical queries.

## Academic Context

This project was developed as an educational exercise focused on **OLAP, dimensional databases, and analytical SQL**.

It demonstrates the implementation of a small data warehouse and the use of SQL to extract business insights from multidimensional sales data.

## Disclaimer

The dataset is a simplified synthetic retail dataset created for educational purposes.

The project is intended to demonstrate data warehousing and OLAP concepts rather than serve as a production business-intelligence system.

## License

This project is distributed under the license included in the repository.
