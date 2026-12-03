create table pracownik (
	id_pracownika int auto_increment primary key,
    imie varchar(40) not null,
    nazwisko varchar(60) not null,
    data_urodzenia date not null
);

insert into pracownik (imie, nazwisko, data_urodzenia) values
	('Lina', 'Malina', '1999-09-08'),
    ('Kazik', 'Lizbonski', '2003-04-05'),
    ('Anna', 'Wanna', '2137-06-07');

update pracownik
set data_urodzenia = '2001-05-06' where id_pracownika = 1;


create table zadanie (
	id_zadania int auto_increment primary key,
    nazwa_zadania varchar(150) not null,
    priorytet enum('normalny', 'wysoki', 'niski'),
    opis text,
    pracownik int,
    foreign key (pracownik) references pracownik(id_pracownika) on delete set null
);
    
alter table zadanie
modify column priorytet enum('normalny', 'wysoki', 'niski') default 'normalny';

insert into zadanie (nazwa_zadania, priorytet, opis, pracownik) values 
	('Sporzadzenie raportu miesiecznego', 'wysoki', 'dokumentacja finansowa', 1),
    ('Umowienie spotkania', 'normalny', 'stan faktyczny', 2),
    ('Zrobienie kawki dla prezesa', 'niski', 'zadowolenie prezesa', 3);
    
create table projekt (
	id_projektu int auto_increment primary key,
    nazwa_projektu varchar(150) not null,
    data_rozpoczecia date not null,
    data_zakonczenia date
);

alter table projekt
	add column menadzer_projektu int,
	add foreign key (menadzer_projektu) references pracownik(id_pracownika);
    
insert into projekt (nazwa_projektu, data_rozpoczecia, data_zakonczenia) values
	('tajny projekt', '2023-09-08', '2024-07-06', 1),
    ('strefa67', '1999-04-05', null, 2);
    
alter table zadanie
add column projekt int,
add foreign key (projekt) references projekt(id_projektu) on delete cascade;

update zadanie set projekt = 1 where id_zadania = 1;
update zadanie set projekt = 1 where id_zadania = 2;
update zadanie set projekt = 2 where id_zadania = 3;


create table sprint (
	id_sprintu int auto_increment primary key,
    numer_sprintu int unsigned not null,
    data_rozpoczecia date not null,
    data_zakonczenia date
);

alter table zadanie
add column sprint int,
add foreign key (sprint) references sprint(id_sprintu) on delete set null;

insert into sprint (numer_sprintu, data_rozpoczecia, data_zakonczenia) values
	(1, '2022-02-02', '2023-04-04');

update zadanie
set sprint = 1 where id_zadania = 1 or id_zadania = 2;

create table `status` (
	id_statusu int auto_increment primary key,
    nazwa_statusu varchar(20) not null
);

insert into `status`(nazwa_zadania) values
	('nowe'),
    ('w trakcie'),
    ('zakonczone');
    
create table zadanie_has_status (
	id_zdarzenia int auto_increment primary key,
    id_zadania int not null,
    id_statusu int not null,
    data_zdarzenia datetime default current_timestamp,
    foreign key (id_zadania) references zadanie(id_zadania) on delete cascade,
    foreign key (id_statusu) references status(id_statusu) on delete cascade
);

insert into zadanie_has_status (id_zadania, id_statusu) values
	(1, 1),
    (2, 2),
    (3, 3);
    
delete from projekt where id_projektu = 1;
select * from zadanie;

drop table sprint;


alter table zadanie drop foreign key zadanie_ibfk_1;
alter table projekt drop foreign key projekt_ibfk_1;

alter table pracownik modify id_pracownika int not null;
alter table pracowik drop primary key;

alter table pracownik modify id_pracownika int auto_increment primary key;

alter table zadanie
add foreign key (id_pracownika) references pracownik(id_pracownika) on delete set null;

alter table projekt
add foreign key (menadzer_projektu) references pracownik(id_pracownika);

alter table zadanie
add column godziny_szacowane integer default 8;

update zadanie set godziny_szacowane = 4 where id_zadania = 1;
update zadanie set godziny_szacowane = 12 where id_zadanie = 2;
update  zadanie set godziny_szacowane = 16 where id_zadania = 3;

alter table zadanie
alter column godziny_szacowane set default 6;

insert into zadanie (nazwa_zadania, priorytet, id_pracownika, projekt) values
	('Zadanie testowe', 'normalny', 1, 2);

select * from zadanie where nazwa_zadania = 'Zadanie testowe';
delete from zadanie where nazwa_zadania = 'Zadanie testowe';


alter table projekt
add column opis_kratki varchar(50);

alter table projekt
modify column opis_kratki varchar(200);

update projekt set opis_kratki = 'MVP' where id_pracownika = 1;
update projekt set opis_kratki = 'pilne wdrożenie' where id_pracownika = 2;

alter table projekt
drop column opis_kratki;


alter table zadanie
drop foreign key zadanie_ibfk_2;

alter table zadanie
add foreign key (projekt) references projekt(id_projektu) on delete set null;

delete from projekt where id_projektu = 1;
select * from zadanie;

use infs_biculewiczh;

select avg(pensja) as srednia_pensja from EMPLOYEE;

select JOB_POSITION_ID, avg(pensja) as srednia_pensja, count(*) as liczba_pracownikow from EMPLOYEE
group by JOB_POSITION_ID;

select department_id, avg(year(curdate()) - year(birth_date)) as sredni_wiek
from EMPLOYEE
where department_id is not null
group by department_id;

select department_id, sum(pensja) as laczna_pensja
from EMPLOYEE
where department_id is not null
group by DEPARTMENT_ID
order by laczna_pensja desc;

select job_position_id, avg(pensja) as srednia_pensja
from EMPLOYEE
group by JOB_POSITION_ID
having count(*) >= 3 and avg(pensja) > 3000;

select department_id, count(distinct pensja) as rozne_pensje
from EMPLOYEE
where department_id is not null
group by DEPARTMENT_ID
having count(*) > 4
order by rozne_pensje asc;

create table department as select * from company_2025.DEPARTMENT;
create table job_position as select * from company_2025.JOB_POSITION;

select d.DEPARTMENT_NAME, count(e.EMPLOYEE_NAME) as liczba_pracownikow
from department d
left join EMPLOYEE e on d.DEPARTMENT_ID = e.DEPARTMENT_ID
group by d.DEPARTMENT_ID, d.DEPARTMENT_NAME;

select d.DEPARTMENT_NAME, GROUP_CONCAT(CONCAT(e.FIRST_NAME, ' ', e.LAST_NAME) separator ', ') as pracownicy
from department d
inner join EMPLOYEE e ON d.DEPARTMENT_ID = e.DEPARTMENT_ID
group by d.DEPARTMENT_ID, d.DEPARTMENT_NAME;

select e.LAST_NAME, jp.POSITION_NAME
from EMPLOYEE e
natural join job_position jp
where year(e.BIRTH_DATE) between 1990 and 1999;

select e,FIRST_NAME, e.LAST_NAME
from EMPLOYEE e
inner join job_position jp on e.JOB_POSITION_ID = jp.JOB_POSITION_ID
where jp.POSITION_NAME = 'Magazynier'
order by e.BIRTH_DATE desc
limit 5;

select CONCAT(c1.SHORT_NAME, ' - ', c2.SHORT_NAME) as para_klientow
from CLIENT c1
inner join CLIENT c2 on c1.CLIENT_ID + 5 = c2.CLIENT_ID;

select jp.POSITION_NAME, avg(e.pensja) as srednie_zarobki
from EMPLOYEE e
inner join job_position jp on e.JOB_POSITION_ID = jp.JOB_POSITION_ID
inner join department d on e.DEPARTMENT_ID = d.DEPARTMENT_ID
where d.DEPARTMENT_NAME not in ('IT', 'HR')
group by jp.JOB_POSITION_ID, jp.POSITION_NAME
having count(*) > 3;

select jp.POSITION_NAME, d.DEPARTMENT_NAME, group_concat(concat(e.FIRST_NAME, ' ', e.LAST_NAME) separator ', ') as pracownicy,
max(e.BIRTH_DATE) as najmlodsza_data_urodzenia,
min(e.BIRTH_DATE) as najstarsza_data_urodzenia
from EMPLOYEE e 
inner join job_position jp on e.JOB_POSITION_ID = jp.JOB_POSITION_ID
left join department d on e.DEPARTMENT_ID = d.DEPARTMENT_ID
group by jp.JOB_POSITION_ID, jp.POSITION_NAME, d.DEPARTMENT_ID, d.DEPARTMENT_NAME;






