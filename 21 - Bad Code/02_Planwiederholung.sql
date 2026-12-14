--Cached Plans
dbcc freeproccache
ALTER DATABASE SCOPED CONFIGURATION CLEAR PROCEDURE_CACHE;



SELECT
	st.text, 
	qp.query_plan, 
	qs.*
From sys.dm_exec_query_stats qs
CROSS APPLY sys.dm_exec_sql_text(qs.sql_handle) st
CROSS APPLY sys.dm_exec_query_plan(qs.plan_handle) qp
WHERE  text like '%cust%'

--Planwiederholungen
--Pläne sollten wiederverwendbar sein
--guggste




use northwind

select * from orders inner join customers ON orders.CustomerID=Customers.CustomerID where orderid = 10



dbcc freeproccache;
GO

select * from orders where customerID='HANAR'
go

select * from Orders where CustomerID='HANAR'
go
select * from Orders 
	where   CustomerID='HANAR'
go



select usecounts, cacheobjtype,[TEXT] from
	sys.dm_exec_cached_plans P
		CROSS APPLY sys.dm_exec_sql_text(plan_handle)
	where cacheobjtype ='Compiled PLan'
		AND [TEXT] not like '%dm_exec_cached_plans%'

dbcc freeproccache

select firstname, lastname, title from Employees
	where EmployeeID = 6
go
select firstname, lastname, title from Employees
	where EmployeeID = 300

select firstname, lastname, title from Employees
	where EmployeeID = 70000


select usecounts, cacheobjtype,[TEXT] from
	sys.dm_exec_cached_plans P
		CROSS APPLY sys.dm_exec_sql_text(plan_handle)
	where cacheobjtype ='Compiled PLan'
		AND [TEXT] not like '%dm_exec_cached_plans%'

 --wurde parametrisiert
 --bei komplexeren Staments keine autoparametriesierung mehr
select * from customers c inner join  orders o on c.customerid = o.customerid 
where orderid = 10251