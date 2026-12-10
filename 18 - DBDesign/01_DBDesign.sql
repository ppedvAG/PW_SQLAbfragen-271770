--Agenda

/*

DB Design: Normalisierung / Datentypen
		   Redundanz
		   Generalisierung

DB Archtektur: Seiten / Blöcke  -- ein MUSS!

--Locks Sperren
--Latch

--CRM...


Salamitaktik:
	"große Tabellen kleiner machen"

CPU Optimierung  --> MAXDOP


Messungen: IO, CPU, QueryStore, Profiler, Perfmon

Indizes
		Überflüssige IX
		Fehlende IX
		IX Wartung
		Statistiken 

Bad Procedure
Bad Views
Bad function

*/

--Normalisierung: 1.NF  2.NF  3.NF 

---> JOINS kosten Leistung
--> Redundanz kann ghelfen , wenn wir JOINS vermeiden können.
--zb Rechnugssumme




select * from orders

andreasr@ppedv.de

like '%@ppedv.de'  where sp = 1997  sp = Q2  usw

andreasr@ppedv.de --> andreasr | ppedv.de | 

orderdate  --> |Jahr | Q | KW | Wochentag

--Ein große Rolle spielt auch das pyhsikalische Datenabnkdesign

--Seiten und Blöcke

--BspTabelle:

ID ... Fax1 Fax2 Fax3 Hobby Frau1 Frau2 Frau3 Religion

create table t1 (id int identity, spx char(4100), spy char(4100))

USE NORTHWIND;

create table demo1 (id int identity, sp1 char(4100))

insert into demo1
select 'XY'
GO 20000 --9 Sekunden--ca 80MB Daten

dbcc showcontig(demo1)
--- Gescannte Seiten.............................: 20000
--- Mittlere Seitendichte (voll).....................: 50.79%

select 20000 *8/1000 --hat aber 160MB

--Datentyp ändern oder Spalten in andere Tabellen auslagern
--> Anwendung spielt nicht mehr mit


