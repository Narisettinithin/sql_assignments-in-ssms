--1. Classify every order as 'High Value' if its unit price is ₹3,000 or more, or 'Standard' otherwise.
--Show the order ID, unit price, and your new classification column.  (Hint: CASE WHEN...THEN...ELSE)
select OrderID,UnitPrice,
case when UnitPrice>=3000 then 'High Value'
else 'Standard'
end as Classification
from [dbo].[Brightmart_OverallSales]

--2. Classify every product into a price tier: 'Premium' if the price is above ₹2,000,
--'Mid-Range' if it's between ₹500 and ₹2,000, and 'Budget' otherwise. Show the product name, price, 
--and tier.  (Hint: CASE WHEN with BETWEEN-style range)
select * from [dbo].[Brightmart_Products]
select ProductName,UnitPrice,
case when UnitPrice>2000 then 'Premium'
when UnitPrice between 500 and 2000 then 'Mid Range'
else 'Budget'
end as Pricetier
from [dbo].[Brightmart_Products]

--3. Classify each customer as a 'New Customer' if they registered in 2025 or later, or an 'Existing Customer' otherwise. 
--Show the customer name, registration date, and classification. 
--(Hint: CASE WHEN on a date column)
select * from [dbo].[Brightmart_Customers]

select CustomerName,RegistrationDate,
case when RegistrationDate>='2025-01-01' then 'New Customer'
else 'Existing Customer'
end as CustomerClassification
from [dbo].[Brightmart_Customers]

--4. Classify every return as 'High Refund' (above ₹6,000), 'Medium Refund' (₹3,000–₹6,000), 
--or 'Low Refund' (below ₹3,000). Show the return ID, refund amount, and your classification.  
--(Hint: CASE WHEN with 3 branches)
select * from [dbo].[Brightmart_CustomerReturns]

select ReturnID,RefundAmount,
case when RefundAmount >6000 then 'High Refund'
when RefundAmount between 3000 and 6000 then 'Medium Refund'
else 'Low Refund'
end as Classification
from [dbo].[Brightmart_CustomerReturns]

--5. The Region column has inconsistent casing throughout 
--(e.g. 'north', 'NORTH', 'North' are all meant to be the same value). 
--Write a query with a CASE WHEN statement that standardizes every value into exactly one of: North, South, East, West.  
--(Hint: CASE WHEN for standardization)

select * from [dbo].[Brightmart_Customers]

select CustomerName,Region,
case when Region in ('East','EAST','east') then 'East'
when Region in ('West','WEST','west') then 'West'
when Region in ('North','NORTH','north') then 'North'
when Region in ('South','SOUTH','south') then 'South'
end as StandardizationRegion
from [dbo].[Brightmart_Customers]

--6. The Category column has the same casing problem. 
--Standardize it into exactly one of: Electronics, Stationery, Home Decor, Apparel, Grocery.  
--(Hint: CASE WHEN for standardization)
select * from [dbo].[Brightmart_Products]

select ProductName,Category,
case when Category in ('electronics','ELECTRONICS','Electronics') then 'Electronics'
when Category in ('stationery','STATIONERY','Stationery') then 'Stationery'
when Category in ('home decor','HOME DECOR','Home Decor') then 'Home Decor'
when Category in ('APPAREL','apparel','Apparel') then 'Apparel'
when Category in ('GROCERY','grocery','Grocery') then 'Grocery'
end as StandardizationCategory
from [dbo].[Brightmart_Products]

--7. The PaymentMode column contains many different spellings of the same four payment types 
--(for example: Cash/cash/CASH, UPI/upi/Upi/U.P.I, Net Banking/NetBanking/net banking/NEFT, Card/CARD/Credit Card/Debit Card). 
--Write a CASE WHEN statement that standardizes every value into exactly one of: Cash, Card, UPI, Net Banking.  
--(Hint: CASE WHEN with many WHEN branches)

select OrderID,CustomerID,PaymentMode,
case when PaymentMode in ('upi','UPI','Upi','U.P.I') then 'UPI'
when PaymentMode in ('Credit Card','Debit Card','CARD','Card') then 'Card'
when PaymentMode in ('Net Banking','NetBanking','net banking','NEFT') then 'Net Banking'
when PaymentMode in ('Cash','cash','CASH') then 'Cash'
end as standardizedPaymentMode
from [dbo].[Brightmart_OverallSales]

select * from [dbo].[Brightmart_OverallSales]

--8. The OrderStatus column has the same issue (Completed/completed/Compeleted, Cancelled/cancelled/CANCELLED, 
--Returned/returned/Retuned, Pending/pending). Standardize it into exactly one of: Completed, Cancelled, Returned, Pending. 
--(Hint: CASE WHEN with many WHEN branches

select OrderID,OrderStatus,
case when OrderStatus in ('Completed','COMPLETED','Compeleted') then 'Completed'
when OrderStatus in ('cancelled','Cancelled','CANCELLED') then 'Cancelled'
when OrderStatus in ('Returned','returned','RETURNED') then 'Returned'
 WHEN OrderStatus IN ('Pending','pending') then 'Pending'
end as standardizedOrderStatus
from [dbo].[Brightmart_OverallSales]

--9. Using the same region-standardizing logic from Question 5, 
--count how many customers fall into each of the 4 clean regions. 
--(Nest your CASE WHEN statement directly inside the GROUP BY clause, exactly as shown in class.)  
--(Hint: CASE WHEN nested inside GROUP BY)

select 
case when Region in ('East','EAST','east') then 'East'
when Region in ('West','WEST','west') then 'West'
when Region in ('North','NORTH','north') then 'North'
when Region in ('South','SOUTH','south') then 'South'
end as StandardizationRegion,
count(*) as CustomerCount
from [dbo].[Brightmart_Customers]
group by 
case 
when Region in ('East','EAST','east') then 'East'
when Region in ('West','WEST','west') then 'West'
when Region in ('North','NORTH','north') then 'North'
when Region in ('South','SOUTH','south') then 'South'
end

--10. Using the same payment-mode-standardizing logic from Question 7,
--count how many orders used each of the 4 clean payment modes.
--(Hint: CASE WHEN nested inside GROUP BY)
select 
case when PaymentMode in ('upi','UPI','Upi','U.P.I') then 'UPI'
when PaymentMode in ('Credit Card','Debit Card','CARD','Card') then 'Card'
when PaymentMode in ('Net Banking','NetBanking','net banking','NEFT') then 'Net Banking'
when PaymentMode in ('Cash','cash','CASH') then 'Cash'
end as standardizedPaymentMode,
count(*) as OrdersCount
from [dbo].[Brightmart_OverallSales]
group by
case when PaymentMode in ('upi','UPI','Upi','U.P.I') then 'UPI'
when PaymentMode in ('Credit Card','Debit Card','CARD','Card') then 'Card'
when PaymentMode in ('Net Banking','NetBanking','net banking','NEFT') then 'Net Banking'
when PaymentMode in ('Cash','cash','CASH') then 'Cash'
end
--11. Without using GROUP BY at all, 
--write a single query that returns two numbers side by side in one row: 
--the count of products priced above ₹2,000 ('Expensive'), 
--and the count of products priced ₹2,000 or below ('Affordable'). 
--(Hint: nest a CASE WHEN inside a SUM(), the way the AI Copilot Tip in class suggested.) 
--(Hint: CASE WHEN nested inside SUM())

SELECT
    SUM(CASE 
     WHEN UnitPrice > 2000 THEN 1  ELSE 0 
        END) AS Expensive,
    SUM(CASE WHEN UnitPrice <= 2000 THEN 1 
     ELSE 0 
        END) AS Affordable
FROM [dbo].[Brightmart_Products];

--12. Classify every order's discount into a band: 'No Discount' (exactly 0%), 
--'Low' (1%–15%), or 'High' (16% or more).
--Then, using HAVING, show only the bands that contain more than 1,000 orders.  
--(Hint: CASE + GROUP BY + HAVING)

select * from [dbo].[Brightmart_OverallSales]

select 
case when DiscountPercent=0 then 'No discount'
when DiscountPercent between 1 and 15 then 'Low'
when DiscountPercent >=16 then 'High'
end as classifydiscount,
count(*) as Orderscount
from [dbo].[Brightmart_OverallSales] 
group by 
case when DiscountPercent=0 then 'No discount'
when DiscountPercent between 1 and 15 then 'Low'
when DiscountPercent >=16 then 'High'
end 
having count(*)>1000


select Distinct OrderStatus from [dbo].[Brightmart_OverallSales]