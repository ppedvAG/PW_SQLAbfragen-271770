-- ============================================================
-- M-009 | Temporäre Tabellen, Views und Prozeduren
-- Diese Aufgaben erstellen Datenbankobjekte. Verwende eine geeignete
-- Schulungsdatenbank und prüfe vorab, ob die Namen bereits vergeben sind.
-- Entferne nur selbst erstellte Objekte; GO trennt Batches in SSMS.
-- ============================================================
USE Northwind;
GO

-- Aufgabe 1:
-- Erzeuge eine temporäre Tabelle mit deutschen Kunden.
-- Gib die Daten aus und entferne die Tabelle anschließend.
-- Tipp: SELECT INTO #...
-- Die lokale temporäre Tabelle ist in der aktuellen Sitzung verfügbar.

-- Aufgabe 2:
-- Lege eine View für Produktnamen und Preise an.
-- Frage anschließend die View ab.
-- Tipp: CREATE OR ALTER VIEW.
-- Beachte den eigenen Batch mit GO.
-- Prüfe den Namen vor CREATE OR ALTER und entferne nur selbst erstellte Objekte.

-- Aufgabe 3:
-- Erstelle eine gespeicherte Prozedur,
-- die alle Kunden eines bestimmten Landes liefert.
-- Tipp: Verwende einen Parameter @Land.
-- Rufe die Prozedur mit einem konkreten Land auf und prüfe das Ergebnis.

-- Aufgabe 4:
-- Erstelle eine temporäre Produkttabelle.
-- Zähle anschließend ihre Zeilen.
-- Tipp: COUNT(*).
-- Vergleiche die Anzahl mit der Quelltabelle und räume anschließend auf.

-- Aufgabe 5:
-- Lege eine View für Bestellnummer
-- und Kundencode an.
-- Tipp: Verwende Orders.
-- Frage die View ab und entferne sie danach, sofern du sie erstellt hast.
