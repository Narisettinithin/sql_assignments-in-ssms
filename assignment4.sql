--1. For each product sub-category, count how many products are listed. 
--Sort the result so the sub-category with the most products appears first. 
select * from [dbo].[Brightmart_Products]
select SubCategory,count(*) from [dbo].[Brightmart_Products]
group by SubCategory
order by count(*) desc

--2. For each customer segment, count how many customers belong to it.  
select * from [dbo].[Brightmart_Customers]
select CustomerSegment,count(*) from [dbo].[Brightmart_Customers]
group by CustomerSegment

--3. For each region, count how many employees are based there.
select Region,count(*) from [dbo].[Brightmart_Employees]
group by Region

--4. For each return reason, calculate the average refund amount.

select * from [dbo].[Brightmart_CustomerReturns]

select avg(RefundAmount),ReturnReason from [dbo].[Brightmart_CustomerReturns]
group by ReturnReason

--5. For each order channel, calculate the total shipping cost collected.
select * from [dbo].[Brightmart_OverallSales]

select OrderChannel,sum(ShippingCost) from [dbo].[Brightmart_OverallSales]
group by OrderChannel

--6. Group products by both category and status (Active/Discontinued) together,
--and count how many products fall into each combination. 
select * from [dbo].[Brightmart_Products]

select Category,Status,count(*) from [dbo].[Brightmart_Products]
group by Category,Status

--7. Group customers by region and
--count how many fall into each group. 
--Look closely at your output — you'll notice more rows than the 4 regions BrightMart actually operates in. 
--In one or two lines, explain why this happened and how you'd confirm it. 
--(Hint: GROUP BY (data quality observation))
select Region,count(*) from [dbo].[Brightmart_Customers]
group by Region

--8. Find every employee designation that has fewer than 10 employees.  (Hint: GROUP BY + HAVING)
select * from [dbo].[Brightmart_Employees]

select count(EmployeeName),Designation as Employeecount from [dbo].[Brightmart_Employees]
group by Designation
having count(EmployeeName)<10

--9. Find every product sub-category where more than 3 products are listed. 
select * from [dbo].[Brightmart_Products]

select SubCategory,count(ProductName) from [dbo].[Brightmart_Products]
group by SubCategory
having Count(ProductName)>3

--10. Find every return reason where the average refund amount exceeds ₹5,500.  
--(Hint: GROUP BY + HAVING AVG)
select * from [dbo].[Brightmart_CustomerReturns]

select avg(RefundAmount),ReturnReason from [dbo].[Brightmart_CustomerReturns]
group by ReturnReason
having avg(RefundAmount)>5500

--11. Find every employee region where more than 15 employees are based.
select count(EmployeeName),Region from [dbo].[Brightmart_Employees]
group by Region
having count(EmployeeName)>15

--find the average unit price for each sub-category — 
--but show only the sub-categories where that average exceeds ₹2,000. 
--(Hint: WHERE + GROUP BY + HAVING AVG)
select * from [dbo].[Brightmart_Products]
 select avg(UnitPrice) as average,SubCategory from[dbo].[Brightmart_Products]
 group by SubCategory
 having avg(UnitPrice)>2000

 --13. Looking only at orders placed during the year 2025, 
 --find the total quantity sold for each order channel
 -- but show only channels where that total exceeds 10,600.(Hint: WHERE (BETWEEN) + GROUP BY + HAVING SUM)
 select * from [dbo].[Brightmart_OverallSales]
 select OrderChannel,sum(Quantity) from [dbo].[Brightmart_OverallSales]
 where OrderDate between '2025-01-01' and '2025-12-31'
 group by OrderChannel
 having sum(Quantity)>10600 

 select * from [dbo].[Brightmart_OverallSales]

 --14. Looking only at returns with a refund amount greater than ₹1,000, 
 --count how many fall under each return reason — but show only reasons with more than 160 such returns. 
 --(Hint: WHERE + GROUP BY + HAVING COUNT)
select * from [dbo].[Brightmart_CustomerReturns]
select count(OrderID),ReturnReason from [dbo].[Brightmart_CustomerReturns]
where RefundAmount>1000
group by ReturnReason
having count(OrderID)>160

--15. Among customers who registered between 1 January 2023 and 31 December 2024, 
--count how many belong to each customer segment — but show only segments with more than 100 such customers.  
--(Hint: WHERE (BETWEEN) + GROUP BY + HAVING)
select * from [dbo].[Brightmart_Customers]

select CustomerSegment,count(CustomerID) from [dbo].[Brightmart_Customers]
where RegistrationDate between '2023-01-01' and '2024-12-31'
group by CustomerSegment
having Count(CustomerID)>100

--16. Among products whose name contains the word 'Set', group by category and 
--count how many such products exist in each. 
--Sort the result from most to least.  (Hint: LIKE + GROUP BY + ORDER BY)
select * from [dbo].[Brightmart_Products]
select Category,count(ProductID) from [dbo].[Brightmart_Products]
where ProductName like '%set%'
group by Category
order by count(ProductID) desc

--17. Find the total quantity sold at each store 
--but show only the stores where that total exceeds 2,300. Sort your result from highest to lowest. 
--(Hint: GROUP BY + HAVING + ORDER BY)
select * from [dbo].[Brightmart_OverallSales]

select StoreID,sum(Quantity) as totalquantity,sum(UnitPrice) as totalcost from [dbo].[Brightmart_OverallSales]
group by StoreID
having sum(Quantity)>2300
order by sum(Quantity) desc

--18. Among employees who hold either the 'Store Manager' or 'Regional Manager' designation, 
--count how many work in each region.  (Hint: IN + GROUP BY + COUNT)
select * from [dbo].[Brightmart_Employees]
select count(EmployeeID) as totalemployees,region from [dbo].[Brightmart_Employees]
where Designation in('Store Manager','Regional Manager')
group by Region