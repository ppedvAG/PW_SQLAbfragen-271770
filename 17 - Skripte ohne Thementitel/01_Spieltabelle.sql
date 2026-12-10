
SELECT Customers.CustomerID, Customers.CompanyName, Customers.ContactName, Customers.ContactTitle, Customers.City, Customers.Country, Orders.EmployeeID, Orders.OrderDate, Orders.Freight, Orders.ShipCity, Orders.ShipCountry, [Order Details].ProductID, 
             [Order Details].OrderID, [Order Details].Quantity, [Order Details].UnitPrice, Employees.LastName, Employees.FirstName, Products.ProductName, Products.UnitsInStock
INTO KU
FROM   Customers INNER JOIN
             Orders ON Customers.CustomerID = Orders.CustomerID INNER JOIN
             [Order Details] ON Orders.OrderID = [Order Details].OrderID INNER JOIN
             Products ON [Order Details].ProductID = Products.ProductID INNER JOIN
             Employees ON Orders.EmployeeID = Employees.EmployeeID


insert into ku
select * from ku
go 9 ---> 1,1 Mio DS


alter table ku add id int identity

