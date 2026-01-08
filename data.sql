insert into HospitalDepartment (name)
values ('Cardiology');

insert into HospitalDepartment (name)
values ('Orthopedics');

select * from HospitalDepartment;


insert into Ward (ward_number, department_id)
values (101, 5);

insert into Ward (ward_number, department_id)
values (201, 6);

select * from Ward;


insert into Doctor (first_name, last_name, ssn, specialty, address, phone)
values ('John', 'Smith', '123456789', 'Cardiology', 'Athens', '2101234567');

insert into Doctor (first_name, last_name, ssn, specialty, address, phone)
values ('Maria', 'Papadopoulou', '987654321', 'Orthopedics', 'Thessaloniki', '2310123456');

select * from Doctor;



insert into Patient (first_name, last_name, ssn, address, phone, admission_date, discharge_date, doctor_id)
values ('Nikos', 'Georgiou', '111222333', 'Athens', '6900000001', '2026-01-01', NULL, 1);

insert into Patient (first_name, last_name, ssn, address, phone, admission_date, discharge_date, doctor_id)
values  ('Eleni', 'Papadaki', '444555666', 'Patras', '6900000002', '2026-01-02', NULL, 2);

select * from Patient;


insert into Nurse (first_name, last_name, ssn, birth_date, address, phone, is_head_nurse, ward_id)
values ('Anna', 'Nikolaou', '555666777', '1990-05-10', 'Athens', '6901234567', 'Y', 1);

insert into Nurse (first_name, last_name, ssn, birth_date, address, phone, is_head_nurse, ward_id)
values ('Kostas', 'Dimitriou', '888999000', '1988-09-20', 'Athens', '6907654321', 'N', 2);

select * from Nurse;


insert into Drug (name, recommended_daily_dose)
values ('Ibuprofen', '400mg');

insert into Drug (name, recommended_daily_dose)
values ('Paracetamol', '500mg');

select * from Drug;


insert into Prescription (patient_id, drug_id, quantity, daily_dose)
values (1, 1, 10, '2 per day');

insert into Prescription (patient_id, drug_id, quantity, daily_dose)
values (2, 2, 5, '1 per day');

select * from Prescription;


insert into PatientCare (nurse_id, patient_id, shift, notes)
values (1, 1, 'Morning', 'Regular check');

insert into PatientCare (nurse_id, patient_id, shift, notes)
values (2, 2, 'Night', 'Post surgery care');

select * from PatientCare;