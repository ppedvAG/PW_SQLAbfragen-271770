--View

--Abfragen.. enthalten keine Daten

create table slf (id int, stadt int, land int)

insert into slf
select 1,10,100
UNION
select 2,20,200
UNION
select 3,30,300

select * from slf

create view vdemo
as
select * from slf;
Go

select * from vdemo

--Spalte dazu und Werte rein..
alter table slf add fluss int
update slf set fluss = id *1000

--Fluss fehtl ???
select * from vdemo --vermutlich wurde der stern aufgelöst

alter table slf drop column land

select * from vdemo --

--Wir können wir uns davor schützen?

-->Nochmal von vorne

drop view vdemo
drop table slf

create table slf (id int, stadt int, land int)

insert into slf
select 1,10,100
UNION
select 2,20,200
UNION
select 3,30,300

select * from slf

create or alter view vdemo with schemabinding --   <--!!
as
select id, stadt , land from dbo.slf --ein Stern ist nicht mehr erlaubt, schema bei Tabellen

select * from vdemo 

--Spalte dazu und Werte rein..
alter table slf add fluss int
update slf set fluss = id *1000,


select * from vdemo --wie erwartet

alter table slf drop column land --Fehler: darf man nicht mehr

select * from vdemo --

--schemabinding erfordert exaktes arbeiten