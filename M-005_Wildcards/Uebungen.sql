-- ============================================================
-- M-005 | LIKE und Wildcards
-- Teste die Muster mit LIKE; die Vergleichsregeln hängen von der
-- Collation ab. % steht für null oder mehr Zeichen, _ für genau eines.
-- Vergleiche deine Abfragen anschließend mit Loesungen.sql.
-- ============================================================
USE Northwind;
GO

-- Aufgabe 1: Finde Kunden, deren Name mit B beginnt.
-- Tipp: LIKE 'B%'.
-- Das Prozentzeichen erlaubt auch einen Namen ohne weitere Zeichen.

-- Aufgabe 2: Finde Städte, die auf n enden.
-- Tipp: LIKE '%n'.
-- Verwende DISTINCT, wenn jede gefundene Stadt nur einmal erscheinen soll.

-- Aufgabe 3: Finde Produkte mit ch im Namen.
-- Tipp: LIKE '%ch%'.
-- Vor und nach der gesuchten Zeichenfolge dürfen beliebig viele Zeichen stehen.

-- Aufgabe 4: Finde Kundencodes mit A als erstem Zeichen.
-- Tipp: LIKE 'A%'.
-- Gib den Kundencode aus und prüfe, an welcher Position das A stehen muss.

-- Aufgabe 5: Finde Kundennamen mit
-- Anfangsbuchstaben A bis C.
-- Tipp: LIKE '[A-C]%'.
-- Die Zeichenklasse beschreibt genau ein Anfangszeichen; danach folgt %.
