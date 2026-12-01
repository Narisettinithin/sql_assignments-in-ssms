--1. List each order's ID, order date, the customer's name, 
--and the customer's region — but only for orders where the customer record actually exists.  
--(Hint: INNER JOIN)
select s.OrderID,s.OrderDate,c.CustomerName,c.Region from [dbo].[Brightmart_Customers] as c
inner join [dbo].[Brightmart_OverallSales] as s
on c.CustomerID=s.CustomerID

--2. List each order's ID, the product name, and the category 
-- only for orders where the product exists in the catalog.  (Hint: INNER JOIN)
select * from [dbo].[Brightmart_OverallSales]
select OrderID,p.ProductName,p.Category from [dbo].[Brightmart_OverallSales] as s
inner join [dbo].[Brightmart_Products] as p
on p.ProductID=s.ProductID
--3. List each order's ID, the employee's name, and their designation.  (Hint: INNER JOIN)
select s.OrderID,e.EmployeeName,e.Designation from [dbo].[Brightmart_OverallSales] as s
inner join [dbo].[Brightmart_Employees] as e
on s.EmployeeID=e.EmployeeID

--4. List each order's ID, the store name, and the store's type (Online/Offline).  (Hint: INNER JOIN)
select * from [dbo].[Brightmart_Stores]
select s.OrderID,se.StoreName,se.StoreType from [dbo].[Brightmart_OverallSales] as s
inner join [dbo].[Brightmart_Stores] as se
on s.StoreID=se.StoreID

--5. Combine three tables in one query: for every order, 
--show the order ID, customer name, product name, and quantity sold 
--only where both the customer and the product exist. 
--(Hint: INNER JOIN across 3 tables)
select * from [dbo].[Brightmart_Products]
select s.OrderID,c.CustomerName,p.ProductName,s.Quantity from [dbo].[Brightmart_OverallSales] as s
inner join [dbo].[Brightmart_Customers] as c
on s.CustomerID=c.CustomerID
inner join [dbo].[Brightmart_Products] as p
on s.ProductID=p.ProductID

--6. List every order along with the matching product name — using a LEFT JOIN from Sales to Products. 
--Some rows will show a blank/NULL product name; that's expected.  (Hint: LEFT JOIN)
select * from [dbo].[Brightmart_OverallSales]

select s.OrderID,s.ProductID,p.ProductName from [dbo].[Brightmart_OverallSales] as s
left join [dbo].[Brightmart_Products] as p
on s.ProductID=p.ProductID

--7. Using the same join as Question 6, 
--isolate exactly the orders whose Product ID does not exist anywhere in the Products catalog. 
--How many such 'orphan' transactions are there?  
--(Hint: LEFT JOIN + WHERE ... IS NULL)
select count(*) as orphan from [dbo].[Brightmart_OverallSales] as s
left join [dbo].[Brightmart_Products] as p
on s.ProductID=p.ProductID
where p.ProductID is null
--8. List every order along with its return reason, if any — using a LEFT JOIN from Sales to Returns.
--Orders that were never returned should show a NULL return reason.  
--(Hint: LEFT JOIN)
select s.OrderID,r.ReturnReason from [dbo].[Brightmart_OverallSales] as s
left join [dbo].[Brightmart_CustomerReturns] as r
on s.OrderID=r.OrderID

--9. Using the same join as Question 8, isolate exactly the orders that were NEVER returned. 
--How many are there?  
--(Hint: LEFT JOIN + WHERE ... IS NULL)
select count(*) from [dbo].[Brightmart_OverallSales] as s
left join [dbo].[Brightmart_CustomerReturns] as r
on s.OrderID=r.OrderID
where r.ReturnReason is null

--10. Rewrite Question 8 using a RIGHT JOIN instead (keep Sales and Returns in the same left-to-right order,
--just change the join type and flip which side each table sits on).
--Confirm that every row from the Returns table appears in your result.  (Hint: RIGHT JOIN)
select s.OrderID,r.ReturnReason from [dbo].[Brightmart_OverallSales] as s
right join [dbo].[Brightmart_CustomerReturns] as r
on s.OrderID=r.OrderID

--11. List every order along with the matching customer name — using a LEFT JOIN from Sales to Customers. 
--(Hint: LEFT JOIN)
select s.OrderID,c.CustomerName from [dbo].[Brightmart_OverallSales] as s
left join [dbo].[Brightmart_Customers] as c
on s.CustomerID=c.CustomerID

--12. Using the same join as Question 11, isolate exactly the orders whose Customer ID is missing or
--doesn't exist anywhere in the Customers table. How many such orders are there? 
--(Hint: LEFT JOIN + WHERE ... IS NULL)
select count(*) from [dbo].[Brightmart_OverallSales] as s
left join [dbo].[Brightmart_Customers] as c
on s.CustomerID=c.CustomerID
where c.CustomerID is null

--13. For every order placed for an Electronics product, 
--show the order ID, customer name, product name, and order date — 
--sorted so the most recent order appears first. 
--(Hint: INNER JOIN (3 tables) + WHERE + ORDER BY)
select * from [dbo].[Brightmart_Customers]
select * from [dbo].[Brightmart_OverallSales]
select * from [dbo].[Brightmart_Products]

select s.OrderID,c.CustomerName,p.ProductName,s.OrderDate from [dbo].[Brightmart_OverallSales] as s
inner join [dbo].[Brightmart_Customers] as c
on s.CustomerID=c.CustomerID
inner join [dbo].[Brightmart_Products] as p
on s.ProductID=p.ProductID
where p.Category='Electronics'
order by s.OrderDate desc

--14. For each customer region, count how many orders were placed —
--counting only orders where the customer record exists. 
--(Hint: INNER JOIN + GROUP BY + COUNT)
select count(*),c.Region from [dbo].[Brightmart_OverallSales] as s
inner join [dbo].[Brightmart_Customers] as c
on s.CustomerID=c.CustomerID
group by c.Region

--15. For each product category, calculate the total quantity sold — 
--but show only the categories where that total exceeds 1,800 units. 
--(Hint: INNER JOIN + GROUP BY + HAVING SUM)
select sum(s.Quantity),p.Category from [dbo].[Brightmart_OverallSales] as s
inner join [dbo].[Brightmart_Products] as p
on s.ProductID=p.ProductID
group by p.Category
having sum(s.Quantity)>1800

--16. For every order, use a CASE WHEN to label it 'Returned' or 'Not Returned' 
--based on whether a matching Returns record exists, 
--then count how many orders fall into each label.  (Hint: LEFT JOIN + CASE WHEN + GROUP BY)
select 
case when c.OrderID is null then 'Not Returned'
else 'Returned'
end,
 count(*)from  [dbo].[Brightmart_OverallSales] as s
left join [dbo].[Brightmart_CustomerReturns] as c
on s.OrderID=c.OrderID
 group by 
 case when c.OrderID is null then 'Not Returned'
 else 'Returned'
 end



 select * from [dbo].[Brightmart_CustomerReturns]