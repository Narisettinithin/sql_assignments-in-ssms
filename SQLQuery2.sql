select * from [dbo].[Brightmart_CustomerReturns];

select * from [dbo].[Brightmart_Customers]
select *from [dbo].[Brightmart_OverallSales]

 
select * from [dbo].[Brightmart_OverallSales] 
where customerID=409 and storeID=12 and Quantity=8


select count(*) from  [dbo].[Brightmart_OverallSales]  where PaymentMode='UPI';


select count(*) from [dbo].[Brightmart_OverallSales] where OrderChannel='Online';


select count(*) from [dbo].[Brightmart_OverallSales] 
where OrderChannel='in-store' and OrderDate >= '2026-01-01';



select * from [dbo].[Brightmart_OverallSales] where ProductID=117;


select count(*) from [dbo].[Brightmart_OverallSales] 
where OrderStatus='completed' and UnitPrice >1000;


select count(*) from [dbo].[Brightmart_OverallSales] 
where PaymentMode IN ('UPI', 'Net Banking')


select DISTINCT PaymentMode from [dbo].[Brightmart_OverallSales]

SELECT 1882+1264





