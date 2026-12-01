select * from [dbo].[Brightmart_OverallSales]
select top 1 * from [dbo].[Brightmart_CustomerReturns]
select top 1 * from [dbo].[Brightmart_Customers]
select top 1 * from [dbo].[Brightmart_Employees]
select top 1 * from [dbo].[Brightmart_Products]
select top 1 * from [dbo].[Brightmart_Stores]

select ProductID,sum(Quantity) as totalnumbers from [dbo].[Brightmart_OverallSales]
group by ProductID
order by sum(Quantity)

select ProductID,sum(Quantity) as totalQuantity from [dbo].[Brightmart_OverallSales]
where OrderStatus in ('Completed','Compeleted')
group by productID
order by totalQuantity desc

select OrderChannel,count(OrderID) from [dbo].[Brightmart_OverallSales]
where year (OrderDate) ='2024'
group by OrderChannel

select ProductID,count(Quantity),avg(UnitPrice) as avg from [dbo].[Brightmart_OverallSales]
where Quantity >=3
group by ProductID

--Find the total quantity sold for each EmployeeID, but only consider orders where:
select EmployeeID,sum(Quantity) as totalQUANTITY from  [dbo].[Brightmart_OverallSales]
where OrderStatus in ('completed','Completed','COMPLETED')
group by EmployeeID
having count(Quantity) >2

--Find the number of orders for each StoreID, but only consider orders where OrderChannel = 'Online'.
select StoreID,count(OrderID) from [dbo].[Brightmart_OverallSales]
where OrderChannel='Online'
Group by StoreID

--Find the average DiscountPercent for each PaymentMode, considering only orders where DiscountPercent > 10.
select PaymentMode,avg(DiscountPercent) from [dbo].[Brightmart_OverallSales]
where DiscountPercent >10
group by PaymentMode

--Find the ProductIDs where the total quantity sold is greater than 50.
select ProductID,Sum(Quantity) from [dbo].[Brightmart_OverallSales]
group by ProductID
having sum(Quantity)>50

--Find the PaymentModes that have more than 100 orders.
select PaymentMode,Count(OrderID) from [dbo].[Brightmart_OverallSales]
group by PaymentMode
having count(OrderID) >100