-- ============================================================
-- M-010 | Unterabfragen
-- Bestimme für jede Aufgabe, ob die innere Abfrage einen Einzelwert,
-- eine Wertemenge oder eine Existenzprüfung liefert.
-- Vergleiche die Ergebnisse anschließend mit Loesungen.sql.
-- ============================================================
USE Northwind;
GO

-- Aufgabe 1:
-- Zeige alle Produkte, deren Preis
-- über dem Durchschnittspreis liegt.
-- Tipp: Skalare Unterabfrage.
-- Die innere Abfrage berechnet einen Durchschnitt; verglichen wird mit >.

-- Aufgabe 2:
-- Finde Kunden mit mindestens einer Bestellung.
-- Tipp: EXISTS.
-- Verbinde die innere und äußere Abfrage über CustomerID.

-- Aufgabe 3:
-- Finde Kunden ohne Bestellung.
-- Tipp: NOT EXISTS.
-- Suche nach Kunden, für die keine korrespondierende Bestellzeile existiert.

-- Aufgabe 4:
-- Zeige Produkte aus der Kategorie Beverages.
-- Tipp: Unterabfrage in WHERE.
-- Ermittle zuerst den passenden Kategorieschlüssel anhand des Namens.

-- Aufgabe 5:
-- Zeige die Produkte mit dem höchsten Preis.
-- Tipp: MAX in einer Unterabfrage.
-- Bei gleichen Höchstpreisen sollen alle passenden Produkte erscheinen.
