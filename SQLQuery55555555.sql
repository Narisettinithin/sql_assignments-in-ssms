select Category,CostPrice from [dbo].[Brightmart_Products] 
order by Category asc,  CostPrice desc

select top 10 * from [dbo].[Brightmart_Products] 
order by Category

select  ReturnID,OrderID from[dbo].[Brightmart_CustomerReturns]
where ReturnReason='Late Delivery' and ReturnDate between '2025-01-01' and '2025-12-31' order by ReturnDate desc


select top 20 ReturnID,OrderID from [dbo].[Brightmart_CustomerReturns]
where ReturnReason='Late Delivery' and ReturnDate between '2025-01-01' and '2025-12-31' order by ReturnDate Desc


select top 20 * from [dbo].[Brightmart_CustomerReturns]
where ReturnReason='Late Delivery' and ReturnDate between '2025-01-01' and '2025-12-31' order by ReturnDate Desc


select * from [dbo].[Brightmart_Stores]
where StoreType ='online' and Region ='North' 
and OpeningDate between '2020-08-01' and '2020-08-31' and StoreName like '%a%'



select StoreID,StoreName from [dbo].[Brightmart_Stores]
where StoreType ='online' and Region ='North' and OpeningDate between '2020-08-01' and '2020-08-31' 
and StoreName like 'b%' or StoreName like 'c%'


