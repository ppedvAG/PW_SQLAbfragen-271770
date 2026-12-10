/*
SQL neu starten: 
Im Taskmanager: RAM Verbrauch nach Neustart : 320 -- mind 160MB

--Zeilenkompression: Luft rauslassen --> es passsen mehr DS in eine Seite
--Seitenkompression: kompression anhand Algortihmus

Kompression: normalerweise: viel Text auf 30%
             gemisch: 40 bis 60%
             viele Zahlen auf 70% 80%
*/


set statistics io, time on

select * from northwind.dbo.demo1 where id = 10

--RAM im Taskmanager des SQL:
--Anzahl der Seiten:  20000
--Dauer in ms  42
--CPU in ms:  0


--Kompression: 160--> 500kb
--Neustart RAM des SQL vor Abfrage: gleich  nach ABfrage kaum 1 MB 
--Seiten: weniger --> 33
--Dauer: weniger oder gleich
--CPU: weniger 

---Wir bezahlen mit CPU Leistung mehr RAM

--Fakt
--Kompression: 160--> 500kb
--Neustart RAM des SQL vor Abfrage: gleich .. danach: +500kb 
--Seiten: 33
--Dauer: weniger
--CPU: weniger 

--Durch enorme Einsparung auf IO Ebene ergibt sich folgender Effekt
--> detulich geringere RAM Aufwand, weniger CPU AUfwand trotz Dekompression
--> Daten bleiben auch komplrimiert im RAM


-->Fazit: große Tabellen mit seltenen Zugriffen "müllen" den Ram nicht mehr voll.

