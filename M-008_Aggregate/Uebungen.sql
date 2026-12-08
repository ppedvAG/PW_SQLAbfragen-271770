-- ============================================================
-- M-008 | Aggregatfunktionen, GROUP BY und HAVING
-- Bestimme zuerst, ob eine Kennzahl für alle Zeilen oder pro Gruppe
-- benötigt wird. Gruppenbedingungen gehören in HAVING.
-- Vergleiche anschließend mit Loesungen.sql.
-- ============================================================
USE Northwind;
GO

-- Aufgabe 1: Zähle alle Produkte.
-- Tipp: COUNT(*).
-- Das Ergebnis soll eine einzelne Zahl für die gesamte Tabelle sein.

-- Aufgabe 2: Berechne den Durchschnittspreis.
-- Tipp: AVG.
-- Fehlende Preise werden beim Durchschnitt nicht als Null eingerechnet.

-- Aufgabe 3: Zähle Produkte je Kategorie.
-- Tipp: GROUP BY.
-- Gib neben der Anzahl den Gruppierungsschlüssel CategoryID aus.

-- Aufgabe 4: Zeige Kategorien
-- mit mindestens 10 Produkten.
-- Tipp: HAVING.
-- Die Grenze 10 ist eingeschlossen; gefiltert werden fertige Gruppen.

-- Aufgabe 5: Berechne die gesamte
-- Bestellmenge pro Produkt.
-- Tipp: SUM(Quantity).
-- Gruppiere nach ProductID, damit jedes Produkt eine eigene Gesamtsumme erhält.
