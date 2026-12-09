-- ============================================================
-- M-001 | SQL Server und SSMS
-- Bearbeite jede Aufgabe mit einer eigenen SELECT-Anweisung. Starte zuerst
-- USE Northwind und vergleiche danach die Ausgabe mit Loesungen.sql.
-- TOP ohne ORDER BY garantiert keine bestimmte Auswahl oder Reihenfolge.
-- ============================================================
USE Northwind;
GO

-- Aufgabe 1: Ermittle die aktuelle Datenbank.
-- Tipp: Verwende DB_NAME().
-- Erwartung: Der Name entspricht dem zuvor gewählten Datenbankkontext.

-- Aufgabe 2: Zeige Servername und Version.
-- Tipp: Nutze zwei Systemvariablen.
-- Gib beide Informationen in einer Ergebniszeile mit eigenen Spalten aus.

-- Aufgabe 3: Zeige fünf Kunden alphabetisch.
-- Tipp: TOP und ORDER BY kombinieren.
-- Gib Kundencode und Firmenname aus und sortiere nach dem Firmennamen.

-- Aufgabe 4: Zähle alle Kunden.
-- Tipp: COUNT(*) verwenden.
-- Die Anzahl soll alle Zeilen umfassen, auch wenn einzelne Spalten NULL sind.

-- Aufgabe 5: Zeige die ersten zehn Produkte mit Preis.
-- Tipp: Verwende Products.
-- Sortiere nach dem Produktnamen, bevor du die Ausgabe begrenzt.
