CREATE DATABASE IF NOT EXISTS HospitalDB;

USE HospitalDB;

CREATE TABLE HospitalDepartment (
department_id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(50) NOT NULL
);

CREATE TABLE Ward (
ward_id INT AUTO_INCREMENT PRIMARY KEY,
ward_number INT NOT NULL, 
department_id INT NOT NULL, 
FOREIGN KEY (department_id) REFERENCES HospitalDepartment(department_id) 
);

CREATE TABLE Nurse( 
nurse_id INT AUTO_INCREMENT PRIMARY KEY, 
first_name VARCHAR(50), 
last_name VARCHAR(50), 
ssn CHAR(9), birth_date DATE, 
address VARCHAR(50), 
phone VARCHAR(50), 
is_head_nurse CHAR(1), 
ward_id INT NOT NULL, 
FOREIGN KEY (ward_id) REFERENCES Ward(ward_id) 
);

CREATE TABLE Doctor ( 
doctor_id INT AUTO_INCREMENT PRIMARY KEY, 
first_name VARCHAR(50), 
last_name VARCHAR(50), 
ssn CHAR(9), 
specialty VARCHAR(50), 
address VARCHAR(50), 
phone VARCHAR(50)
);

CREATE TABLE Patient (
 patient_id INT AUTO_INCREMENT PRIMARY KEY, 
 first_name VARCHAR(50), 
 last_name VARCHAR(50), 
 ssn CHAR(9), address VARCHAR(50), 
 phone VARCHAR(50), 
 admission_date DATE, 
 discharge_date DATE, 
 doctor_id INT NOT NULL, 
 FOREIGN KEY (doctor_id) REFERENCES Doctor(doctor_id) 
 );
 
 CREATE TABLE Drug ( 
 drug_id INT AUTO_INCREMENT PRIMARY KEY, 
 name VARCHAR (50), 
 recommended_daily_dose VARCHAR (50) 
 );
 
 CREATE TABLE Prescription ( 
 prescription_id INT AUTO_INCREMENT PRIMARY KEY, 
 patient_id INT NOT NULL, 
 drug_id INT NOT NULL, 
 quantity INT, 
 daily_dose VARCHAR (50), 
 FOREIGN KEY (patient_id) REFERENCES Patient(patient_id), 
 FOREIGN KEY (drug_id) REFERENCES Drug(drug_id) 
 );
 
 CREATE TABLE PatientCare ( 
 patient_care_id INT AUTO_INCREMENT PRIMARY KEY, 
 nurse_id INT NOT NULL, 
 patient_id INT NOT NULL, 
 shift VARCHAR(20), 
 notes TEXT, 
 FOREIGN KEY (nurse_id) REFERENCES Nurse(nurse_id), 
 FOREIGN KEY (patient_id) REFERENCES Patient(patient_id) 
 );
 
 