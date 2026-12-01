---1. List the name and email address of every customer who registered with BrightMart during the year 2023.
--Sort the result so the most recently registered customer appears first

select * from [dbo].[Brightmart_Customers]

select CustomerName,Email from [dbo].[Brightmart_Customers]
where RegistrationDate between '2023-01-01' and '2023-12-31' order by RegistrationDate desc

--2. The Electronics category is under review — 
--list the name and price of every Electronics product priced between ₹500 and ₹1,500.
select * from [dbo].[Brightmart_Products]

select ProductName,UnitPrice from [dbo].[Brightmart_Products]
where  Category ='Electronics'and UnitPrice between 500 and 1500

--3. BrightMart wants to clean up its contact list. 
--List every customer whose email address is missing.

select CustomerName,Email from [dbo].[Brightmart_Customers]
where Email is null

--4. Marketing wants to reach out to customers whose name
--begins with the letter 'A'. Show their name and city.  

select CustomerName,City from [dbo].[Brightmart_Customers]
where CustomerName like 'a%'

--5. Find every employee who works in the North or South region and holds the designation 'Sales Executive'.
--Show their name, region, and designation.  (Hint: IN + AND)

select EmployeeName,Region,Designation from [dbo].[Brightmart_Employees]
where Region in ('North','South') and Designation='Sales Executive'

--6. List the 10 most expensive products currently in the catalogue,
--showing product name and price, from highest to lowest. 

select top 10  ProductName,UnitPrice from [dbo].[Brightmart_Products]
order by UnitPrice desc

--7. --How many products currently have no cost price on file?  (Hint: IS NULL + COUNT)

select count(ProductName) as nullproducts  from [dbo].[Brightmart_Products]
where CostPrice is null

--8. Show all orders placed through the Online channel with a shipping cost between ₹50 and ₹100.

select * from [dbo].[Brightmart_OverallSales]
where OrderChannel = 'Online' and ShippingCost between 50 and 100

--9. What is the average unit price across all products marked as 'Discontinued'?  (Hint: AVG)

select avg(UnitPrice) as avgDiscontinuedproducts from [dbo].[Brightmart_Products]
where Status='Discontinued'

--10. List the store name and city of every store located in Maharashtra or Karnataka that operates in Offline mode.

select StoreName,City from [dbo].[Brightmart_Stores]
where State in ('Maharashtra','Karnataka') and StoreType='Offline'

--11. Show every return record where the refund amount is between ₹3,000 and ₹8,000.

select * from [dbo].[Brightmart_CustomerReturns]
where RefundAmount between 3000 and 8000

--12. What are the highest and lowest unit prices among all products in the catalogue? 

select max(UnitPrice)as maxvalue,min(UnitPrice) as minvalue  from [dbo].[Brightmart_Products]


