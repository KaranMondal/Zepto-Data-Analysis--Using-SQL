<div align="center">

# Zepto Inventory Data Analysis

### Explore product pricing, discounts, stock availability, and inventory value with MySQL

[![SQL](https://img.shields.io/badge/SQL-Analysis-4479A1?logo=mysql&logoColor=white)](Zepto_data_analysis.sql)
[![MySQL](https://img.shields.io/badge/Database-MySQL-4479A1?logo=mysql&logoColor=white)](#-run-the-project)
[![Dataset](https://img.shields.io/badge/Dataset-CSV-2E8B57)](zepto_v2.csv)
[![Rows](https://img.shields.io/badge/Source%20rows-3%2C732-6C5CE7)](#-dataset-at-a-glance)

**A hands-on SQL portfolio project** that turns product-level CSV data into practical inventory and pricing insights.

[Explore the analysis](#-analysis-guide) · [Run it yourself](#-run-the-project) · [View the SQL](Zepto_data_analysis.sql)

</div>

## Contents

- [Project overview](#-project-overview)
- [Workflow](#-workflow)
- [Dataset at a glance](#-dataset-at-a-glance)
- [Data preparation](#-data-preparation)
- [Analysis guide](#-analysis-guide)
- [Run the project](#-run-the-project)
- [How to interpret the results](#-how-to-interpret-the-results)
- [Project files](#-project-files)

## 🔎 Project overview

This project explores a snapshot of Zepto product and inventory data using SQL. It starts with data-quality checks and preparation, then queries the catalog to investigate discounts, pricing, stock availability, estimated inventory value, and product weights.

The goal is to practice an end-to-end analytical workflow in MySQL: inspect the source, make it query-ready, ask business-oriented questions, and interpret the results with appropriate caveats.

## 🔄 Workflow

```mermaid
flowchart LR
    A[zepto_v2.csv] --> B[Import as zepto_v2]
    B --> C[Inspect and check data quality]
    C --> D[Add SKU key and normalize category]
    D --> E[Remove zero-MRP row]
    E --> F[Convert prices from paise to rupees]
    F --> G[Run eight product and inventory analyses]
```

## 📊 Dataset at a glance

The source CSV contains **3,732 product rows** across **14 categories**. In the source snapshot, **3,279 rows are marked in stock**, **453 are marked out of stock**, and **one row has an MRP of zero**.

| Source column | Meaning | Notes |
| --- | --- | --- |
| `Category` | Product category | The CSV header includes a UTF-8 byte-order mark (BOM); the SQL script renames the BOM-prefixed column to `category`. |
| `name` | Product name | Names may occur on multiple SKU rows. |
| `mrp` | Maximum retail price | Source values are in paise; the script converts them to rupees. |
| `discountPercent` | Discount percentage | Used to rank products and calculate category averages. |
| `availableQuantity` | Available inventory units | Used in estimated inventory value and inventory weight. |
| `discountedSellingPrice` | Discounted selling price | Source values are in paise; converted to rupees by the script. |
| `weightInGms` | Product weight | Used for price-per-gram and weight-group analyses. |
| `outOfStock` | Stock status | Source values are `TRUE` or `FALSE`. |
| `quantity` | Product quantity field | Retained from the source data. |

## 🧹 Data preparation

The statements at the beginning of [`Zepto_data_analysis.sql`](Zepto_data_analysis.sql) prepare the imported table:

1. Create and select the `zepto_project` database.
2. Count source rows and add an auto-incrementing `sku_id` primary key.
3. Rename the BOM-prefixed `Category` column to `category`.
4. Preview the first ten records and count rows with nulls in the key analytical fields.
5. Inspect distinct categories and group records by stock status.
6. Find product names that appear on multiple SKU rows.
7. Inspect and delete rows with an MRP of zero.
8. Divide `mrp` and `discountedSellingPrice` by 100 to convert paise to rupees.

> [!CAUTION]
> These steps alter the imported table: they add a column, delete the zero-MRP row, and update both price columns in place. Run the script against a **fresh import of the CSV** each time. Re-running it on an already-prepared table can fail when adding the primary key and can divide the prices by 100 again.

## 💡 Analysis guide

The script includes eight question-led queries. Execute them after the preparation statements and use the result grids to explore the product records behind each result.

<details>
<summary><strong>Q1 · Which products have the largest discounts?</strong></summary>

Sorts products by `discountPercent` in descending order and returns the first ten rows. This surfaces the largest listed percentage discounts, not necessarily the lowest final prices or the best price per unit.

</details>

<details>
<summary><strong>Q2 · Which high-MRP products are out of stock?</strong></summary>

Filters to `outOfStock = 'TRUE'` and `mrp > 300`, then sorts by MRP from highest to lowest. Because prices are converted earlier in the script, the threshold is **₹300**.

</details>

<details>
<summary><strong>Q3 · What is the estimated inventory value by category?</strong></summary>

Calculates `SUM(discountedSellingPrice * availableQuantity)` for each category. This is a snapshot estimate using current discounted prices and available units, **not actual sales revenue**.

</details>

<details>
<summary><strong>Q4 · Which products are expensive and lightly discounted?</strong></summary>

Returns products with MRP greater than **₹500** and a discount below **10%**, showing the category, name, MRP, and discount percentage.

</details>

<details>
<summary><strong>Q5 · Which categories offer the highest average discounts?</strong></summary>

Groups rows by category, calculates `AVG(discountPercent)`, sorts averages from highest to lowest, and returns the top five categories.

</details>

<details>
<summary><strong>Q6 · How does discounted price compare per gram?</strong></summary>

Calculates `discountedSellingPrice / weightInGms` for products weighing more than 100 g. The script sorts this value **descending**, so the first rows have the highest price per gram; that is not the same as sorting for the cheapest per-gram value.

</details>

<details>
<summary><strong>Q7 · How can products be grouped by weight?</strong></summary>

Uses a `CASE` expression to assign each distinct product name and weight to one of three groups:

| Group | Weight rule |
| --- | --- |
| Low | Under 1,000 g |
| Medium | 1,000 g to under 5,000 g |
| Bulk | 5,000 g or more |

</details>

<details>
<summary><strong>Q8 · How much product weight is in inventory by category?</strong></summary>

Calculates `SUM(weightInGms * availableQuantity)` for each category, producing total inventory weight in grams. The query currently orders by `SUM(weightInGms)` rather than by the calculated quantity-weighted total.

</details>

## 🚀 Run the project

### Requirements

- A MySQL server and a client such as MySQL Workbench.
- The two project files: [`zepto_v2.csv`](zepto_v2.csv) and [`Zepto_data_analysis.sql`](Zepto_data_analysis.sql).

### Steps

1. Create or select a MySQL server connection.
2. Import `zepto_v2.csv` into a table named **`zepto_v2`** in the `zepto_project` schema. Preserve the original columns and source values; do not convert the prices during import.
3. Open `Zepto_data_analysis.sql` in your SQL client.
4. Execute the script from top to bottom so the data preparation runs before the analysis queries.
5. Review the result grids. The script returns separate results for the checks and analytical questions.

The SQL uses MySQL-specific syntax, including `AUTO_INCREMENT` and `#` comments. The CSV has a UTF-8 BOM at the beginning of its first header; if your import tool changes or strips it, adjust the `CHANGE COLUMN` statement to match the imported column name.

## 🧭 How to interpret the results

- **Discount percentage is not unit value.** Compare price per gram or other unit measures when package weights differ.
- **Estimated inventory value is not sales.** It multiplies current discounted price by available quantity and does not include sales history, stock movement, or costs.
- **Repeated product names are not sales counts.** The initial repeated-name query counts SKU rows per name; it has no transaction or sales-volume data.
- **Weight categories are simple thresholds.** They are useful for grouping this dataset, not a universal definition of package size.
- **Results describe the supplied snapshot.** They may not reflect current catalog prices or stock.

## 📁 Project files

| File | Description |
| --- | --- |
| [`Zepto_data_analysis.sql`](Zepto_data_analysis.sql) | MySQL setup, data checks, cleanup, and analysis queries. |
| [`zepto_v2.csv`](zepto_v2.csv) | Source product and inventory dataset. |

---

<div align="center">

Made for practicing practical SQL data analysis.

</div>
