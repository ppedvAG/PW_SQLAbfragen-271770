-- ============================================================
-- M-006 | Datentypen und Konvertierung
-- Prüfe bei jeder Umwandlung den Ergebnisdatentyp und die Darstellung.
-- TRY_CONVERT kann für eine ungültige Eingabe NULL zurückgeben.
-- Vergleiche anschließend mit Loesungen.sql.
-- ============================================================
USE Northwind;
GO

-- Aufgabe 1: Konvertiere 42.75 zu decimal(8,2).
-- Tipp: CAST.
-- Die Präzision 8 umfasst alle Ziffern, davon sind 2 Nachkommastellen.

-- Aufgabe 2: Teste die Konvertierung
-- von 'abc' nach int.
-- Tipp: TRY_CONVERT.
-- Prüfe den Ergebniswert und überlege, warum CAST hier fehlschlagen würde.

-- Aufgabe 3: Gib das aktuelle Datum
-- im ISO-Format aus.
-- Tipp: CONVERT mit Stil 23.
-- Die Ausgabe soll als Zeichenfolge im Format yyyy-mm-dd erscheinen.

-- Aufgabe 4: Konvertiere UnitPrice
-- zu decimal(12,2).
-- Tipp: CAST.
-- Gib zusätzlich den Produktnamen aus; die gespeicherten Preise bleiben erhalten.

-- Aufgabe 5: Gib die Länge
-- des Textes 'SQL Server' aus.
-- Tipp: LEN.
-- Beachte, dass LEN abschließende Leerzeichen nicht mitzählt.
