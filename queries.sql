select * from Ward;

update Ward
set department_id = 6
where ward_id = 1;

select * from Ward;


start transaction; 

select * from Drug;

update Drug
set recommended_daily_dose = '600mg'
where name = 'Ibuprofen';

select * from Drug;

rollback;

select * from Drug;



insert into Patient (first_name, last_name, ssn, address, phone, admission_date, discharge_date, doctor_id)
values ('Katerina', 'Papageorgiou', '999888777', 'Athens', '6999999999', '2026-01-10', NULL, 1);

select * from Patient;

delete from Patient
where ssn = '999888777';

select * from Patient;

select * from Nurse;

select 
p.first_name AS Patient,
p.last_name AS PatientLastName,
d.first_name AS Doctor,
d.last_name AS DoctorLastName
from Patient p
join Doctor d ON p.doctor_id = d.doctor_id;

select 
department_id,
COUNT(*) AS NumberOfWards
from Ward
group by department_id;