# AdventureWorks Territory Sales Analysis

SQL and Power BI analysis of shipped-order sales across ten territories, comparing calendar years 2023 and 2024.

## Report

![AdventureWorks Territory Sales Report](images/AdventureWorks_Territory_Sales_Change_Performance.png)

The Power BI report presents 2024 territory sales, each territory’s contribution to the overall sales change, and a closer look at France’s order count and average order value.

The repository includes the report screenshot, Power BI file, and supporting SQL scripts.

## Business Questions

1. Which territories generated the most sales in 2024?
2. Which territories contributed most to the overall sales change from 2023 to 2024?
3. For the territory with the largest absolute sales change, how did order count and average order value change?

## Data and Tools

- **Database:** AdventureWorks2025 sample transactional database
- **Tables:** `Sales.SalesOrderHeader` and `Sales.SalesTerritory`
- **Tools:** SQL Server, SQL Server Management Studio, and Power BI Desktop
- **Join key:** `TerritoryID`

AdventureWorks contains fictional business data. Findings describe this sample dataset.

## Scope and Metric Definitions

- **Orders included:** Shipped orders (`Status = 5`).
- **Period:** January 1, 2023 through December 31, 2024.
- **Sales:** Sum of `SubTotal`, excluding tax and freight.
- **Order count:** Number of sales orders.
- **Average order value:** Total sales divided by total orders.
- **Change:** 2024 value minus 2023 value.
- **Contribution to net sales change:** A territory’s sales change divided by the sales change across all territories, multiplied by 100.

Negative contributions identify territories whose sales declines offset growth elsewhere. Contribution percentages are not individual territory growth rates.

## Method

1. Joined order headers to territory names.
2. Aggregated shipped orders to rank territories by 2024 sales.
3. Used conditional aggregation and CTEs to compare annual sales, order counts, and average order values.
4. Used a window calculation to calculate contributions to the overall net sales change.
5. Imported two territory-level summaries into Power BI and connected them through a one-to-one relationship on territory ID.
6. Compared report values with the SQL results.

Overall average order value was calculated from total sales and total orders for each year, rather than averaging territory-level averages.

## Key Findings

### 2024 Sales Leaders

The five highest-sales territories were:

1. Southwest — $9,121,931.65
2. Canada — $6,231,209.96
3. Northwest — $6,018,432.58
4. Australia — $4,246,450.55
5. France — $3,816,543.33

### Contributions to Sales Growth

Total sales increased by approximately **$12.07 million**.

France contributed the largest share of the net increase at **18.72%**, followed by Australia, United Kingdom, Germany, and Northwest.

Northeast and Southeast recorded sales declines, partially offsetting increases elsewhere.

### France

| Metric | 2023 | 2024 |
|---|---:|---:|
| Orders | 290 | 1,282 |
| Sales | $1,557,152.94 | $3,816,543.33 |
| Average order value | $5,369.49 | $2,977.02 |

France’s sales increased by **$2,259,390.39**. Order count increased by **992**, while average order value decreased by **$2,392.47**.

The increase in order count outweighed the decrease in average order value.

## Limitations

This analysis identifies where sales changed and describes accompanying changes in order count and average order value. It does not establish the underlying causes.

Product mix, pricing, discounts, customer behavior, and sales-channel changes were not investigated. Sales figures do not measure profitability.

The imported summaries support territory-level annual comparisons; they do not retain individual orders or monthly detail.

## Reproducing the Analysis

Run the included SQL scripts against AdventureWorks2025 in SQL Server.

Open the PBIX file in Power BI Desktop to inspect the report. Refreshing the data requires access to the database and updating the connection settings for your SQL Server instance.

## Project Authorship

I wrote the SQL queries and built the Power BI report from a supplied business brief. ChatGPT provided review feedback, helped correct calculations, suggested presentation changes, and drafted this README.
