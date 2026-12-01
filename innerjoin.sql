select count(p.ProductID) from [dbo].[Brightmart_Products] as p
inner join [dbo].[Brightmart_OverallSales] as s
on p.ProductID=s.ProductID
where s.ProductID in (126,2,58)

select ProductName,ProductID from [dbo].[Brightmart_Products]
order by ProductID

select * from [dbo].[Brightmart_Products] as p
inner join [dbo].[Brightmart_OverallSales] as s
on p.ProductID=s.ProductID

select c.CustomerName,sum(s.UnitPrice) from [dbo].[Brightmart_Customers] as c
inner join [dbo].[Brightmart_OverallSales] as s
on c.CustomerID=s.CustomerID
group by c.CustomerName