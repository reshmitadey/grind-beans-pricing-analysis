CREATE OR ALTER VIEW order_details 
AS
WITH orders as (
    SELECT [OrderID]
          ,[CustomerID]
          ,[ProductID]
          ,[OrderDate]
          ,[Quantity]
          ,[Revenue]
          ,[COGS]
      FROM [grindbeans_sales].[dbo].[Orders_2023]
      UNION ALL
      SELECT [OrderID]
          ,[CustomerID]
          ,[ProductID]
          ,[OrderDate]
          ,[Quantity]
          ,[Revenue]
          ,[COGS]
      FROM [grindbeans_sales].[dbo].[Orders_2024]
      UNION ALL
      SELECT [OrderID]
          ,[CustomerID]
          ,[ProductID]
          ,[OrderDate]
          ,[Quantity]
          ,[Revenue]
          ,[COGS]
      FROM [grindbeans_sales].[dbo].[Orders_2025]
    )
-- Building the actual dataset
 select o.OrderID,
    o.CustomerID,
    o.ProductID,
    c.Region,
    p.ProductName,
    p.ProductCategory,
    o.OrderDate,
    c.CustomerJoinDate,
    o.Quantity,
    p.Price,
    p.Base_Cost,
    o.Revenue,
    CASE 
        WHEN o.Revenue IS NULL
        THEN p.Price*o.Quantity 
        ELSE o.Revenue 
        END AS Cleaned_Revenue,
    o.COGS
 from orders o
 LEFT JOIN customers c
 ON o.CustomerID = c.CustomerID
 LEFT JOIN products p
 ON p.ProductID = o.ProductID
 WHERE o.CustomerID IS NOT NULL;
 GO
