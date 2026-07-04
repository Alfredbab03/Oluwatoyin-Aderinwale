SELECT 
	OrderID, 
  Product,
  TotalPrice
FROM 
	`prepare-stage-tutorial.e_commerce_dataset.e_commerce_dataset`
ORDER BY 
	Totalprice DESC;


SELECT
  Product,
  SUM(Quantity) AS Total_Quantity
FROM
  `prepare-stage-tutorial.e_commerce_dataset.e_commerce_dataset`
GROUP BY
  Product;


SELECT
	Product,
    count(OrderID) AS TotalOrder,
    round(SUM(TotalPrice), 2) AS TotalRevenue,
    round(AVG(TotalPrice), 2) AS Avgordervalue
FROM 
	`prepare-stage-tutorial.e_commerce_dataset.e_commerce_dataset`
GROUP BY 
	Product
ORDER BY 
	TotalRevenue DESC;


SELECT
	OrderStatus,
  count(OrderID) AS TotalOrders,
	round(count(OrderID) * 100/ (SELECT count(*) FROM `prepare-stage-tutorial.e_commerce_dataset.e_commerce_dataset`), 1) AS Percentage
FROM 
	`prepare-stage-tutorial.e_commerce_dataset.e_commerce_dataset`
GROUP BY
	OrderStatus
ORDER BY
	TotalOrders DESC;


SELECT 
  PaymentMethod,
  COUNT(OrderID) AS TotalOrders,
  ROUND(SUM(TotalPrice), 2) AS TotalRevenue
FROM
  `prepare-stage-tutorial.e_commerce_dataset.e_commerce_dataset`
GROUP BY 
  PaymentMethod
ORDER BY 
  TotalRevenue DESC;


SELECT
  CustomerID,
  COUNT(OrderID) AS Order_Request,
  ROUND(SUM(TotalPrice), 2) AS Amount_Spent
FROM
  `prepare-stage-tutorial.e_commerce_dataset.e_commerce_dataset`
GROUP BY
  CustomerID
ORDER BY
  Amount_Spent DESC
  LIMIT 10;


SELECT 
  OrderID,
  CustomerID,
  Product,
  OrderStatus,
  TotalPrice
FROM
  `prepare-stage-tutorial.e_commerce_dataset.e_commerce_dataset`
WHERE
  OrderStatus = "Delivered"
  AND TotalPrice > (SELECT AVG(TotalPrice) FROM `prepare-stage-tutorial.e_commerce_dataset.e_commerce_dataset`)
ORDER BY TotalPrice DESC;


SELECT
  ReferralSource,
  count(OrderID) AS TotalOrder,
  round(SUM(TotalPrice), 2) AS TotalRevenue,
  round(AVG(TotalPrice), 2) AS Avgordervalue  
FROM
  `prepare-stage-tutorial.e_commerce_dataset.e_commerce_dataset`
GROUP BY
  ReferralSource
ORDER BY
  TotalRevenue DESC;


SELECT
  Year,
  Month,
  COUNT(OrderID) AS Total_Orders,
  ROUND(SUM(TotalPrice), 2) AS Monthly_Revenue
FROM
  `prepare-stage-tutorial.e_commerce_dataset.e_commerce_dataset`
WHERE 
  Year = 2024
GROUP BY 
  Year,
  Month
ORDER BY 
  Month;


SELECT
  CASE WHEN CouponCode = 'NONE' THEN 'No Coupon'
  ELSE 'Coupon Used' END AS CouponUsage,
  count(OrderID) AS TotalOrder,
  round(SUM(TotalPrice), 2) AS TotalRevenue,
  round(AVG(TotalPrice), 2) AS Avgordervalue  
FROM
  `prepare-stage-tutorial.e_commerce_dataset.e_commerce_dataset`
GROUP BY 
  CouponUsage;


SELECT
  Product,
  COUNT(OrderID) AS TotalOrders,
  SUM(CASE WHEN OrderStatus = 'Cancelled' THEN 1 ELSE 0 END) AS Cancelled,
  ROUND(SUM(CASE WHEN Orderstatus = 'Cancelled' THEN 1 ELSE 0 END) * 100/ COUNT(OrderID), 1) AS Cancel_Rate
FROM
  `prepare-stage-tutorial.e_commerce_dataset.e_commerce_dataset`
GROUP BY
  Product
ORDER BY
  Cancel_Rate DESC;
