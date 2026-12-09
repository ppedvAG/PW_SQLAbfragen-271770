-- ============================================================
-- M-007 | JOINs
-- Überlege für jede Verbindung, welche Tabelle erhalten bleiben soll
-- und über welche Schlüssel die Zeilen zusammengehören.
-- Prüfe insbesondere Kunden ohne Bestellung; Loesungen.sql zeigt Beispiele.
-- ============================================================
USE Northwind;
GO

-- Aufgabe 1: Zeige Bestellnummer und Kundenname.
-- Tipp: Verbinde Orders mit Customers.
-- CustomerID ist die Verbindung; eine Bestellung liefert den zugehörigen Namen.

-- Aufgabe 2: Zeige Produkte mit Kategoriename.
-- Tipp: Products und Categories.
-- Verbinde die Tabellen über CategoryID und gib beide Bezeichnungen aus.

-- Aufgabe 3: Zeige alle Kunden
-- mit der Anzahl ihrer Bestellungen.
-- Tipp: LEFT JOIN und COUNT.
-- Auch Kunden ohne Bestellung sollen mit Anzahl 0 im Ergebnis stehen.

-- Aufgabe 4: Zeige Mitarbeiter
-- und ihre Vorgesetzten.
-- Tipp: SELF JOIN.
-- Verwende zwei Aliase für Employees und berücksichtige fehlende Vorgesetzte.

-- Aufgabe 5: Zeige Bestellpositionen
-- mit Produktnamen.
-- Tipp: [Order Details] mit Products verbinden.
-- Verbinde über ProductID; der Tabellenname mit Leerzeichen benötigt Klammern.
