# Zepto Inventory Data Analysis Using SQL

An exploratory SQL project for analyzing Zepto product, pricing, discount, and inventory data. The project includes a CSV dataset and a MySQL script that prepares the data and answers practical inventory and pricing questions.

## Project files

- `zepto_v2.csv` — product-level source data.
- `Zepto_data_analysis.sql` — database setup, data checks and cleanup, and analysis queries.

## Dataset

The CSV contains these columns:

| Column | Description |
| --- | --- |
| `Category` | Product category |
| `name` | Product name |
| `mrp` | Maximum retail price, initially represented in paise |
| `discountPercent` | Discount percentage |
| `availableQuantity` | Available inventory quantity |
| `discountedSellingPrice` | Discounted selling price, initially represented in paise |
| `weightInGms` | Product weight in grams |
| `outOfStock` | Whether the product is out of stock |
| `quantity` | Quantity associated with the product record |

## Analysis included

The SQL script:

1. Creates and selects the `zepto_project` database.
2. Checks the row count and null values, adds an auto-incrementing `sku_id`, and normalizes the category column name.
3. Compares in-stock and out-of-stock products and finds products represented by multiple SKUs.
4. Removes records with a zero MRP and converts MRP and discounted selling prices from paise to rupees.
5. Queries:
   - The 10 products with the highest discount percentages.
   - High-MRP products that are out of stock.
   - Estimated inventory revenue by category.
   - Products with an MRP over ₹500 and a discount below 10%.
   - The five categories with the highest average discount.
   - Price per gram for products weighing more than 100 g.
   - Weight-based product groups: Low, Medium, and Bulk.
   - Total inventory weight by category.

## Run the project

1. Use MySQL Workbench or another MySQL client to import `zepto_v2.csv` into a table named `zepto_v2` in a MySQL server. Keep the source columns intact during import; the script renames the CSV's BOM-prefixed `Category` header to `category`.
2. Open `Zepto_data_analysis.sql` in the client and execute the statements in order.
3. Review the result grids for the data checks and analysis queries.

The script changes the imported table: it adds a primary key, deletes rows whose MRP is zero, and converts both price columns from paise to rupees. Import a fresh copy of the CSV before rerunning the script.

## Notes

- The SQL uses MySQL syntax, including `AUTO_INCREMENT` and `#` comments.
- Estimated revenue is calculated as discounted selling price multiplied by available quantity; it is an inventory estimate, not recorded sales.
- The price-per-gram query excludes products at or below 100 g. Its output ordering follows the SQL query (`pricepergm` descending).
