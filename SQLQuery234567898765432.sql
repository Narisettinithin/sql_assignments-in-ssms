select * from [dbo].[Brightmart_OverallSales]


select count(*) from [dbo].[Brightmart_OverallSales] 
where ShipDate is null

select  ReturnID,OrderID,ReturnDate,ReturnReason,RefundAmount from [dbo].[Brightmart_CustomerReturns]
where ReturnID is null or OrderID,ReturnDate,ReturnReason,RefundAmount is null



select CostPrice,  count(*) as cp from [dbo].[Brightmart_Products] 
where CostPrice is null 



