-- ================================
CREATE DATABASE veterinary_clinic;
USE veterinary_clinic;
-- ================================

-- ================================
--         SAVININKAI 
-- ===============================
CREATE TABLE owners (
owner_id INT AUTO_INCREMENT PRIMARY KEY,
first_name VARCHAR(50) NOT NULL,
last_name VARCHAR(50) NOT NULL,
phone VARCHAR(20) UNIQUE NOT NULL
);

-- ===============================
--           GYVUNAI 
-- ===============================

CREATE TABLE pets (
pet_id INT AUTO_INCREMENT PRIMARY KEY,
owner_id INT NOT NULL,
name VARCHAR(50) NOT NULL,
species VARCHAR(50) NOT NULL,
breed VARCHAR(50),
birth_date DATE,
FOREIGN KEY (owner_id) REFERENCES owners(owner_id)
);

-- ===============================
--        VETERENARAI
-- ===============================

CREATE TABLE veterinarians (
vet_id INT AUTO_INCREMENT PRIMARY KEY,
first_name VARCHAR(50) NOT NULL,
last_name VARCHAR(50) NOT NULL,
specialization VARCHAR(100)
);

-- ===============================
--          VIZITAI
-- ===============================

CREATE TABLE visits (
visit_id INT AUTO_INCREMENT PRIMARY KEY,
pet_id INT NOT NULL,
vet_id INT NOT NULL,
visit_date DATE NOT NULL,
notes VARCHAR(255),
FOREIGN KEY (pet_id) REFERENCES pets(pet_id),
FOREIGN KEY (vet_id) REFERENCES veterinarians(vet_id)
);

-- ===============================
--          PROCEDURAI
-- ===============================

CREATE TABLE procedures (
procedure_id INT AUTO_INCREMENT PRIMARY KEY,
visit_id INT NOT NULL,
procedure_name VARCHAR(100) NOT NULL,
price DECIMAL(8,2) NOT NULL,
FOREIGN KEY (visit_id) REFERENCES visits(visit_id)
);

-- =================================
--       TESTINIAI DUOMENYS
-- =================================
INSERT INTO owners (first_name, last_name, phone) VALUES
('Silvija', 'Kazlauskiene', '+3706011223'),
('Ernestas', 'Petrauskas', '+37061044556'),
('Marius', 'Bielskis', '+37065547889'),
('Ilona', 'Sakalaite', '+37069901223'),
('Darius', 'Urbonas', '+37064426117');

INSERT INTO pets (owner_id, name, species, breed, birth_date) VALUES
(1, 'Rony', 'Šuo', 'Pitbulis', '2021-05-15'),
(2, 'Karamelė', 'Katė', 'Neveislinė', '2013-03-13'),
(3, 'Arči', 'Šuo', 'Labradoras', '2016-12-02'),
(4, 'Aiza', 'Katinas', 'Persas', '2024-07-16'),
(5, 'Lora', 'Šuo', 'Špicas', '2020-01-26');

INSERT INTO veterinarians (first_name, last_name, specialization) VALUES
('Natalija', 'Vaičiūtė', 'Chirurgija'),
('Mažvydas', 'Žilinskas', 'Terapeutas'),
('Donatas', 'Jurevičius', 'Odontologija'),
('Aldona', 'Mikšienė', 'Ortopedija'),
('Justina', 'Petronytė', 'Vakcinacija');

INSERT INTO visits (pet_id, vet_id, visit_date, notes) VALUES
(1, 1, '2024-01-10', 'Pilvo skausmai'),
(2, 5, '2024-01-12', 'Metinė vakcinacija'),
(3, 2, '2024-02-01', 'Alerginė reakcija'),
(4, 3, '2024-02-05', 'Dantų valymas'),
(5, 2, '2024-02-10', 'Patikrinimas');

INSERT INTO procedures (visit_id, procedure_name, price) VALUES
(1, 'Ultragarsas', 35.00),
(1, 'Vaistai', 15.00),
(2, 'Vakcinacija', 20.00),
(3, 'Tyrimai', 25.00),
(4, 'Dantų valymas', 40.00);

USE veterinary_clinic;
SELECT * FROM owners;
SELECT * FROM pets;
SELECT * FROM procedures;
SELECT * FROM veterinarians;
SELECT * FROM visits;

-- ======================================
-- JOIN: gyvūnų vizitai pas veterinara 
-- =====================================
SELECT v.visit_id, p.name AS pet, o.first_name AS owner, vet.first_name AS veterinarian, v.visit_date
FROM visits v
 JOIN pets p ON v.pet_id = p.pet_id
 JOIN owners o ON p.owner_id = o.owner_id
 JOIN veterinarians vet ON v.vet_id = vet.vet_id;
 
 -- =========================================
 -- LEFT JOIN: visi gyvūnai ir jų vizitai
 -- ========================================
SELECT p.name, v.visit_date
FROM pets p
LEFT JOIN visits v ON p.pet_id = v.pet_id;

-- ============================================
-- RIGHT JOIN: visi vizitai ir veterinarai
-- ============================================
SELECT vet.first_name, vet.last_name, v.visit_date
FROM visits v
RIGHT JOIN veterinarians vet ON v.vet_id = vet.vet_id;

-- ======================================================
-- UNION: savininkų ir veterinarų vardai viename sąraše
-- ======================================================
SELECT first_name, last_name FROM owners
UNION
SELECT first_name, last_name FROM veterinarians;

-- ===========================================
-- Analitinės užklausos
-- ===========================================
--  Veterinarai, surinkę daugiausia pajamų
-- =============================================
SELECT vet.first_name, vet.last_name, SUM(p.price) AS total_income
FROM procedures p
JOIN visits v ON p.visit_id = v.visit_id
JOIN veterinarians vet ON v.vet_id = vet.vet_id
GROUP BY vet.vet_id
ORDER BY total_income DESC;


--  Gyvūnai su daugiausia vizitų
SELECT p.name, COUNT(v.visit_id) AS visit_count
FROM pets p
JOIN visits v ON p.pet_id = v.pet_id
GROUP BY p.pet_id
ORDER BY visit_count DESC;


--  Populiariausios procedūros
SELECT procedure_name, COUNT(*) AS performed
FROM procedures
GROUP BY procedure_name
ORDER BY performed DESC;