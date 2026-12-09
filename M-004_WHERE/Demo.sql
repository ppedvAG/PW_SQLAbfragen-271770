-- ============================================================
-- Modul M-004 | WHERE und Filterbedingungen
-- Trainer-Demos | Microsoft SQL Server / T-SQL
-- Voraussetzung: Beispieldatenbank Northwind (dbo-Schema)
-- Ausführung: SQL Server Management Studio (SSMS)
-- Hinweis: Abschnitte einzeln markieren und ausführen.
-- ============================================================
--
-- Lernziele dieses Moduls:
--   * Vergleichsoperatoren und logische Bedingungen einsetzen
--   * Bereiche und Wertelisten filtern
--   * NULL korrekt mit IS NULL beziehungsweise IS NOT NULL behandeln
--
-- Trainerhinweis: Jeden Abschnitt einzeln markieren, zunächst
-- das erwartete Ergebnis besprechen und erst danach ausführen.
-- ============================================================
USE Northwind;
GO

-- ------------------------------------------------------------
-- Demo 1: Vergleich
-- Ziel und Ablauf:
-- Die Zeichenfolge Germany steht in einfachen Hochkommas; numerische Werte benötigen keine.
-- Erwartetes Ergebnis:
-- Es erscheinen nur Kunden mit exakt diesem Länderwert.
-- Typischer Stolperstein:
-- NULL kann nie mit = NULL geprüft werden.
-- Lernpunkt: Zeichenfolgen in einfachen Hochkommas.
SELECT
    CompanyName,
    City
FROM dbo.Customers
WHERE Country = 'Germany';
GO

-- ------------------------------------------------------------
-- Demo 2: Bereich
-- Ziel und Ablauf:
-- BETWEEN ist einschließlich Unter- und Obergrenze.
-- Erwartetes Ergebnis:
-- Produkte mit Preisen von 10 bis einschließlich 30 werden aufsteigend ausgegeben.
-- Typischer Stolperstein:
-- Für halboffene Zeiträume sind >= Start und < Folgetag meist sicherer.
-- Lernpunkt: BETWEEN schließt beide Grenzen ein.
SELECT
    ProductName,
    UnitPrice
FROM dbo.Products
WHERE UnitPrice BETWEEN 10 AND 30
ORDER BY UnitPrice;
GO

-- ------------------------------------------------------------
-- Demo 3: NULL und IN
-- Ziel und Ablauf:
-- IS NULL findet fehlende Versanddaten; IN fasst mehrere Gleichheitsvergleiche zusammen.
-- Erwartetes Ergebnis:
-- Die beiden SELECT-Anweisungen liefern voneinander unabhängige Ergebnismengen.
-- Typischer Stolperstein:
-- NOT IN und NULL können überraschende Ergebnisse erzeugen.
-- Lernpunkt: NULL wird mit IS NULL geprüft.
SELECT
    OrderID,
    ShippedDate
FROM dbo.Orders
WHERE ShippedDate IS NULL;

SELECT
    CompanyName
FROM dbo.Customers
WHERE Country IN ('Germany', 'France');
GO


-- ------------------------------------------------------------
-- Weitere Beispiele: Vergleiche und logische Verknüpfungen
-- ------------------------------------------------------------
-- WHERE filtert Zeilen vor der Ausgabe; geeignete Indizes können die
-- Suche beschleunigen. Der tatsächliche Ausführungsplan zeigt den Zugriff.
-- Vergleichsoperatoren: =, <, >, >=, <=, <> und !=.
-- BETWEEN und IN vergleichen Werte; LIKE interpretiert zusätzlich Muster.
-- Das Prozentzeichen steht bei LIKE für null oder mehr Zeichen.

SELECT *
FROM orders
WHERE freight < 10;
-- Optional: ORDER BY freight DESC ergänzt eine absteigende Sortierung.

-- >= schließt 500 ein; != schließt NULL-Werte nicht ein.
SELECT *
FROM orders
WHERE freight >= 500;

SELECT *
FROM orders
WHERE freight != 500;

SELECT *
FROM customers;

-- Präfix, Suffix und Kombination von Anfang, Zwischenzeichen und Ende.
-- Die Collation bestimmt, ob Groß- und Kleinschreibung unterschieden wird.
SELECT *
FROM customers
WHERE companyname LIKE 'A%';

SELECT *
FROM customers
WHERE CompanyName LIKE '%y';

SELECT *
FROM customers
WHERE CompanyName LIKE 'B%L';

SELECT *
FROM customers
WHERE CompanyName LIKE 'C%y%e';

-- Falsch: Nach AND muss die Spalte erneut angegeben werden.
-- SELECT * FROM orders WHERE freight >= 10 AND <= 100;
-- Die folgenden beiden Bedingungen schließen beide Grenzen ein.
SELECT *
FROM orders
WHERE freight >= 10 AND freight <= 100;

SELECT *
FROM orders
WHERE freight BETWEEN 10 AND 100;

-- Zeichenvergleiche hängen von der Collation ab.
SELECT *
FROM customers
WHERE customerid < 'D';

-- Dieses historische Datumsformat hängt von Sprache und DATEFORMAT ab.
-- Für eigene Abfragen empfiehlt sich ein eindeutig angegebenes Datum.
SELECT *
FROM orders
WHERE orderdate < '1.1.1998'
ORDER BY orderdate DESC;

SELECT *
FROM customers
WHERE country = 'UK' OR country = 'USA';

-- Beide Bedingungen müssen erfüllt sein.
SELECT *
FROM orders
WHERE freight < 100 AND customerid LIKE 'A%';

-- Die Klammer fasst die Alternativen zusammen: Fracht unter 50 und
-- entweder ein U in der Kunden-ID oder Versand nach UK.
SELECT *
FROM orders
WHERE freight < 50
    AND (Customerid LIKE '%U%' OR SHIPCOUNTRY = 'UK');

-- Ohne Klammern bindet AND stärker als OR: Alle UK-Bestellungen
-- erscheinen unabhängig von Frachtkosten und Kunden-ID.
SELECT *
FROM orders
WHERE SHIPCOUNTRY = 'UK'
    OR freight < 50 AND Customerid LIKE '%U%';

-- Eine Werteliste mit IN ist hier gleichbedeutend mit den OR-Vergleichen.
SELECT *
FROM customers
WHERE country = 'UK'
    OR country = 'USA'
    OR COUNTRY = 'Italy'
    OR Country = 'Germany';

SELECT *
FROM customers
WHERE country IN ('UK', 'USA', 'Italy', 'Germany');

-- Objektname mit Leerzeichen: eckige Klammern begrenzen den Bezeichner.
SELECT *
FROM [dbo].[Summary of Sales by Quarter];





