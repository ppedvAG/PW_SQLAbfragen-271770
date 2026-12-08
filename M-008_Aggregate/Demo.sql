-- ============================================================
-- Modul M-008 | Aggregatfunktionen, GROUP BY, HAVING
-- Trainer-Demos | Microsoft SQL Server / T-SQL
-- Voraussetzung: Beispieldatenbank Northwind (dbo-Schema)
-- Ausführung: SQL Server Management Studio (SSMS)
-- Hinweis: Abschnitte einzeln markieren und ausführen.
-- ============================================================
--
-- Lernziele dieses Moduls:
--   * Kennzahlen mit Aggregatfunktionen berechnen
--   * Zeilen mit GROUP BY zu Gruppen zusammenfassen
--   * Gruppenergebnisse mit HAVING filtern
--
-- Trainerhinweis: Jeden Abschnitt einzeln markieren, zunächst
-- das erwartete Ergebnis besprechen und erst danach ausführen.
-- ============================================================
USE Northwind;
GO

-- ------------------------------------------------------------
-- Demo 1: Gesamtkennzahlen
-- Ziel und Ablauf:
-- Ohne GROUP BY verdichten Aggregatfunktionen alle ausgewählten Zeilen zu einer Ergebniszeile.
-- Erwartetes Ergebnis:
-- COUNT, MIN, MAX und AVG liefern eine kompakte Produktübersicht.
-- Typischer Stolperstein:
-- AVG ignoriert NULL-Werte; das kann den Nenner verändern.
-- Lernpunkt: Aggregatfunktionen fassen Zeilen zusammen.
SELECT
    COUNT(*) AS Produkte,
    MIN(UnitPrice) AS Minimum,
    MAX(UnitPrice) AS Maximum,
    AVG(UnitPrice) AS Durchschnitt
FROM dbo.Products;
GO

-- ------------------------------------------------------------
-- Demo 2: Gruppieren
-- Ziel und Ablauf:
-- GROUP BY erzeugt je CategoryID eine Gruppe.
-- Erwartetes Ergebnis:
-- COUNT(*) liefert die Zahl der Produkte je Kategorie.
-- Typischer Stolperstein:
-- Jede nicht aggregierte SELECT-Spalte muss in GROUP BY stehen.
-- Lernpunkt: Eine Zeile pro Gruppe.
SELECT
    CategoryID,
    COUNT(*) AS Anzahl
FROM dbo.Products
GROUP BY CategoryID
ORDER BY CategoryID;
GO

-- ------------------------------------------------------------
-- Demo 3: HAVING
-- Ziel und Ablauf:
-- WHERE filtert Zeilen vor dem Gruppieren; HAVING filtert die fertigen Gruppen.
-- Erwartetes Ergebnis:
-- Nur Kunden mit mindestens zehn Bestellungen bleiben übrig.
-- Typischer Stolperstein:
-- Aggregatbedingungen gehören in HAVING, nicht in WHERE.
-- Lernpunkt: HAVING filtert Gruppen.
SELECT
    CustomerID,
    COUNT(*) AS Bestellungen
FROM dbo.Orders
GROUP BY CustomerID
HAVING COUNT(*) >= 10
ORDER BY Bestellungen DESC;
GO


-- ------------------------------------------------------------
-- Weitere Beispiele: Zählen, Gruppieren und Umsatz
-- ------------------------------------------------------------
-- COUNT(*) zählt Zeilen; COUNT(Spalte) ignoriert NULL-Werte.
SELECT
    SUM(freight) AS Summe,
    AVG(freight),
    COUNT(*),
    MAX(freight),
    MIN(freight)
FROM orders;

SELECT COUNT(customerid) FROM customers;
SELECT COUNT(region) FROM customers;
SELECT COUNT(*) FROM customers;

-- Eine Gruppe pro Land beziehungsweise pro Stadt in den USA.
SELECT country, COUNT(*)
FROM customers
GROUP BY country;

SELECT city AS Stadt, COUNT(*)
FROM customers
WHERE country = 'USA'
GROUP BY city;

-- Mehrere Gruppierungsspalten bilden eine Gruppe pro Wertekombination.
SELECT country, city, COUNT(*)
FROM customers
GROUP BY country, city
ORDER BY country, city;

SELECT employeeid, AVG(freight)
FROM orders
GROUP BY employeeid;

-- Die Join-Kette liefert eine Zeile pro Bestellposition. Die berechneten
-- Beträge berücksichtigen weder Rabatte noch Fracht; nach CompanyName
-- gruppierte gleichnamige Kunden würden zusammengefasst.
SELECT Companyname, Unitprice, quantity, o.orderid
FROM customers c
INNER JOIN orders o
    ON c.CustomerID = o.CustomerID
INNER JOIN [Order Details] od
    ON od.OrderID = o.OrderID;

SELECT Companyname, SUM(Unitprice * quantity)
FROM customers c
INNER JOIN orders o
    ON c.CustomerID = o.CustomerID
INNER JOIN [Order Details] od
    ON od.OrderID = o.OrderID
GROUP BY Companyname;

-- TOP 1 liefert bei Gleichstand nur eine der betreffenden Gruppen.
SELECT TOP 1 Companyname, SUM(Unitprice * quantity)
FROM customers c
INNER JOIN orders o
    ON c.CustomerID = o.CustomerID
INNER JOIN [Order Details] od
    ON od.OrderID = o.OrderID
GROUP BY Companyname
ORDER BY 2 DESC;

-- MAX zeigt den größten einzelnen Positionsbetrag statt der Gesamtsumme.
SELECT Companyname, MAX(Unitprice * quantity)
FROM customers c
INNER JOIN orders o
    ON c.CustomerID = o.CustomerID
INNER JOIN [Order Details] od
    ON od.OrderID = o.OrderID
GROUP BY Companyname
ORDER BY 1;

-- LIKE findet alle Produktnamen, die Chai enthalten; die Berechnung
-- summiert Positionsbeträge ohne Berücksichtigung des Rabatts.
SELECT SUM(od.Quantity * od.UnitPrice)
FROM products p
INNER JOIN [Order Details] od
    ON od.ProductID = p.ProductID
WHERE p.ProductName LIKE '%Chai%';

-- Alternative nur, wenn die benutzerdefinierte View vverkauf existiert
-- und eine vergleichbare Positionssumme enthält.
SELECT SUM(possumme)
FROM vverkauf
WHERE productname LIKE '%Chai%';

-- Falsch: WHERE wird vor der Gruppierung ausgewertet und kennt den
-- SELECT-Alias Anzahl nicht. Die Aggregatbedingung gehört in HAVING.
-- SELECT city, COUNT(*) AS Anzahl FROM customers
-- WHERE Anzahl > 1 GROUP BY city;

-- Eine Zwischentabelle ist eine Alternative; sie bleibt in dieser Sitzung
-- bestehen und muss vor einer Wiederholung gegebenenfalls entfernt werden.
SELECT city, COUNT(*) AS Anzahl
INTO #t1
FROM customers
GROUP BY city;

SELECT *
FROM #t1
WHERE anzahl > 1;

SELECT city, COUNT(*) AS Anzahl
FROM customers
GROUP BY city
HAVING COUNT(*) > 1;

-- Ein Filter auf den Gruppierungsschlüssel kann bereits in WHERE stehen.
SELECT city, COUNT(*) AS Anzahl
FROM customers
GROUP BY city
HAVING city = 'London';

-- CUBE liefert alle Kombinationen von Zwischensummen; ROLLUP erzeugt
-- hier die Hierarchie Stadt, Land und Gesamtsumme. NULL in diesen
-- Ergebniszeilen kann eine Gesamtsumme oder einen echten NULL-Wert bedeuten.
SELECT country, city, COUNT(*)
FROM customers
GROUP BY country, city WITH CUBE;

SELECT country, city, COUNT(*)
FROM customers
GROUP BY country, city WITH ROLLUP;

