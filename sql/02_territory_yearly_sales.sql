USE AdventureWorks2025;

-- Which territories contributed most to the overall sales change from 2023 to 2024?
-- For the territory with the largest absolute dollar change, how did order count and average order value change?

WITH territory_yearly_sales AS (
	SELECT
		soh.TerritoryID AS territory_id,
		st.Name AS territory_name,
		COUNT(CASE WHEN OrderDate >= '20230101' AND OrderDate < '20240101' THEN 1 END) AS total_2023_orders,
		COUNT(CASE WHEN OrderDate >= '20240101' AND OrderDate < '20250101' THEN 1 END) AS total_2024_orders,
		SUM(CASE WHEN OrderDate >= '20230101' AND OrderDate < '20240101' THEN soh.SubTotal ELSE 0 END) AS sales_2023,
		SUM(CASE WHEN OrderDate >= '20240101' AND OrderDate < '20250101' THEN soh.SubTotal ELSE 0 END) AS sales_2024,
		AVG(CASE WHEN OrderDate >= '20230101' AND OrderDate < '20240101' THEN soh.SubTotal END) AS avg_sales_2023,
		AVG(CASE WHEN OrderDate >= '20240101' AND OrderDate < '20250101' THEN soh.SubTotal END) AS avg_sales_2024
	FROM Sales.SalesOrderHeader AS soh
	LEFT JOIN Sales.SalesTerritory AS st
		ON st.TerritoryID = soh.TerritoryID
	WHERE soh.Status = 5
		AND OrderDate >= '20230101'
		AND OrderDate < '20250101'
	GROUP BY st.Name, soh.TerritoryID
),
territory_yearly_sales_change AS (
	SELECT
		territory_id,
		territory_name,
		total_2023_orders,
		total_2024_orders,
		sales_2023,
		sales_2024,
		avg_sales_2023,
		avg_sales_2024,
		(total_2024_orders - total_2023_orders) AS orders_change,
		(sales_2024 - sales_2023) AS sales_change,
		(avg_sales_2024 - avg_sales_2023) AS avg_sales_change
	FROM territory_yearly_sales
)
SELECT
	territory_id,
	territory_name,
	total_2023_orders,
	total_2024_orders,
	sales_2023,
	sales_2024,
	avg_sales_2023,
	avg_sales_2024,
	sales_change,
	orders_change,
	avg_sales_change,
	ROUND(sales_change * 100.0 / NULLIF(SUM(sales_change) OVER(), 0), 2) AS sales_change_contribution_pct
FROM territory_yearly_sales_change
ORDER BY sales_change DESC;
