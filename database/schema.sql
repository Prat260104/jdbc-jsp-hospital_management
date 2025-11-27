-- Hospital Management System Database Schema

-- Create database
CREATE DATABASE IF NOT EXISTS hospital_db;
USE hospital_db;

-- Drop tables if they exist (for clean setup)
DROP TABLE IF EXISTS appointments;
DROP TABLE IF EXISTS patients;
DROP TABLE IF EXISTS doctors;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;

-- Users table (for authentication)
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    role ENUM('admin', 'doctor', 'patient') NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Departments table
CREATE TABLE departments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Doctors table
CREATE TABLE doctors (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT UNIQUE NOT NULL,
    name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL,
    department_id INT,
    qualification VARCHAR(200),
    experience INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (department_id) REFERENCES departments(id) ON DELETE SET NULL
);

-- Patients table
CREATE TABLE patients (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT UNIQUE NOT NULL,
    name VARCHAR(100) NOT NULL,
    age INT NOT NULL,
    gender ENUM('Male', 'Female', 'Other') NOT NULL,
    phone VARCHAR(15) NOT NULL,
    address TEXT,
    blood_group VARCHAR(5),
    medical_history TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Appointments table
CREATE TABLE appointments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    status ENUM('Scheduled', 'Completed', 'Cancelled') DEFAULT 'Scheduled',
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES patients(id) ON DELETE CASCADE,
    FOREIGN KEY (doctor_id) REFERENCES doctors(id) ON DELETE CASCADE
);

-- Insert sample data

-- Insert departments
INSERT INTO departments (name, description) VALUES
('Cardiology', 'Heart and cardiovascular system treatment'),
('Neurology', 'Brain and nervous system treatment'),
('Orthopedics', 'Bone and muscle treatment'),
('Pediatrics', 'Child healthcare'),
('General Medicine', 'General health checkups and treatment');

-- Insert users
INSERT INTO users (username, password, email, role) VALUES
('admin', 'admin123', 'admin@hospital.com', 'admin'),
('doctor1', 'doctor123', 'john.smith@hospital.com', 'doctor'),
('doctor2', 'doctor123', 'sarah.johnson@hospital.com', 'doctor'),
('doctor3', 'doctor123', 'michael.brown@hospital.com', 'doctor'),
('patient1', 'patient123', 'alice.wilson@email.com', 'patient'),
('patient2', 'patient123', 'bob.davis@email.com', 'patient'),
('patient3', 'patient123', 'carol.martinez@email.com', 'patient');

-- Insert doctors
INSERT INTO doctors (user_id, name, specialization, phone, department_id, qualification, experience) VALUES
(2, 'Dr. John Smith', 'Cardiologist', '555-0101', 1, 'MD, MBBS', 15),
(3, 'Dr. Sarah Johnson', 'Neurologist', '555-0102', 2, 'MD, DM Neurology', 10),
(4, 'Dr. Michael Brown', 'Orthopedic Surgeon', '555-0103', 3, 'MS Orthopedics', 12);

-- Insert patients
INSERT INTO patients (user_id, name, age, gender, phone, address, blood_group, medical_history) VALUES
(5, 'Alice Wilson', 32, 'Female', '555-0201', '123 Main St, City', 'A+', 'No major illnesses'),
(6, 'Bob Davis', 45, 'Male', '555-0202', '456 Oak Ave, City', 'O+', 'Hypertension'),
(7, 'Carol Martinez', 28, 'Female', '555-0203', '789 Pine Rd, City', 'B+', 'Asthma');

-- Insert appointments
INSERT INTO appointments (patient_id, doctor_id, appointment_date, appointment_time, status, notes) VALUES
(1, 1, '2025-11-27', '10:00:00', 'Scheduled', 'Regular checkup'),
(2, 2, '2025-11-27', '14:00:00', 'Scheduled', 'Follow-up consultation'),
(3, 3, '2025-11-28', '11:00:00', 'Scheduled', 'Knee pain assessment'),
(1, 2, '2025-11-26', '09:00:00', 'Completed', 'Headache consultation'),
(2, 1, '2025-11-25', '15:00:00', 'Completed', 'Blood pressure checkup');

-- Create indexes for better performance
CREATE INDEX idx_appointments_patient ON appointments(patient_id);
CREATE INDEX idx_appointments_doctor ON appointments(doctor_id);
CREATE INDEX idx_appointments_date ON appointments(appointment_date);
CREATE INDEX idx_doctors_department ON doctors(department_id);
