--
--kleine Tabellen schneller als große

--Dateien und Dateigruppen

--Tabellen können auf andere Datenträger gelegt

--DB haben mind 1 Datendatei :  ...mdf (master data file)
--DB können mehrere Datreien haben:  ...ndf 

Dateigruppe
HOT  --> E:\Xy\SQL\instghr\data\messdaten.ndf
COLD --> 
ARCHIV--> 


create table test(id int) --> STD Dateigruppe

USE [master]

ALTER DATABASE [NORTHWIND] ADD FILEGROUP [HOT]
GO
ALTER DATABASE [NORTHWIND]
	ADD FILE ( NAME = N'Nwindhotdata', 
	FILENAME = N'C:\_SQLDB\Nwindhotdata.ndf' , 
	SIZE = 8192KB , FILEGROWTH = 65536KB ) 
	TO FILEGROUP [HOT]
GO

create table test1 (id int) ON HOT

select * from test1


--Wie bekomme ich eine Tabelle auf HOT, die schon da ist??
--Entwurfsansicht

--Tabellen splitten und einzelne Teile auf verschieden Datenträger


create database TestDB;
GO

USE TESTDB;
GO

create table u2026 (id int, jahr int, spx int)
create table u2025 (id int, jahr int, spx int)
create table u2024 (id int, jahr int, spx int)
create table u2023 (id int, jahr int, spx int)

select * from umsatz --wie kann das noch klappen


create view umsatz 
as
select * from u2026
UNION ALL
select * from u2025
UNION ALL
select * from u2024
UNION ALL
select * from u2023

select * from umsatz
select * from umsatz where jahr = 2025

--bis dato: nix gewonnen!

ALTER TABLE dbo.u2023 
	ADD CONSTRAINT CK_u2023 CHECK (jahr=2023)

ALTER TABLE dbo.u2024 
	ADD CONSTRAINT CK_u2024 CHECK (jahr=2024)

ALTER TABLE dbo.u2025 
	ADD CONSTRAINT CK_u2025 CHECK (jahr=2025)

ALTER TABLE dbo.u2026 
	ADD CONSTRAINT CK_u2026 CHECK (jahr=2026)


--Ist ne View: Kann die INS UP DEL ?

insert into umsatz
select 1,2023,100

insert into umsatz
select 2,2023,100


insert into umsatz
select 1,2024,100

select * from umsatz

select * from u2025
select * from u2023


--Problem: 
--ein Idenity ist in den Tabellen nicht mehr erlaubt
--PK muss evtl anderes sein, als in der Orig Umsatz tabellen

--Spoint
--ULS_partition_1
--ULS_partition_31
--ULS_View



--Partitionierung (früher Enterprise)
--

----------100]--------200]------------------------------------------
--   1          2                 3

--F(117)--> 2

-- 2 = Dateigruppe DG2
-- 3 = Dateigruppe DG3

--Verteilungsschema = Partitionsschema


-- 1. Part Funktion

create partition function f_zahl(int)
as
RANGE LEFT FOR VALUES (100,200)

--   1   2   3
select $partition.f_zahl(117) --> 2

--Dateigruppe: bis100 , bis200 , bis5000, rest

ALTER DATABASE [TestDB] ADD FILEGROUP [bis100]
ALTER DATABASE [TestDB] ADD FILE ( NAME = N'testdb100', FILENAME = N'C:\_SQLDB\testdb100.ndf' , SIZE = 8192KB , FILEGROWTH = 65536KB ) TO FILEGROUP [bis100]
ALTER DATABASE [TestDB] ADD FILEGROUP [bis5000]
ALTER DATABASE [TestDB] ADD FILE ( NAME = N'testdb5000', FILENAME = N'C:\_SQLDB\testdb5000.ndf' , SIZE = 8192KB , FILEGROWTH = 65536KB ) TO FILEGROUP [bis5000]
ALTER DATABASE [TestDB] ADD FILEGROUP [bsi200]
ALTER DATABASE [TestDB] ADD FILE ( NAME = N'testdb200', FILENAME = N'C:\_SQLDB\testdb200.ndf' , SIZE = 8192KB , FILEGROWTH = 65536KB ) TO FILEGROUP [bsi200]
ALTER DATABASE [TestDB] ADD FILEGROUP [Rest]
ALTER DATABASE [TestDB] ADD FILE ( NAME = N'testdbrest', FILENAME = N'C:\_SQLDB\testdbrest.ndf' , SIZE = 8192KB , FILEGROWTH = 65536KB ) TO FILEGROUP [Rest]

--2. Part Schema

create partition scheme schemaZahl
as
PARTITION f_zahl to (bis100, bsi200, rest)
--                    1       2        3


create table partTab
			(
			 id int identity,
			 nummer int,
			 spx char(4100)
			 )
			 ON schemaZahl(nummer)


insert into.
select 
go 20000 -- 10 Sek

--keine statistics kein plan.. so ist gut

declare @i as int = 1
begin tran
while @i <= 20000
	begin
		 insert into partTab (nummer, spx)
		 values             (@i, 'XY')
		 set @i +=1
	end
commit

select max(nummer) from parttab


set statistics io, time on

select * from parttab where id = 10

--20000  , CPU-Zeit = 16 ms, verstrichene Zeit = 20 ms.

select * from parttab where nummer = 10
--100 Seiten  0 ms 

--Im Planvergleich: 99:1 %

select * from parttab where nummer = 1117

----100-----200--------------------------5000--------------------------
-- 1     2              3                           4
--kann ich die Partitionierung anpassen?

--Neue Grenzen einführen?

--Tabelle: nö
--Dgruppen: eine für den neuen Bereich
--F(): ja
--schema: ja


--1. Dgruppe  
alter partition scheme schemaZahl next used bis5000

--es geschieht nix
--      bis100, bis200, rest, bis5000

--f()   1         2      3

--2. Part F()
--------200------------------5000------------------------
alter partition function f_zahl() split range (5000)

select * from parttab where nummer = 1117


---Grenze bei 100 macht keinen Sinn

--100---200-------5000--------

--Tabelle: niemals
--Dgruppe: nö..
--F(): defintiv
--schema: nö


alter partition function f_zahl() merge  range (100)

select * from parttab where id = 5117


--------200------5000----------------------------
-- akt      mid        archiv

--Partionierung = viele kleine Tabelle (rein auf der Physik, aber in der DB unsichtbar)


select * from parttab where nummer = 5111

--200 MB daten
-- 1 IX Gr  + 2NGRIX
--363 MB

--REBUILD: 1100MB  860MB


--Archivieren..Daten verschieben = INS und DEL



USE [TestDB]
GO

/****** Objekt:  PartitionFunction [f_zahl]    Skriptdatum: 10.12.2026 15:49:31 ******/
CREATE PARTITION FUNCTION [f_zahl](int) AS RANGE LEFT FOR VALUES (200, 5000)
/****** Objekt:  PartitionScheme [schemaZahl]    Skriptdatum: 10.12.2026 15:49:48 ******/
CREATE PARTITION SCHEME [schemaZahl] AS PARTITION [f_zahl] TO ([bsi200], [bis5000], [Rest])


create table archiv (id int not null, nummer int, spx char(4100) ) on bsi200

alter table parttab
switch partition 1 to archiv


--100MB/sek 
--1000MB ins Archiv
--10000000000000000000000MB ins Archiv
--0ms

--es wird mehr oder weniger die Partition 1in Archiv umebannt

select * from parttab order by 2 
select * from archiv

select * from parttab where spxyz like '%A'












--


---------]----------------]------------]------------

--jedes Jahr ein Bereich 
create partition function f_zahl(datetime)
as
RANGE LEFT FOR VALUES ('31.12.2025 23:59:59.997','','',...)

--Kunden einteilen in  A-M  N-R  S-Z
-------N]----------------]-------------
create partition function f_zahl(varchar(50))
as
RANGE LEFT FOR VALUES ('N','S')


--Gehts und machts Sinn ????
create partition scheme schemaZahl
as
PARTITION f_zahl to ([PRIMARY], [PRIMARY], [PRIMARY])

create partition scheme schemaZahl
as
PARTITION f_zahl all to ([PRIMARY])

--15000

--BWIN: 1000 Partition 100 HDDS -- 15000



A 1000
B 100000



















