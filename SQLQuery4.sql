select distinct Category from [dbo].[Brightmart_Products] 

select * from [dbo].[Brightmart_Products]
where  Category in ('Apparel','Electronics','Stationery')and Status='Discontinued';

select ProductID,ProductName from [dbo].[Brightmart_Products]
where ProductName like 'd%';


select * from [dbo].[Brightmart_OverallSales]
where DiscountPercent between 10 and 15  


select * from [dbo].[Brightmart_Products] where Category is null;

select * from [dbo].[Brightmart_OverallSales] 
where OrderStatus in ('Completed','COMPLETED')




select * from [dbo].[Brightmart_Customers]

select * from[dbo].[Brightmart_Employees]
