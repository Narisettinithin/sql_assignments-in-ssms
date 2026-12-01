--1. Classify every order as 'High Value' if its unit price is ₹3,000 or more, or 'Standard' otherwise. 
--Show the order ID, unit price, and your new classification column.

select OrderID,UnitPrice,
case when UnitPrice>=3000 then 'High Value' 
else 'Standard'
end as Classification
from [dbo].[Brightmart_OverallSales]

select * from [dbo].[Brightmart_OverallSales]

--4. The Region column has inconsistent casing throughout
--(e.g. 'north', 'NORTH', 'North' are all meant to be the same value). 
--Write a query with a CASE WHEN statement that standardizes every value into exactly one of: North, South, East, West. 
--(Hint: CASE WHEN for standardization)

select * from [dbo].[Brightmart_Customers]

select Region, 
case when Region in ('east','East','EAST') then 'East'
when Region in ('West','WEST','west') then 'West'
when Region in ('north','North','NORTH') then 'North'
when Region in ('South','SOUTH','south') then 'South'
end as StandardRegion
from [dbo].[Brightmart_Customers]


--1. List each order's ID, order date, the customer's name, 
--and the customer's region — but only for orders where the customer record actually exists.  
--(Hint: INNER JOIN)
select OrderID,OrderDate,CustomerName,Region from [dbo].[Brightmart_OverallSales] as p
inner join [dbo].[Brightmart_Customers]as c
on p.CustomerID =c.CustomerID

select * from [dbo].[Brightmart_OverallSales]
select * from [dbo].[Brightmart_Customers]
select * from [dbo].[Brightmart_Products]

--4. List every order along with the matching product name — using a LEFT JOIN from Sales to Products. 
--Some rows will show a blank/NULL product name; that's expected.

select OrderID,p.ProductName,s.ProductID from [dbo].[Brightmart_OverallSales] as s
left join [dbo].[Brightmart_Products] as p
on p.ProductID=s.ProductID
where P.ProductID is Null

--5. Using the same join as Question 6, 
--isolate exactly the orders whose Product ID does not exist anywhere in the Products catalog.
--How many such 'orphan' transactions are there?
select * from [dbo].[Brightmart_OverallSales]

select count (*) as OrphanTransactions from [dbo].[Brightmart_OverallSales] as s
left join [dbo].[Brightmart_Products] as p
on s.ProductID=p.ProductID
where p.ProductID is null

--6. List every order along with its return reason, if any. 
--Orders that were never returned should show a NULL return reason.

 select s.OrderID,s.OrderDate,r.ReturnReason from [dbo].[Brightmart_OverallSales] as s
 left join [dbo].[Brightmart_CustomerReturns] as r
 on s.OrderID=r.OrderID
 
 select * from [dbo].[Brightmart_CustomerReturns]

 --7. Rewrite Question 6 using a RIGHT JOIN instead 
 --(keep Sales and Returns in the same left-to-right order, 
 --just change the join type and flip which side each table sits on). 
 --Confirm that every row from the Returns table appears in your result.

select s.OrderID,s.OrderDate,r.ReturnReason from [dbo].[Brightmart_OverallSales] as s
right join [dbo].[Brightmart_CustomerReturns] as r
on s.OrderID=r.OrderID

select * from [dbo].[Brightmart_CustomerReturns]
