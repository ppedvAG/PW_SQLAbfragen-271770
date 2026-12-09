-- ============================================================
-- M-004 | WHERE und Filterbedingungen
-- Formuliere für jede Aufgabe eine eigene WHERE-Bedingung. Beachte,
-- dass BETWEEN beide Grenzen einschließt und NULL mit IS NULL geprüft wird.
-- Vergleiche die Ergebnisse anschließend mit Loesungen.sql.
-- ============================================================
USE Northwind;
GO

-- Aufgabe 1: Zeige Produkte über 50.
-- Tipp: Vergleich >.
-- Zeige Produktname und Preis; der Grenzwert 50 selbst gehört nicht dazu.

-- Aufgabe 2: Zeige Kunden aus Deutschland oder Österreich.
-- Tipp: IN.
-- Gib Firmennamen und Land aus; verwende die englischen Werte aus Northwind.

-- Aufgabe 3: Zeige Bestellungen ohne Versanddatum.
-- Tipp: IS NULL.
-- Ein fehlendes Versanddatum lässt sich nicht mit = NULL finden.

-- Aufgabe 4: Zeige Produkte zwischen 20 und 40.
-- Tipp: BETWEEN.
-- Gib Namen und Preise aus und prüfe, ob beide Grenzen enthalten sind.

-- Aufgabe 5: Zeige nicht eingestellte Produkte.
-- Tipp: Discontinued = 0.
-- Die Spalte kennzeichnet, ob ein Produkt eingestellt wurde.
