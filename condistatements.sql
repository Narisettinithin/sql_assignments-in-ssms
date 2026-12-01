--Using [dbo].[Brightmart_OverallSales]:
--Create a new column called OrderSize based on Quantity:
--If Quantity >= 10 → 'Large Order'
--If Quantity >= 5 → 'Medium Order'
--Otherwise → 'Small Order'
select ProductID,Quantity,
case
when Quantity >=10 then 'Large Order'
when Quantity >=5 then 'medium Order'
else 'Small order'
end as OrderSize
from [dbo].[Brightmart_OverallSales]
