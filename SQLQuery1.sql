create table #employees(emp_id int,first_name varchar(20),last_name varchar(20),joining_date date);

INSERT INTO [dbo].[employees]
VALUES (105, 'joseph', 'narisetti', '2024-02-29'),
(102, 'raghu','var', '2021-01-30'),
(103, 'joe', 'nithin', '2021-01-29'),
(104, 'eph', 'kit', '2025-02-29');

INSERT INTO #employees
VALUES (105, 'joseph', 'narisetti', '2024-02-29'),
(102, 'raghu','var', '2021-01-30'),
(103, 'joe', 'nithin', '2021-01-29'),
(104, 'eph', 'kit', '2025-02-26')

select * from #employees

update #employees set joining_date = '2025-05-19' where emp_id =105;
 
 delete from #employees where emp_id =105;

 select top 1 * from #employees


 select emp_id,first_name from #employees


 update #employees set first_name = 'bathu' where emp_id=102
 select * from #employees
