-- ============================================================
-- Modul M-007 | INNER, OUTER, CROSS und SELF JOIN
-- Trainer-Demos | Microsoft SQL Server / T-SQL
-- Voraussetzung: Beispieldatenbank Northwind (dbo-Schema)
-- Ausführung: SQL Server Management Studio (SSMS)
-- Hinweis: Abschnitte einzeln markieren und ausführen.
-- ============================================================
--
-- Lernziele dieses Moduls:
--   * Tabellen über Primär- und Fremdschlüssel verbinden
--   * INNER JOIN und LEFT JOIN fachlich unterscheiden
--   * Hierarchien mit einem SELF JOIN darstellen
--
-- Trainerhinweis: Jeden Abschnitt einzeln markieren, zunächst
-- das erwartete Ergebnis besprechen und erst danach ausführen.
-- ============================================================
USE Northwind;
GO

-- ------------------------------------------------------------
-- Demo 1: INNER JOIN
-- Ziel und Ablauf:
-- Orders.CustomerID verweist auf Customers.CustomerID.
-- Erwartetes Ergebnis:
-- Ein INNER JOIN liefert nur Bestellungen mit passendem Kunden.
-- Typischer Stolperstein:
-- Fehlt die ON-Bedingung, entsteht ein kartesisches Produkt.
-- Lernpunkt: Nur übereinstimmende Schlüssel werden verbunden.
SELECT TOP (10)
    o.OrderID,
    c.CompanyName
FROM dbo.Orders AS o
INNER JOIN dbo.Customers AS c
    ON c.CustomerID = o.CustomerID
ORDER BY o.OrderID;
GO

-- ------------------------------------------------------------
-- Demo 2: LEFT JOIN
-- Ziel und Ablauf:
-- Der LEFT JOIN behält jeden Kunden; fehlende Bestellungen erscheinen als NULL.
-- Erwartetes Ergebnis:
-- COUNT(o.OrderID) zählt nur vorhandene Bestellungen und ergibt bei fehlenden Treffern 0.
-- Typischer Stolperstein:
-- COUNT(*) würde beim LEFT JOIN auch die erhaltene Kundenzeile zählen.
-- Lernpunkt: LEFT JOIN behält auch Kunden ohne Bestellung.
SELECT
    c.CustomerID,
    COUNT(o.OrderID) AS Bestellungen
FROM dbo.Customers AS c
LEFT JOIN dbo.Orders AS o
    ON o.CustomerID = c.CustomerID
GROUP BY c.CustomerID;
GO

-- ------------------------------------------------------------
-- Demo 3: SELF JOIN
-- Ziel und Ablauf:
-- Die Employees-Tabelle erhält zwei Aliase: e für Mitarbeiter und v für Vorgesetzte.
-- Erwartetes Ergebnis:
-- Auch Mitarbeiter ohne Vorgesetzten bleiben durch LEFT JOIN sichtbar.
-- Typischer Stolperstein:
-- SELF JOIN ist kein eigener JOIN-Typ, sondern dieselbe Tabelle mit verschiedenen Rollen.
-- Lernpunkt: Eine Tabelle wird mit sich selbst verbunden.
SELECT
    e.LastName AS Mitarbeiter,
    v.LastName AS Vorgesetzter
FROM dbo.Employees AS e
LEFT JOIN dbo.Employees AS v
    ON e.ReportsTo = v.EmployeeID;
GO
-- ------------------------------------------------------------
-- Weitere Beispiele: Verknüpfungen und fehlende Treffer
-- ------------------------------------------------------------
-- INNER JOIN behält passende Zeilen beider Seiten. LEFT beziehungsweise
-- RIGHT JOIN erhält zusätzlich alle Zeilen der jeweiligen Außenseite.
-- FULL OUTER JOIN erhält beide Außenseiten; CROSS JOIN bildet alle Paare.
-- Ein SELF JOIN verwendet dieselbe Tabelle in verschiedenen Rollen.
--
-- Schematisches Beispiel, keine ausführbare Abfrage:
-- SELECT * FROM Tabelle AS t1 INNER JOIN Tabelle AS t2 ON t1.sp = t2.sp;

SELECT
    c.customerid,
    c.companyname,
    o.*
FROM customers c
INNER JOIN orders o
    ON c.customerid = o.customerid
ORDER BY c.customerid;

-- Eine Bestellung wird über EmployeeID dem zuständigen Mitarbeiter
-- zugeordnet. Die Zeilenzahl hängt vom Datenbestand und den Schlüsseln ab.
SELECT
    e.LastName,
    e.FirstName,
    o.OrderDate,
    o.freight,
    o.orderid
FROM Orders o
INNER JOIN Employees e
    ON o.EmployeeID = e.EmployeeID;

SELECT *
FROM [Order Details];

-- Der Positionsbetrag ist hier Preis mal Menge, ohne Rabatt.
SELECT
    od.OrderID,
    od.UnitPrice,
    od.Quantity,
    p.ProductName,
    (od.UnitPrice * od.Quantity) AS Possumme
FROM [Order Details] OD
INNER JOIN Products P
    ON P.ProductID = OD.ProductID;

-- Der Pfad Customers -> Orders -> Order Details -> Products verbindet
-- Kunden mit gekauften Produkten über die jeweiligen Schlüssel.
SELECT
    c.CompanyName,
    p.ProductName
FROM Customers c
INNER JOIN orders o
    ON c.customerid = o.customerid
INNER JOIN [Order Details] od
    ON od.OrderID = o.orderid
INNER JOIN products p
    ON p.ProductID = od.ProductID
ORDER BY c.CompanyName, p.ProductName;

-- Der zusätzliche JOIN ergänzt den für die Bestellung zuständigen Namen.
SELECT
    c.CompanyName,
    p.ProductName,
    e.lastname
FROM Customers c
INNER JOIN orders o
    ON c.customerid = o.customerid
INNER JOIN [Order Details] od
    ON od.OrderID = o.orderid
INNER JOIN products p
    ON p.ProductID = od.ProductID
INNER JOIN Employees e
    ON e.EmployeeID = o.EmployeeID
ORDER BY c.CompanyName, p.ProductName;

-- LEFT und RIGHT JOIN können dieselbe Außenseite erhalten, wenn die
-- Reihenfolge der Tabellen vertauscht wird. Fehlende Treffer ergeben NULL.
-- IS NULL statt = NULL findet Kunden ohne zugeordnete Bestellung.
SELECT *
FROM customers c
LEFT JOIN orders o
    ON c.customerid = o.customerid
WHERE o.orderid IS NULL;

SELECT
    c.*,
    o.*
FROM orders o
RIGHT JOIN customers c
    ON c.customerid = o.customerid
WHERE o.orderid IS NULL;

-- Fehlende Kunden zu Bestellungen sollten bei intaktem Fremdschlüssel
-- nicht vorkommen; die Prüfung zeigt dennoch mögliche Datenprobleme.
SELECT
    o.customerid,
    c.CustomerID
FROM orders o
LEFT JOIN customers c
    ON c.CustomerID = o.CustomerID
WHERE c.CustomerID IS NULL;

-- CROSS JOIN erzeugt das kartesische Produkt. Seine Größe ist das
-- Produkt der Tabellenzeilen und kann bei großen Tabellen sehr hoch sein.
SELECT *
FROM customers CROSS JOIN orders;

SELECT 92 * 830;

SELECT * FROM customers;
SELECT * FROM employees;

-- Kunden und Mitarbeiter mit derselben Stadt.
SELECT
    c.CompanyName,
    c.city,
    e.lastname,
    e.city
FROM customers c
INNER JOIN employees e
    ON c.city = e.city;

-- Kundenstädte ohne passenden Mitarbeiter; die Ausgabe ist pro Kunde,
-- nicht notwendigerweise eine Liste eindeutiger Städte.
SELECT
    c.CompanyName,
    c.city,
    e.lastname,
    e.city
FROM customers c
LEFT JOIN employees e
    ON c.city = e.city
WHERE e.city IS NULL;

-- Mögliche Vertretungen am selben Ort: Der Nachnamensvergleich schließt
-- Selbstzuordnungen aus, aber auch verschiedene Personen gleichen Namens.
SELECT
    e1.lastname,
    e1.city,
    e2.lastname,
    e2.city
FROM employees e1
INNER JOIN employees e2
    ON e1.city = e2.city
WHERE e1.lastname <> e2.lastname
ORDER BY e1.city;



















