select *,count(p.ProductID) as po from [dbo].[Brightmart_Products] as p 
inner join [dbo].[Brightmart_OverallSales] as s
on p.ProductID=s.ProductID


select * from [dbo].[Brightmart_CustomerReturns]