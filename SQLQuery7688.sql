select * from [dbo].[Brightmart_OverallSales]


select sum(Quantity) from [dbo].[Brightmart_OverallSales]

select min(OrderDate) as min_value from [dbo].[Brightmart_OverallSales]

select max(OrderDate) as max_value from [dbo].[Brightmart_OverallSales]

select Count(Quantity) as count_unitprice from [dbo].[Brightmart_OverallSales]

select avg(Quantity) as avg_value from [dbo].[Brightmart_OverallSales]


select sum(Quantity)/count(Quantity) from [dbo].[Brightmart_OverallSales]



--1 total number of stores openes in 2020
select Count(OpeningDate) from [dbo].[Brightmart_Stores]
where OpeningDate between '2020-01-01' and '2020-12-31'


select * from [dbo].[Brightmart_OverallSales]
select * from [dbo].[Brightmart_Customers]


--total products sold in 2024
select count(OrderDate) from [dbo].[Brightmart_OverallSales]
where OrderDate between '2024-01-01' and '2024-12-31'

--maximum sales
select max(UnitPrice) from [dbo].[Brightmart_OverallSales]


--how many customers placed order in 2024
select count(CustomerID) from [dbo].[Brightmart_OverallSales]
where OrderDate between '2024-01-01' and '2024-12-31'






