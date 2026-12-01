select * from [dbo].[Brightmart_OverallSales]
--total no of orders placed  online and orders amount >1000
select  * from [dbo].[Brightmart_OverallSales]
where OrderChannel='Online' and UnitPrice >1000

----total no of customers placed  online orders  and orders amount >1000 
select  CustomerID,sum(UnitPrice) from [dbo].[Brightmart_OverallSales]
where OrderChannel='Online' 
group by  CustomerID
having sum(UnitPrice)>1000
