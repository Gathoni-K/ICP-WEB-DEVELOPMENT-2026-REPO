CREATE DATABASE hospital_db;
USE hospital_db;

CREATE TABLE Department(
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);

CREATE TABLE Patient(
    patient_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    gender VARCHAR(10),
    phone VARCHAR(15)
);

CREATE TABLE Doctor(
    doctor_id INT PRIMARY KEY,
    name VARCHAR(50),
    specialization VARCHAR(50),
    department_id INT,
    FOREIGN KEY(department_id) REFERENCES Department(department_id)
);

CREATE TABLE Appointment(
    appointment_id INT PRIMARY KEY,
    appointment_date DATE,
    appointment_time TIME,
    patient_id INT,
    doctor_id INT,
    FOREIGN KEY (patient_id) REFERENCES Patient(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctor (doctor_id)
);

CREATE TABLE Bill(
    bill_id INT PRIMARY KEY,
    amount DECIMAL(10,2),
    bill_date DATE,
    patient_id INT,
    FOREIGN KEY (patient_id) REFERENCES Patient (patient_id)
);
