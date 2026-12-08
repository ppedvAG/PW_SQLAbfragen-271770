-- ============================================================
-- Modul M-003 | SELECT, DISTINCT, TOP und Aliase
-- Trainer-Demos | Microsoft SQL Server / T-SQL
-- Voraussetzung: Beispieldatenbank Northwind (dbo-Schema)
-- Ausführung: SQL Server Management Studio (SSMS)
-- Hinweis: Abschnitte einzeln markieren und ausführen.
-- ============================================================
--
-- Lernziele dieses Moduls:
--   * Ausgabespalten gezielt auswählen und benennen
--   * Dubletten mit DISTINCT entfernen
--   * TOP immer mit einer fachlich passenden Sortierung kombinieren
-- Der spätere SELECT-INTO-Abschnitt erstellt eine dauerhafte Tabelle;
-- vor Ausführung den Tabellennamen und die Berechtigungen prüfen.
--
-- Trainerhinweis: Jeden Abschnitt einzeln markieren, zunächst
-- das erwartete Ergebnis besprechen und erst danach ausführen.
-- ============================================================
USE Northwind;
GO

-- ------------------------------------------------------------
-- Demo 1: Spalten und Alias
-- Ziel und Ablauf:
-- Aliase ändern nur die Spaltenüberschrift des Ergebnisses, nicht den Namen in der Tabelle.
-- Erwartetes Ergebnis:
-- Das Ergebnis zeigt Produkt und Preis mit lesbaren deutschen Überschriften.
-- Typischer Stolperstein:
-- Ein Alias darf in derselben SELECT-Liste nicht für einen weiteren Ausdruck verwendet werden.
-- Lernpunkt: Aliase verbessern die Lesbarkeit.
SELECT
    ProductName AS Produkt,
    UnitPrice AS Preis
FROM dbo.Products;
GO

-- ------------------------------------------------------------
-- Demo 2: Eindeutige Werte
-- Ziel und Ablauf:
-- DISTINCT betrachtet die Kombination aller ausgewählten Spalten.
-- Erwartetes Ergebnis:
-- Jedes vorhandene Land erscheint höchstens einmal und wird alphabetisch sortiert.
-- Typischer Stolperstein:
-- Zusätzliche Spalten können scheinbare Dubletten wieder sichtbar machen.
-- Lernpunkt: DISTINCT entfernt Dubletten.
SELECT DISTINCT
    Country
FROM dbo.Customers
ORDER BY Country;
GO

-- ------------------------------------------------------------
-- Demo 3: TOP mit Sortierung
-- Ziel und Ablauf:
-- SQL Server sortiert zuerst absteigend nach Preis und bei Preisgleichheit nach Produktname.
-- Erwartetes Ergebnis:
-- Es erscheinen die fünf teuersten Produkte.
-- Typischer Stolperstein:
-- TOP ohne ORDER BY ist nicht deterministisch.
-- Lernpunkt: Mit ORDER BY wird TOP nachvollziehbar.
SELECT TOP (5)
    ProductName,
    UnitPrice
FROM dbo.Products
ORDER BY
    UnitPrice DESC,
    ProductName;
GO


-- ------------------------------------------------------------
-- Weitere Beispiele: TOP und Mengenoperatoren
-- ------------------------------------------------------------
-- DISTINCT entfernt nur vollständig gleiche Ergebniskombinationen.
-- Eine eindeutige CustomerID verhindert hier bereits doppelte Zeilen.
SELECT DISTINCT city, customerid
FROM customers;

-- TOP benötigt ORDER BY, damit die Auswahl fachlich nachvollziehbar ist.
-- Die tatsächlichen Frachtwerte hängen vom Datenbestand ab.
SELECT TOP 1 freight
FROM orders
ORDER BY freight ASC;

SELECT TOP 1 freight
FROM orders
ORDER BY freight DESC;

SELECT TOP 13 *
FROM orders
ORDER BY freight;

-- PERCENT begrenzt die Ausgabe auf einen Anteil statt einer festen Anzahl.
SELECT TOP 10 PERCENT *
FROM orders
ORDER BY freight;

-- WITH TIES ergänzt alle Zeilen, die beim letzten Sortierwert gleichauf
-- liegen. Dadurch können mehr als 13 Bestellungen ausgegeben werden.
SELECT TOP 13 WITH TIES customerid, freight
FROM orders
ORDER BY freight;

-- UNION ALL behält Duplikate; UNION entfernt doppelte Ergebniszeilen.
-- Anzahl, Reihenfolge und Datentypen der Spalten müssen kompatibel sein.
SELECT city FROM customers
UNION ALL
SELECT city FROM employees;

SELECT 100
UNION
SELECT 200
UNION
SELECT 300
UNION
SELECT 100;

-- SELECT INTO erstellt eine dauerhafte Tabelle in der aktuellen Datenbank.
-- Die Beispiele darunter benötigen sie; bei erneuter Ausführung muss der
-- vorhandene Tabellenname zuvor geprüft werden. 'Ausstria' ist der
-- ursprüngliche Suchwert und entspricht nicht dem Ländernamen 'Austria'.
SELECT customerid, companyname, city, country
INTO CustomersEU
FROM customers
WHERE country IN ('Italy', 'Ausstria', 'Germany', 'France');

SELECT customerid, companyname, city, country FROM customers
UNION
SELECT customerid, companyname, city, country FROM customersEU;

SELECT customerid, companyname, country FROM customers
UNION ALL
SELECT customerid, companyname, country FROM customersEU;

-- INTERSECT liefert gemeinsame, EXCEPT nur links vorhandene Kombinationen.
-- Beide Operatoren entfernen doppelte Ergebniszeilen.
SELECT customerid, companyname, city, country FROM customers
INTERSECT
SELECT customerid, companyname, city, country FROM customersEU;

SELECT city FROM customers
INTERSECT
SELECT city FROM customersEU;

SELECT customerid, companyname, city, country FROM customersEU
EXCEPT
SELECT customerid, companyname, city, country FROM customers;

SELECT customerid, companyname, city, country FROM customers
EXCEPT
SELECT customerid, companyname, city, country FROM customersEU;
