USE AdventureWorks2025;

-- Which territories generated the most sales in 2024?

SELECT
	soh.TerritoryID AS territory_id,
	st.Name AS territory_name,
	COUNT(*) AS total_orders,
	SUM(soh.SubTotal) AS total_sales
FROM Sales.SalesOrderHeader AS soh
LEFT JOIN Sales.SalesTerritory AS st
	ON st.TerritoryID = soh.TerritoryID
WHERE Status = 5
	AND OrderDate >= '20240101'
	AND OrderDate < '20250101'
GROUP BY st.Name, soh.TerritoryID
ORDER BY total_sales DESC, territory_name ASC;
