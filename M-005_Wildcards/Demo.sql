-- ============================================================
-- Modul M-005 | LIKE und Wildcards
-- Trainer-Demos | Microsoft SQL Server / T-SQL
-- Voraussetzung: Beispieldatenbank Northwind (dbo-Schema)
-- Ausführung: SQL Server Management Studio (SSMS)
-- Hinweis: Abschnitte einzeln markieren und ausführen.
-- ============================================================
--
-- Lernziele dieses Moduls:
--   * Mit Prozentzeichen nach beliebig vielen Zeichen suchen
--   * Mit Unterstrich genau ein Zeichen abbilden
--   * Zeichenklassen und Bereiche gezielt einsetzen
--
-- Trainerhinweis: Jeden Abschnitt einzeln markieren, zunächst
-- das erwartete Ergebnis besprechen und erst danach ausführen.
-- ============================================================
USE Northwind;
GO

-- ------------------------------------------------------------
-- Demo 1: Präfixsuche
-- Ziel und Ablauf:
-- Das Prozentzeichen steht in LIKE für null bis beliebig viele Zeichen.
-- Erwartetes Ergebnis:
-- Gefunden werden Firmennamen, die mit A beginnen.
-- Typischer Stolperstein:
-- Ob Groß- und Kleinschreibung unterschieden wird, hängt von der Collation ab.
-- Lernpunkt: % steht für beliebig viele Zeichen.
SELECT
    CompanyName
FROM dbo.Customers
WHERE CompanyName LIKE 'A%';
GO

-- ------------------------------------------------------------
-- Demo 2: Ein Zeichen
-- Ziel und Ablauf:
-- Jeder Unterstrich steht für genau ein Zeichen.
-- Erwartetes Ergebnis:
-- A gefolgt von vier Unterstrichen beschreibt fünfstellige Kundencodes mit A am Anfang.
-- Typischer Stolperstein:
-- Ein literaler Unterstrich muss maskiert oder als [_] geschrieben werden.
-- Lernpunkt: _ steht für genau ein Zeichen.
SELECT
    CustomerID
FROM dbo.Customers
WHERE CustomerID LIKE 'A____';
GO

-- ------------------------------------------------------------
-- Demo 3: Zeichenbereich
-- Ziel und Ablauf:
-- [A-C] erlaubt an der ersten Position A, B oder C.
-- Erwartetes Ergebnis:
-- Die übrigen Zeichen werden durch Prozent freigegeben.
-- Typischer Stolperstein:
-- Zeichenklassen sind SQL-Server-spezifisch und nicht in jedem DBMS gleich.
-- Lernpunkt: Klammern definieren eine Zeichenklasse.
SELECT
    CompanyName
FROM dbo.Customers
WHERE CompanyName LIKE '[A-C]%';
GO

-- ------------------------------------------------------------
-- Weitere Beispiele: Muster, Sonderzeichen und Zeichenklassen
-- ------------------------------------------------------------
-- IN vergleicht auf Gleichheit; die Prozentzeichen sind hier wörtlich.
SELECT *
FROM customers
WHERE country IN ('U%', 'I%', 'G%');

-- LIKE interpretiert die Prozentzeichen als Platzhalter.
SELECT *
FROM customers
WHERE country LIKE 'U%'
    OR COUNTRY LIKE 'I%'
    OR Country LIKE 'G%';

-- Ein einzelnes Prozentzeichen findet alle nicht-NULL-Namen; es sucht
-- nicht nach einem tatsächlich im Firmennamen vorhandenen Prozentzeichen.
SELECT *
FROM customers
WHERE companyname LIKE '%';

-- [%] steht für ein literales Prozentzeichen, die äußeren % für Text.
SELECT *
FROM customers
WHERE companyname LIKE '%[%]%';

-- Ein einfaches Hochkomma in einer Zeichenfolge wird verdoppelt.
SELECT *
FROM customers
WHERE companyname LIKE '%''%';

-- Die Zeichenklasse [uig] fasst die drei Alternativen zusammen.
-- Die Wirkung auf Groß-/Kleinschreibung hängt von der Collation ab.
SELECT *
FROM customers
WHERE country LIKE 'U%'
    OR COUNTRY LIKE 'I%'
    OR Country LIKE 'G%';

SELECT *
FROM customers
WHERE country LIKE '[uig]%'
ORDER BY 1;

-- Zwei Unterstriche stehen für genau zwei Zeichen nach dem A.
SELECT *
FROM customers
WHERE companyname LIKE '%A__';

-- Die folgenden PIN- und Namensbeispiele setzen eigene Tabellen voraus;
-- sie gehören nicht zur Northwind-Standarddatenbank.
-- Ein numerischer Vergleich kann eine führende Null wie in 0001 nicht
-- erhalten. Die Musterprüfung setzt eine als Text gespeicherte PIN voraus.
SELECT *
FROM kunde
WHERE PIN >= 1000 AND PIN <= 9999;

-- NOT LIKE findet Werte, die nicht aus genau vier Ziffern bestehen;
-- NULL muss bei Bedarf zusätzlich mit IS NULL geprüft werden.
SELECT *
FROM kunde
WHERE PIN NOT LIKE '[0-9][0-9][0-9][0-9]';

SELECT *
FROM kunden
WHERE famname LIKE 'Meyr';

-- SOUNDEX erzeugt einen phonetischen Code, keine eindeutige Identität.
SELECT SOUNDEX('Meier'), SOUNDEX('Maier'), SOUNDEX('Mayr');

-- Das ursprüngliche Muster sucht nach einem Anfang aus den Bereichen
-- a-d oder s-u, y/z im weiteren Namen, n an drittletzter Stelle und
-- einem Endzeichen aus klmo. In einer Zeichenklasse ist | selbst ein
-- erlaubtes Zeichen und kein ODER-Operator; das Muster bleibt zum
-- Vergleich unverändert.
SELECT *
FROM customers
WHERE companyname LIKE '[a-d|s-u]%[yz]%n_[klmo]';

-- Zwei LIKE-Bedingungen können andere Treffer ergeben, weil ihre
-- Teilmuster unabhängig voneinander erfüllt werden dürfen.
SELECT *
FROM customers
WHERE companyname LIKE '[a-d|s-u]%'
    AND companyname LIKE '%[yz]%n_[klmo]';
