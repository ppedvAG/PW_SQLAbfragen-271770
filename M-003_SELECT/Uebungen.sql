-- ============================================================
-- M-003 | SELECT, DISTINCT, TOP und Aliase
-- Wähle nur die geforderten Spalten aus und vergleiche deine Lösungen
-- anschließend mit Loesungen.sql. DISTINCT wirkt auf die gesamte Zeile.
-- Für TOP ist eine passende Sortierung erforderlich.
-- ============================================================
USE Northwind;
GO

-- Aufgabe 1: Gib alle Kundennamen aus.
-- Tipp: CompanyName.
-- Die Abfrage soll nur die Firmennamen, nicht alle Kundenspalten ausgeben.

-- Aufgabe 2: Liste eindeutige Städte.
-- Tipp: DISTINCT.
-- Vergleiche die Anzahl der Ergebniszeilen mit einer Ausgabe ohne DISTINCT.

-- Aufgabe 3: Zeige die zehn günstigsten Produkte.
-- Tipp: TOP und ASC.
-- Gib Produktname und Preis aus; ein weiterer Sortierschlüssel hilft bei
-- gleichen Preisen, eine nachvollziehbare Auswahl zu treffen.

-- Aufgabe 4: Benenne ProductName als Produkt um.
-- Tipp: AS.
-- Der Alias ändert nur die Überschrift des Ergebnisses, nicht die Tabelle.

-- Aufgabe 5: Zeige die fünf neuesten Bestellungen.
-- Tipp: OrderDate DESC.
-- Gib Bestellnummer und Datum aus; überlege, wie gleiche Daten sortiert werden.
