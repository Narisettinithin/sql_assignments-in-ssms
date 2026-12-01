--1. Find every employee who was hired between 1 January 2023 and 30 June 2023 AND holds the designation 'Sales Executive'.
--Show their name, region, and hire date.  (Hint: BETWEEN + AND)
select * from [dbo].[Brightmart_Employees]

select EmployeeName,Region,HireDate from [dbo].[Brightmart_Employees]
where HireDate between '2023-01-01' and '2023-06-30' and Designation ='Sales Executive'

--2. List every product that belongs to the Electronics or Home Decor category 
--AND is priced above ₹2,000. Show product name, category, and price.  (Hint: OR + AND)
select * from [dbo].[Brightmart_Products]

select ProductName,Category,UnitPrice from [dbo].[Brightmart_Products]
where Category in ('Electronics','Home Decor') and UnitPrice > 2000

--3. List the name and hire date of every Store Manager who works in North and South region.  (Hint: IN + AND) 

select * from [dbo].[Brightmart_Employees]

select EmployeeName,HireDate from [dbo].[Brightmart_Employees]
where Designation='Store Manager' and Region in ('North','South')

--4. Show the name and city of every customer whose name starts with the letter 'S' OR ends with the letter 'a'.
select * from [dbo].[Brightmart_Customers]

select CustomerName,City from [dbo].[Brightmart_Customers]
where CustomerName like 's%' or CustomerName like '%a'

--5. BrightMart's finance team is auditing late-delivery refunds. 
--List every return where the reason is 'Late Delivery' AND the refund amount is between ₹3,000 and ₹8,000.
select * from [dbo].[Brightmart_CustomerReturns]

select ReturnID,RefundAmount from [dbo].[Brightmart_CustomerReturns]
where ReturnReason='Late Delivery' and RefundAmount  between 3000 and 8000

--6. List all products sorted first by category (A to Z), then by price (highest to lowest) within each category. 
--Show only the top 15 rows of this sorted list.
select * from [dbo].[Brightmart_Products]

select top 15 * from [dbo].[Brightmart_Products]
order by Category asc ,UnitPrice desc

--7. Show the name, city, and registration date of every VIP customer located in Delhi.  (Hint: AND)
select * from [dbo].[Brightmart_Customers]

select CustomerName,City,RegistrationDate from [dbo].[Brightmart_Customers]
where CustomerSegment='VIP' and City='Delhi'

--8. For all orders placed through the Online channel,
--what is the total quantity sold and the average discount percentage given?  (Hint: SUM + AVG)
select * from [dbo].[Brightmart_OverallSales]

select sum(Quantity) as totalquantity,avg(DiscountPercent) avgpercent from [dbo].[Brightmart_OverallSales]
where OrderChannel='Online'

--9. List the name and registration date of every customer who registered before 1 January 2024,
--sorted from oldest registration to newest.  
select * from [dbo].[Brightmart_Customers]

select CustomerName,RegistrationDate from [dbo].[Brightmart_Customers]
where RegistrationDate < '2024-01-01' order by RegistrationDate asc
