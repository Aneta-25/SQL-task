-- ==============================
CREATE DATABASE SveikaDiena;
USE SveikaDiena;
-- ==============================

-- ==============================
--        PACIENTAI 
-- ==============================
CREATE TABLE patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    birth_date DATE
);

-- ==============================
--        GYDYTOJAI 
-- ==============================
CREATE TABLE doctors (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    specialty VARCHAR(100),
    email VARCHAR(100)
);

-- ==============================
--         PASLAUGOS 
-- ==============================
CREATE TABLE services (
    service_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150),
    price DECIMAL(10,2),
    duration_minutes INT
);

-- ====================================================
--    KOKIAS PASLAUGAS TEIKIA KIEKVIENAS GYDYTOJAS
-- ====================================================
CREATE TABLE doctor_services (
    doctor_id INT NOT NULL,
    service_id INT NOT NULL,
    PRIMARY KEY (doctor_id, service_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id),
    FOREIGN KEY (service_id) REFERENCES services(service_id)
);

-- =================================
--           VIZITAI
-- =================================
CREATE TABLE appointments (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    service_id INT NOT NULL,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    status ENUM('booked','confirmed','completed','cancelled') DEFAULT 'booked',
    mode ENUM('IN_PERSON','ONLINE') DEFAULT 'IN_PERSON',

    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id),
    FOREIGN KEY (service_id) REFERENCES services(service_id)
);

-- ==========================================
--         GYDYTOJU DARBO LAIKAI 
-- ==========================================
CREATE TABLE doctor_working_hours (
    working_hour_id INT AUTO_INCREMENT PRIMARY KEY,
    doctor_id INT NOT NULL,
    day_of_week ENUM('Monday','Tuesday','Wednesday','Thursday','Friday','Saturday','Sunday'),
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

-- ========================================
--             VIZITU APMOKEJIMAI 
-- ========================================
CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_date DATE,
    method ENUM('cash','card','insurance') DEFAULT 'cash',
    status ENUM('paid','pending','overdue') DEFAULT 'pending',
    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);

-- ========================================
--           LOJALUMO SISTEMA 
-- ========================================
CREATE TABLE patient_rewards (
    patient_id INT,
    points INT DEFAULT 0,
    reward TEXT,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
);

-- ====================================
--         TESTINIAI DUOMENYS 
-- ====================================

INSERT INTO patients (full_name, email, phone, birth_date) VALUES
('Jonas Jonaitis', 'jonas.jonaitis@gmail.com', '+37061234567', '1985-03-15'),
('Ieva Petrauskaitė', 'ieva.petrauskaite@gmail.com', '+37061234568', '1990-07-22'),
('Mantas Kazlauskas', 'mantas.kazlauskas@gmail.com', '+37061234569', '1978-11-05'),
('Rūta Mikalauskaitė', 'ruta.mikalauskaite@gmail.com', '+37061234570', '2000-01-30'),
('Tomas Šimkus', 'tomas.simkus@gmail.com', '+37061234571', '1995-09-12'),
('Karolina Šumska', 'karolina.sumska@gmail.com', '+37063954852','2003-02-13'),
('Nikita Rutkovski', 'nikita.rutkovski@gmail.com', '+37062551234', '1999-03-01'),
('Valerija Jusinksa', 'valerijajusinska@gmail.com', '+37069574856', '1997-05-06'),
('Barbora Valiukevic', 'barbora.valik@gmail.com', '+37069574621', '1974-07-22'),
('Jurij Kalonas', 'jura.kalonas@gmail.com', '+37069584753', '1978-01-24'),
('Vasilijus Mikutaitys', 'vasilijus.mik@gmail.com', '+37064425658', '1970-02-20'),
('Aleksejus Montvydas', 'aleks.mon@gmail.com', '+37069584751', '1982-09-30'),
('Ernestas Borisevski', 'ernestas.bor@gmail.com', '+37069784715', '2003-03-01'),
('Andrzej Voitnuk', 'andrzej.voit@gmail.com', '+37069022363', '2004-06-27'),
('Akvile Pilinko', 'akv.pilinko@gmail.com', '+37065524157', '2000-08-21');

SELECT * FROM patients;

INSERT INTO doctors (full_name, specialty, email) VALUES
('Vanesa Jachimovic', 'Onkologe', 'vanesa.jach@gmail.com'),
('Modestas Michalko', 'Ortopedas', 'modestas.mich@gmail.com'),
('Jolita Vasilevska', 'Ginekologe', 'jolita.vas@gmail.com'),
('Kamile Masiulyte', 'Dermatologe', 'kamile.mas@gmail.com'),
('Danielius Gabriliauskas', 'Neurologas', 'danielius.gab@gmail.com'),
('David Rodzevic', 'Psichiatras', 'david.rod@gmail.com'),
('Leon Urgalevic', 'Kardiologas', 'leon.urg@gmail.com'),
('Silvija Gachovic', 'Radiologas', 'silvija.gach@gmail.com'),
('Danguole Lebed', 'Endokrinologe', 'danguole.leb@gmail.com'),
('Viktorija Lukasevic', 'Oftalmologe', 'viktorija.luk@gmail.com');

SELECT * FROM doctors;

INSERT INTO services( name, price, duration_minutes) VALUES
('Pirmine onkologo konsultacija', 120.00, 30),
('Chemoterapija', 150.00, 60),
('Kraujo tyrimas', 20.00, 60),
('Traumu gydymas',70.00, 30),
('Ortopedo konsultacija', 50.00, 30),
('PAP testas', 25.00, 10),
('Transvaginaline echoskopija', 60.00, 25),
('Ginekologo konsultacija', 70.00, 30),
('Letiniu odos ligu gydymas', 70.00, 40),
('Dermatologo konsultacija', 40.00, 20),
('Galvos skausmu diagnostika', 80.00, 45),
('MRT rezultatu vertinimas', 30.00, 25),
('Neurologo konsultacija', 50.00, 30),
('EKG', 30.00, 25),
('Sirdies echoskopija', 75.00, 30),
('Kardiologo konsultacija', 80.00, 30),
('Psichiatro konsultacija', 90.00, 50),
('Rentgeno tyrimas', 40.00, 15),
('MRT tyrimas', 150.00, 60),
('KT tyrimas', 100.00, 30),
('Skydliaukes echoskopija', 45.00, 20),
('Endokrinologo konsultacija', 60.00, 40),
('Akiu ligu gydimas', 50.00, 30),
('Regejimo patikrinimas', 30.00, 20),
('Regejimo operacija', 1200.00, 120);

SELECT * FROM services;

INSERT INTO doctor_services( doctor_id, service_id) VALUES
( 1, 1),
( 1, 2),
( 1, 3),
( 2, 4),
( 2, 5),
( 3, 6),
( 3, 7),
( 3, 8),
( 4, 9),
( 4, 10),
( 5, 11),
( 5, 12),
( 5, 13),
( 6, 17),
( 7, 14),
( 7, 15),
( 7, 16),
( 8, 18),
( 8, 19),
( 8, 20),
( 9, 21),
( 9, 22),
( 10, 23),
( 10, 24),
( 10, 25);

SELECT * FROM doctor_services;

INSERT INTO appointments( patient_id, doctor_id, service_id, appointment_date, appointment_time, status, mode) VALUES
( 1, 2, 5, '2026-01-05', '10:00', 'confirmed', 'online'),
( 2, 5, 13, '2026-01-05', '11:00', 'completed', 'online'),
( 3, 1, 2, '2026-01-06', '09:00', 'booked', 'IN_PERSON'),
( 4, 3, 6, '2026-01-08', '13:00', 'cancelled', 'IN_PERSON'),
( 5, 4, 9, '2026-01-13', '10:00', 'completed','IN_PERSON'),
( 6, 10, 25, '2026-01-12', '11:00', 'booked','IN_PERSON'),
( 7, 9, 22,  '2026-01-15', '14:00', 'booked','online'),
( 8, 7, 15, '2026-01-19', '16:00', 'confirmed','IN_PERSON'),
( 9, 8, 20, '2026-01-22', '17:00', 'confirmed','IN_PERSON'),
( 10, 2, 4, '2026-01-26', '10:00', 'completed','IN_PERSON'),
( 11, 5, 11, '2026-01-30', '12:00', 'completed','IN_PERSON'),
( 12, 8, 19, '2026-02-05', '09:00', 'completed','IN_PERSON'),
( 13, 10, 23, '2026-02-10', '13:00', 'booked','IN_PERSON'),
( 14, 9, 22, '2026-02-13', '11:00', 'confirmed','IN_PERSON'),
( 15, 6, 17,  '2026-02-19', '10:00', 'cancelled','IN_PERSON');

SELECT * FROM appointments;

INSERT INTO doctor_working_hours( doctor_id, day_of_week, start_time, end_time) VALUES
( 1, 'Tuesday', '08:00', '18:00'), 
( 1, 'Wednesday', '08:00', '18:00'), 
( 2, 'Monday', '08:00', '18:00'), 
( 3, 'Thursday', '08:00', '18:00'), 
( 3, 'Friday', '08:00', '18:00'), 
( 4, 'Wednesday', '08:00', '18:00'), 
( 4, 'Tuesday', '08:00', '18:00'), 
( 5, 'Monday', '08:00', '18:00'), 
( 5, 'Friday', '08:00', '18:00'), 
( 6, 'Monday', '08:00', '18:00'), 
( 6, 'Thursday', '08:00', '18:00'), 
( 7, 'Thursday', '08:00', '18:00'), 
( 7, 'Tuesday', '08:00', '18:00'), 
( 8, 'Thursday','08:00', '18:00'), 
( 8, 'Saturday','08:00', '18:00'), 
( 9, 'Thursday', '08:00', '18:00'),
( 9, 'Friday', '08:00', '18:00'), 
( 10, 'Tuesday', '08:00', '18:00'),
( 10, 'Monday', '08:00', '18:00');

SELECT * FROM doctor_working_hours;

INSERT INTO payments( appointment_id, amount, payment_date, method, status) VALUES
( 1, '50.00', '2026-01-05', 'cash', 'paid'),
( 2, '50.00', '2026-01-05', 'card','pending'),
( 3, '150.00', '2026-01-06', 'cash','paid'),
( 5, '70.00', '2026-01-13', 'insurance','pending'),
( 6, '1200.00', '2026-01-12', 'cash', 'paid'),
( 7, '60.00', '2026-01-15', 'cash', 'paid'),
( 8, '75.00', '2026-01-19', 'insurance', 'pending'),
( 9, '100.00', '2026-01-22', 'card', 'pending'),
( 10, '70.00', '2026-01-26', 'cash', 'paid'),
( 11, '80.00', '2026-01-30', 'card', 'paid'),
( 12, '150.00', '2026-02-05','insurance', 'paid'),
( 13, '50.00', '2026-02-10', 'cash', 'paid'),
( 14, '60.00', '2026-02-13', 'cash','paid');
 
 SELECT * FROM payments;

INSERT INTO patient_rewards ( patient_id, points, reward) VALUES
( 1, 100, 'Discount 10%'),
(2, 50, 'Loyalty bonus'),
(3, 200, 'Free consultation'),
(4, 150, 'Discount 15%'),
(5, 300, 'Free service'),
(6, 80, 'Gift voucher'),
(7, 120, 'Discount 10%'),
(8, 60, 'Loyalty bonus'),
(9, 250, 'Free check-up'),
(10, 70, 'Discount 5%'),
(11, 300, 'Free visit'),
(12, 110, 'Discount 10%'),
(13, 40, 'Loyalty bonus'),
(14, 180, 'Free consultation'),
(15, 500, 'VIP reward');

SELECT * FROM patient_rewards;

-- ========================================
--           GYDYTOJU UZDARBIS 
-- ========================================
SELECT 
    d.full_name AS gydytojo_vardas_pavarde,
    COALESCE(SUM(p.amount),0) AS uzdarbis
FROM doctors d
LEFT JOIN doctor_services ds ON ds.doctor_id = d.doctor_id
LEFT JOIN services s ON s.service_id = ds.service_id
LEFT JOIN appointments a ON a.service_id = s.service_id AND a.doctor_id = d.doctor_id
LEFT JOIN payments p ON p.appointment_id = a.appointment_id
GROUP BY d.doctor_id
ORDER BY uzdarbis DESC;

-- ========================================
--       GYDYTOJAI IR JU DARBO LAIKAS
-- ========================================
SELECT
    d.doctor_id,
    d.full_name,
    w.day_of_week,
    w.start_time,
    w.end_time
FROM doctors d
LEFT JOIN doctor_working_hours w
    ON d.doctor_id = w.doctor_id;

-- ========================================
--      PACIENTU VIZITAI SU MOKEJIMAIS  
-- ========================================
SELECT
    a.appointment_id,
    a.appointment_date,
    pay.amount,
    pay.status
FROM payments pay
RIGHT JOIN appointments a
    ON pay.appointment_id = a.appointment_id;

-- ========================================
--   VISI ASMENIAI KURIE YRA SISTEMOJE 
-- ========================================
SELECT 
    patient_id AS id,
    full_name,
    'Patient' AS role
FROM patients

UNION

SELECT
    doctor_id AS id,
    full_name,
    'Doctor' AS role
FROM doctors;

-- ========================================
--  PACIENTAI SU PASLAUGOMIS IR GYDYTOJAI 
-- ========================================
SELECT 
    a.appointment_id,
    p.full_name AS paciento_vardas,
    s.name AS paslauga,
    d.full_name AS gydytojo_vardas,
    a.appointment_date,
    a.appointment_time,
    a.status,
    a.mode
FROM appointments a
JOIN patients p ON a.patient_id = p.patient_id
JOIN services s ON a.service_id = s.service_id
JOIN doctors d ON a.doctor_id = d.doctor_id
ORDER BY a.appointment_date, a.appointment_time;