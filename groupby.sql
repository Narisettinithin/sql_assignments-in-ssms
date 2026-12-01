select * from  [dbo].[Brightmart_OverallSales]

select * from [dbo].[Brightmart_Products]

select ProductName,sum(CostPrice)  from [dbo].[Brightmart_Products]
group by ProductName

select distinct ProductName from [dbo].[Brightmart_Products]

select Productname  from [dbo].[Brightmart_Products]
where ProductName is null

select count(ProductName) from [dbo].[Brightmart_Products]

select distinct ProductID ,ProductName from [dbo].[Brightmart_Products]
where ProductID = 126

select * from [dbo].[Brightmart_Customers]

select State,count(CustomerSegment) as vipCustomers from [dbo].[Brightmart_Customers]
where CustomerSegment = 'VIP' group by State

select State,count(CustomerID) as vipCustomers from [dbo].[Brightmart_Customers]
where CustomerSegment = 'VIP' group by State,CustomerSegment 

select * from [dbo].[Brightmart_Stores]

select State,count(StoreName) from [dbo].[Brightmart_Stores]
where State='Maharashtra' and year(OpeningDate)='2021' group by State
