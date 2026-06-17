use newmlip;

-- 1. Register new person
insert into people values('Mg Kyaw Tun', 'U Hlaing Ko', 'Daw Myat Nu', 12, 'ma ga da', 'N', 369125, 'Hninsi', 10, 5, 'March', 2020, 'local');

-- 2. Register new born
insert into born values('Mg Kaung', 'U Bo Bo', 12, 'December', 2021, 'hospital');
insert into people values('Mg Kaung', 'U Bo Bo', 'Daw Honey', null, null, null, null, 'Hninsi', 2, 12, 'December', 2021, 'local');

set FOREIGN_KEY_CHECKS = 0;
set SQL_SAFE_UPDATES = 0;

-- 3. Register death
insert into death values('U Myo', 'U San Thein', 2, 'February', 2023, 'other');
delete from people where name = 'U U Myo' and father = 'U San Thein';

-- Lists all current people living in the region.
create view current_people as
	select * 
    from people
    where not exists(
		select *
        from death
        where people.name = death.name and
			  people.father = death.father
    );

-- 4. Register New NIC
insert into nic_proposal values (101, 'Ma Khin Kin Myo', 'U Myo', 'Daw Mon', 'N', 25, 'June', 2005, 'Bama', 'Buddhist', 'Student', 55, 'Twantay', 84164);
insert into nic values(12, 'ya pa tha', 'N', 333452, 101, 'mole on right cheek', 167, 3, 'March', 2023);
update people set reg_no = 12, town = 'ya pa tha', type = 'N', id = 333452 where name = 'Ma Khin Khin Myo' and father = 'U Myo';

-- 5. Register NIC renewal
insert into nic_renewal values(1, 12, 'ya pa tha', 'N', 333452, 'damage');


-- Example Queries

-- 1) Find the NIC ids of family members with id 2002
select people.reg_no, people.town, people.type, people.id
from family, family_member, people
where family.ID = family_member.ID and 
	  family_member.name = people.name and
      family_member.father = people.father and
      family.ID = 2002;
      
-- 2) Find the number of people born in December or April. 
select count(*)
from people
where b_month = 'December' or b_month = 'April';

-- 3) Find information of people living in Padauk street. 
select *
from people
where street = 'Padauk';

