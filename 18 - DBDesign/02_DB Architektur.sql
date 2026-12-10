--Was sind Seiten und Blöcke und was sind deren Limits, Pronleme

1. Was sind Seiten (Pages) und Blöcke (Extents)?

- Seiten (Pages): Eine Seite ist die kleinste I/O-Speichereinheit im SQL Server 
	und hat eine feste Größe von 8 KB (8.192 Bytes). 
	Jede Seite beginnt mit einem 96-Byte-Header (für Metadaten wie Seitennummer,
	Seitentyp, freier Speicherplatz und Objekt-ID), gefolgt 
	von den eigentlichen Datenzeilen und einem Slot-Array am Ende.
- Blöcke (Extents): Ein Block ist eine logische Gruppe aus 8 physisch zusammenhängenden Seiten,
	was exakt 64 KB entspricht (1 MB umfasst somit 16 Blöcke). Blöcke dienen der 
	effizienten Speicherplatzverwaltung. Es gibt zwei Arten:
  - Einheitliche Blöcke (Uniform Extents): Alle 8 Seiten gehören einem einzigen Objekt
	(z. B. einer bestimmten Tabelle oder einem Index).
  - Gemischte Blöcke (Mixed Extents): Die 8 Seiten werden von bis zu 8 verschiedenen
	kleinen Objekten gemeinsam genutzt, um bei sehr kleinen Tabellen keinen Speicherplatz zu verschwenden. (Hinweis: Seit SQL Server 2016 verwenden Benutzerdatenbanken standardmäßig nur noch einheitliche Blöcke; gemischte Blöcke kommen primär noch in tempdb oder Systemdatenbanken vor.)


2. Wichtige Limits im Überblick

- Seitengröße: 8 KB (8.192 Bytes)
  Auswirkung: Nicht konfigurierbar; bestimmt die kleinste Lese-/Schreibeinheit.
- Nutzbarer Datenplatz pro Seite: 8.060 Bytes
  Auswirkung: 8.192 Bytes minus 96-Byte-Header und Platz für Zeilen-Offsets.
- Blockgröße (Extent): 64 KB (8 Seiten)
  Auswirkung: Standard-Zuweisungseinheit beim Wachsen von Tabellen.
- Maximale Zeilengröße (In-Row): 8.060 Bytes
  Auswirkung: Eine reguläre Datenzeile passt nicht über zwei Seiten hinweg (Ausnahme: LOB- und Row-Overflow-Daten).
- Max. Spalten pro Tabelle: 1.024 (bzw. 30.000 bei Wide Tables)
  Auswirkung: Begrenzt durch die maximale Zeilengröße und Metadaten-Overhead.
- Maximale Größe einer Datendatei: 16 TB
  Auswirkung: Entspricht ca. 2 Milliarden 8-KB-Seiten pro Datei.


3. Typische Probleme und Engpässe

Die feste 8-KB-Architektur führt in der Praxis zu spezifischen Performance- und Speicherproblemen:

- Page Splits (Seitenteilungen): Wird eine neue Zeile in eine bereits volle
	Indexseite eingefügt (z. B. bei nicht-sequentiellen Primärschlüsseln wie
	zufälligen UNIQUEIDENTIFIER/GUIDs), muss SQL Server eine neue Seite anlegen,
	etwa die Hälfte der Daten verschieben und die Verzeigerung anpassen. 
	Das verursacht hohe I/O-Last, Transaktionsprotokoll-Wachstum und externe Fragmentierung.
- Interne Fragmentierung (geringe Seitendichte): Durch Page Splits, 
	häufige Löschvorgänge oder ungünstig gewählte Datentypen bleiben Seiten 
	oft nur zu 50–70 % gefüllt. Da SQL Server immer ganze 8-KB-Seiten von 
	der Festplatte in den RAM (Buffer Pool) lädt, wird wertvoller 
	Arbeitsspeicher mit leerem Platz verschwendet.
- Row-Overflow und LOB-Auslagerung: Überschreiten variable Spalten 
	(VARCHAR, NVARCHAR, VARBINARY) das 8.060-Byte-Limit einer Zeile,
	lagert SQL Server diese Werte auf spezielle Row-Overflow-Seiten oder LOB-Seiten 
	aus und hinterlässt in der Hauptzeile nur einen 24-Byte-Zeiger. 
	Das erfordert zusätzliche Lesevorgänge (Extra-I/O) bei Abfragen.
- Allocation Contention (PAGELATCH-Konflikte): Wenn viele parallele 
	Prozesse gleichzeitig Seiten in tempdb anlegen und freigeben, greifen 
	alle auf dieselben Verwaltungsseiten (PFS-, GAM- und SGAM-Seiten) zu. 
	Da diese Seiten im Speicher kurzzeitig gesperrt werden müssen, entstehen 
	Wartezeiten (PAGELATCH_UP / PAGELATCH_EX).
- Latch-Konflikte am Tabellenende ("Last Page Insert Contention"):
	Bei extrem hohen Einfügeraten auf eine Tabelle mit aufsteigendem Schlüssel
	(IDENTITY) konkurrieren alle Threads gleichzeitig 
	um dieselbe letzte 8-KB-Seite am Ende des Indexes.