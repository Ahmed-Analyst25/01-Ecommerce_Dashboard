<div align="center">

<img src="carto-hero.gif" alt="Carto E-commerce Intelligence: MySQL, Power BI, 7 tables, 15 SQL exercises and 3 analytical views" width="100%"/>

![MySQL](https://img.shields.io/badge/MySQL-Relational%20Database-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-Report%20Design-F2C811?style=for-the-badge&logo=powerbi&logoColor=171717)
![SQL](https://img.shields.io/badge/SQL-15%20Exercises-1B6B5D?style=for-the-badge)

**From relational data to business insight.**

A portfolio training project combining MySQL, analytical SQL and an editable Power BI report.

[Report experience](#02--report-experience) · [Data model](#03--data-model) · [SQL analysis](#04--sql-analysis) · [Explore the project](#05--explore-the-project)

[**Open Power BI file**](Solution_Report/Graduate_Project_Dashboard.pbix) &nbsp; | &nbsp; [**View SQL solution**](Solution_Report/GraduateProjectSQlFile.sql)

</div>

---

## 01 / Project at a glance

Carto E-Commerce explores what an online retailer can learn from its sales, customers and product portfolio. The project connects a seven-table MySQL database, analytical SQL exercises and an editable Power BI report.

| Business lens | Business question |
| :--- | :--- |
| **Sales performance** | Which products, categories and locations contribute most to sales, and how do sales change over time? |
| **Customer analytics** | How do order frequency, spending, acquisition and churn status vary? |
| **Product intelligence** | How do price, quantity sold, category contribution and product profit compare? |

> This is a training project rather than an assessment performed on a live merchant. The animated visuals are illustrations of the report structure and analytical focus, not numerical results.

## 02 / Report experience

The supplied Power BI report uses one report canvas, **E-Commerce Reports**, with four named bookmarks: a landing page, a summary report, a customers report and a products report. Buttons and bookmark states organize the three analytical views.

<img src="carto-report-tour.gif" alt="Animated guide to the Summary, Customers and Products report views" width="100%"/>

| View | Visuals found in report metadata | Business purpose |
| :--- | :--- | :--- |
| **01 · Summary** | City map, product sales bar chart, category sales and profit-margin charts, monthly sales line chart | Understand overall performance by time, geography and product mix |
| **02 · Customers** | Sales per customer, churn donut, average orders by order frequency, order-frequency distribution, new customers by month | Explore spending, acquisition and repeat-order patterns |
| **03 · Products** | Price vs quantity scatter, category/product/month matrix, monthly category sales, category treemap, product profit bar chart | Compare the product portfolio and sales patterns |

### KPI and metric inventory

| Sales & profitability | Customers & retention |
| :--- | :--- |
| **Total Sales** | **DistinctCustomerNum** |
| **TotalProfit** | **NewCustomers** |
| **ProfitMargin_Perc** | **Avg_Orders_per_Customer** |

These field names were observed in the report layout; they are not independently verified DAX definitions or numerical findings.

<details>
<summary><b>View the original report structure diagram</b></summary>
<br/>
<img src="report-structure.png" alt="Landing, Summary, Customers and Products views illustrated from PBIX metadata" width="100%"/>
<p>Documentation schematic, not a rendered dashboard screenshot.</p>
</details>

> The animations and schematic are documentation graphics, not rendered dashboard screenshots. The original editable report and supplied training files are included. The database script contains customer contact fields; the source data must be fictional and authorized for public sharing. The PBIX contains an embedded model and connection metadata; review source settings before connecting or refreshing.

## 03 / Data model

The supplied MySQL schema contains **seven related tables**. Orders are at order-header grain and OrderDetails are at order-line grain.

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    ORDERS ||--o{ ORDERDETAILS : contains
    PRODUCTS ||--o{ ORDERDETAILS : appears_in
    CATEGORIES o|--o{ PRODUCTS : groups
    ADDRESS ||--o{ CUSTOMERS : assigned_to
    CALENDAR ||--o{ CUSTOMERS : registers
    CALENDAR ||--o{ ORDERS : order_date
    CALENDAR ||--o{ ORDERS : delivery_date
```

| Table | Grain / role | Relevant fields |
| :--- | :--- | :--- |
| Orders | One row per order | OrderID, CustomerID, OrderDateID, DeliveryDateID, TotalAmount |
| OrderDetails | One row per order line | OrderDetailID, OrderID, ProductID, Quantity, UnitPrice |
| Products | One row per product | ProductID, Price, StockQuantity, CategoryID |
| Categories | One row per category | CategoryID, CategoryName |
| Customers | One row per customer | CustomerID, AddressID, RegistrationDateID |
| Address | One row per address | AddressID, City, Country |
| Calendar | One row per day | DateID, Date, Year, Month, DayOfWeek |

**Grain matters:** order-level revenue is summed from Orders; line-level revenue can be calculated from Quantity × UnitPrice. Do not sum order-header totals after joining directly to multiple order lines without accounting for the one-to-many relationship. The schema has separate order and delivery date keys.

## 04 / SQL analysis

The original solution contains 15 numbered tasks using filters, multi-table joins, aggregation, subqueries, a view, a stored procedure, a CTE and window functions.

| Theme | Examples |
| :--- | :--- |
| Product analysis | Price range, prices above average, customers of highest-priced product, top products within each category |
| Customer analysis | 2024 registrations in USA, high-spending customer view, customer order procedure, last-90-day purchasers, customer spending rank |
| Sales and delivery | Monthly sales, weekend orders, delivery duration, highest-quantity category |
| Data modification | Electronics price increase and zero-total order deletion (training exercises) |

**Technical skills demonstrated:** relational modeling · multi-table joins · aggregation · subqueries · views and stored procedures · CTEs · window ranking · Power BI report design · bookmark navigation.

<details>
<summary><b>Original SQL notes and edge cases</b></summary>

The original SQL solution is preserved as written. Task 2 uses 2024 despite a 2004 comment, Task 12 checks delivery dates rather than a separate order status, Task 9 uses RANK (ties may return more than three entries), and Task 14 depends on the current date.

</details>

## 05 / Explore the project

### Power BI Desktop

1. Open [Graduate_Project_Dashboard.pbix](Solution_Report/Graduate_Project_Dashboard.pbix) in Microsoft Power BI Desktop.
2. Use the landing page and bookmark buttons to navigate the Summary, Customers and Products views.
3. Review existing source connections and parameters before refreshing or publishing. The report contains an embedded data model and connection metadata; this documentation does not verify refresh credentials or the underlying DAX calculations.

### SQL training environment

The supplied [database script](Resources/Mini%20Project%20-%20ECommerceDB%20Script.sql) and [SQL solution](Solution_Report/GraduateProjectSQlFile.sql) target MySQL 8.0+ syntax. Use a disposable, isolated database only.

> [!CAUTION]
> The supplied setup script drops an existing ECommerceDB database and several tables before recreating them. Do not run it on an instance that contains work you need. Tasks 3 and 4 in the solution update product prices and delete orders. The view and stored procedure require creation privileges. Execute and review each task individually.

## 06 / Repository structure

```text
01-Ecommerce_Dashboard/
├── README.md
├── carto-hero.gif                # animated introduction
├── carto-report-tour.gif         # animated view guide
├── carto-project-overview.png
├── report-structure.png
├── Resources/                  # training requirements and database script
│   ├── Mini Project - ECommerceDB Script.sql
│   ├── Powerbi requirments.pdf
│   ├── Technical_Assignment_7.md
│   └── Technical_Assignment_7.pdf
└── Solution_Report/
    ├── GraduateProjectSQlFile.sql
    └── Graduate_Project_Dashboard.pbix
```

| Resource | Open file |
| :--- | :--- |
| MySQL database setup | [Source SQL](Resources/Mini%20Project%20-%20ECommerceDB%20Script.sql) |
| SQL assignment | [Markdown](Resources/Technical_Assignment_7.md) · [PDF](Resources/Technical_Assignment_7.pdf) |
| Power BI requirements | [Requirements PDF](Resources/Powerbi%20requirments.pdf) |
| SQL solution | [Solution SQL](Solution_Report/GraduateProjectSQlFile.sql) |
| Power BI report | [Editable PBIX](Solution_Report/Graduate_Project_Dashboard.pbix) |

<details>
<summary><b>Scope and verification</b></summary>


- Original assignment: SQL mini project and Power BI report design supplied as training material.
- The report views and field names were inspected from the PBIX layout metadata. Power BI Desktop rendering and underlying DAX calculation logic were not independently tested here.
- The six original files shown above are preserved unchanged alongside the documentation graphics. The separate source artwork folder is not included.
- The project demonstrates report navigation and chart selection. Unverified requirements such as row-level security, incremental refresh or parameter management are not presented as implemented features.

</details>

---

<div align="center">

**Ahmed Saleh** · Data Analytics Portfolio

MySQL · Power BI · Business Intelligence

[GitHub profile](https://github.com/Ahmed-Analyst25)

</div>
