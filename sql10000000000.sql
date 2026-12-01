select * from [dbo].[Brightmart_OverallSales]

select Distinct OrderStatus from [dbo].[Brightmart_OverallSales] 

select count(*) as ordersplaced from [dbo].[Brightmart_OverallSales] 
where OrderStatus in ('Retuned','Completed','cancelled') and OrderDate between '2026-01-01' and '2026-03-31'

select * from [dbo].[Brightmart_OverallSales] 
where notes is not null


select * from [dbo].[Brightmart_Customers]

select CustomerName from [dbo].[Brightmart_Customers] 
where year([RegistrationDate]) in  ('2020','2021','2022')


select CustomerName from [dbo].[Brightmart_Customers] where Region in ('north','south')


select * from [dbo].[Brightmart_Employees] 
where EmployeeName like '%a'


select * from [dbo].[Brightmart_Employees] 
where EmployeeName like 'a%' and ManagerID =10

select * from [dbo].[Brightmart_Customers] 
where CustomerSegment ='VIP' AND region in ('South','North')


select * from [dbo].[Brightmart_Customers]  
where region ='North' and RegistrationDate between '2026-01-01' and '2026-07-01'





select * from [dbo].[Brightmart_Customers] where CustomerName ='Rahul Iyer' or CustomerID=414