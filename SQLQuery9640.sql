--Display all Electronics products sold and status active where the CostPrice is greater than 1500, ordered by Price (highest first).

select * from [dbo].[Brightmart_Products]


select ProductName,Category,CostPrice from [dbo].[Brightmart_Products]
where Category='Electronics' and status='Active'  order by CostPrice desc

--PaymentMode is UPI or Card
--Quantity is greater than 2
--Order by OrderDate (latest first)

select * from [dbo].[Brightmart_OverallSales]

Select Orderid,PaymentMode,Quantity,OrderDate from [dbo].[Brightmart_OverallSales]
where PaymentMode in ('UPI','Credit Card')
and Quantity > 2 order by OrderDate desc


--Find all orders where
--PaymentMode in net banking,upi,cash
-- unit Price greater than 300
--Quantity between 2 and 8

select OrderID,PaymentMode,Quantity from [dbo].[Brightmart_OverallSales] 
where PaymentMode in ('Net Banking','UPI','CASH')
and UnitPrice > 300 and Quantity between 2 and 8  order by Quantity desc