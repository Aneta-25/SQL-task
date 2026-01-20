
-- ================================
CREATE DATABASE 25abeauty_salon;
USE 25abeauty_salon;
-- =================================

-- ==================================
--          DARBUOTOJAI 
-- ================================
CREATE TABLE employees (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,        
    last_name VARCHAR(50) NOT NULL,         
    specialty VARCHAR(100) NOT NULL,        
    phone VARCHAR(20) UNIQUE NOT NULL,      
    email VARCHAR(100) UNIQUE NOT NULL,     
    start_date DATE NOT NULL,               
    end_date DATE                           
);
-- ====================================
--           PASLAUGOS 
-- ====================================
CREATE TABLE services (
    service_id INT AUTO_INCREMENT PRIMARY KEY,
    service_name VARCHAR(100) NOT NULL,     
    price DECIMAL(10,2) NOT NULL,            
    employee_id INT NOT NULL,  
    duration_min INT NOT NULL , 

    FOREIGN KEY (employee_id)
        REFERENCES employees(employee_id)
);
-- =========================================
--              KLIENTAI
-- ===========================================
CREATE TABLE clients (
    client_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,   
    last_name VARCHAR(50) NOT NULL,    
    phone VARCHAR(20) UNIQUE NOT NULL,
    email VARCHAR(50) UNIQUE NOT NULL
);
-- =================================
--           VIZITAI
-- =================================
CREATE TABLE visits (
    visit_id INT AUTO_INCREMENT PRIMARY KEY,
    client_id INT NOT NULL,
    employee_id INT NOT NULL,
    service_id INT NOT NULL,
    visit_date DATETIME NOT NULL,

    FOREIGN KEY (client_id)
        REFERENCES clients(client_id),

    FOREIGN KEY (service_id)
        REFERENCES services(service_id),
  
    FOREIGN KEY (employee_id)
        REFERENCES employees (employee_id)
);
-- =======================================
--            MOKĖJIMAI 
-- =======================================
CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,    
    visit_id INT NOT NULL,                        
    amount DECIMAL(10,2) NOT NULL,               
    payment_date DATETIME NOT NULL,              
    payment_method VARCHAR(50) NOT NULL,         -- Atsiskaitymo būdas (pvz., grynieji, kortelė)

    FOREIGN KEY (visit_id)
        REFERENCES visits(visit_id)
);
-- ===================================
--             MOKYMAI
-- ==================================
CREATE TABLE trainings (
    training_id INT AUTO_INCREMENT PRIMARY KEY,   
    training_name VARCHAR(100) NOT NULL,         
    employee_id INT NOT NULL,                    -- Dalyvaujantis darbuotojas/DARBUOTOJAS KURIS VEDA MOKYMUS
    training_date DATE NOT NULL,                 
    duration_hours DECIMAL(4,1), 
    price DECIMAL (6,2) NOT NULL,   

    FOREIGN KEY (employee_id)
        REFERENCES employees(employee_id)
);
-- =========================================
--              ATSILĖPIMAI
-- ==========================================
CREATE TABLE reviews (
    review_id INT AUTO_INCREMENT PRIMARY KEY,    -- Unikalus atsiliepimo ID
    client_id INT NOT NULL,                      -- Klientas, kuris paliko atsiliepimą
    employee_id INT,                             -- Darbuotojas atsiliepimas apie specialistą 
    visit_id INT,                                -- Vizitas, apie kurį atsiliepimas 
    rating TINYINT NOT NULL CHECK (rating BETWEEN 1 AND 5),  -- Įvertinimas 1-5
    review_date DATETIME NOT NULL,               -- Atsiliepimo data

    FOREIGN KEY (client_id)
        REFERENCES clients(client_id),

    FOREIGN KEY (employee_id)
        REFERENCES employees(employee_id),

    FOREIGN KEY (visit_id)
        REFERENCES visits(visit_id)
);
-- =================================================================================================
--                                  TESTINIAI DUMONENYS 
-- =================================================================================================

INSERT INTO employees (first_name, last_name, specialty, phone, email, start_date, end_date) VALUES
('Emilija', 'Petrauskiene', 'Vizaziste', '+37064510636', 'Epetrauksiene@gmail.com', '2020-02-03', NULL),
('Karolina', 'Aleksandrovic', 'Antakiu_meistre', '+37067507987', 'Kaleksandrovic@gmail.com', '2020-03-25',NULL),
('Silvija', 'Leikauskiene', 'Vizaziste', '+37068646325', 'SilvijaL@gmail.com', '2019-02-02', '2023-05-26'),
('Eulalija', 'Vitlicka', 'Antakiu_meistre', '+37068702971', 'EulalVi@gmail.com', '2019-01-09', '2024-09-02'),
('Milana', 'Dokudovic', 'Blakstienu_meistre', '+37063240947', 'MilDokudovic@gmail.com', '2022-06-27', NULL),
('Alina', 'Petkevic', 'Blakstienu_meistre', '+37066697356', 'PetAlina@gmail.com', '2019-02-03', '2022-04-26'),
('Adelina', 'Marcinkevic', 'Barbere', '+37069355612', 'AdelinaM@gmail.com', '2019-05-06', NULL),
('Akvile', 'Leliute', 'Kosmetologe', '+37069925991', 'Aleliute@gmail.com', '2020-02-01', NULL),
('Inga', 'Vinco', 'Depiliacijos_meistre', '+37066561147', 'Ingavinco@gmail.com', '2021-04-25', NULL),
('Laurita', 'Ivanaviciute', 'Nagu_meistre', '+37064500316', 'LauritaIvanaviciute@gmail.com', '2020-03-08', NULL),
('Vanesa', 'Jurevic', 'Plauku_meistre', '+37064875129', 'VanesaJu@gmail.com', '2020-01-03', NULL),
('Katalina', 'Banulevic', 'Masazuotoja', '+37068451029', 'KatalinaB@gmail.com', '2020-01-05', NULL);

SELECT * FROM employees;

INSERT INTO services (service_name, price, employee_id, duration_min) VALUES
('Dieninis_makiazas', 20.00, 1, 60),
('Vakarinis_makiazas', 25.00, 1, 60),
('Vestuvinis_makiazas', 30.00, 1, 60),
('Antakiu_permanentas', 50.00, 2, 60),
('Antakiu_dazymas', 15.00, 2, 30),
('Antakiu_laminavimas', 10.00, 2, 30),
('Antakiu_dazymas_+_laminavimas', 20.00, 2, 60),
('Blakstienu_laminavimas', 15.00, 5, 30),
('Blakstienu_priauginimas', 25.00, 5, 60),
('Kirpimas', 10.00, 7, 20),
('Barzdos_kirpimas', 5.00, 7, 15),
('Veido_valymas', 25.00, 8, 60),
('Anti_age_procedura', 20.00, 8, 90),
('Mezoterapija', 30.00, 8, 60),
('Lupu_putlinimas', 50.00, 8, 60),
('Depiliacija_vasku', 15.00, 9, 70),
('Elektroepilacija', 25.00, 9, 60),
('Nagu_priauginimas', 25.00, 10, 120),
('Gelinis_lakavimas', 15.00, 10, 40),
('Plauku_kirpimas', 10.00, 11, 20),
('Sukuosena', 20.00, 11, 60),
('Dazymas', 25.00, 11, 70),
('Keratinas', 30.00, 11, 130),
('Botoksas', 25.00, 11, 90),
('Saltas_atstatymas', 30.00, 11, 60),
('Klasikinis_masazas', 25.00, 12, 45),
('Atpalaiduojantis_masaza', 20.00, 12, 35),
('Refleksoterapija', 25.00, 12, 45),
('Nesciuju_masazas', 25.00, 12, 45);

SELECT * FROM services;

INSERT INTO clients (first_name, last_name, phone, email) VALUES
('Kamila', 'Viliuckevic', '+37062201223', 'Kami1@gmail.com'),
('Sofija', 'Lamanauskaite', '+37069854367', 'Sofi06@gmail.com'),
('Dominika', 'Klimova', '+37068527410', 'KLimova1@gmail.com'),
('Loreta', 'Neimo', '+37067408951', 'Lorik@gmail.com'),
('Mantas', 'Stonkus', '+37064578125','Mantass@gmail.com'),
('Evaldas', 'Miller', '+37069854751','Millere58@gmail.com'),
('Kotryna', 'Turovska', '+37062585554','Kotree@gmail.com'),
('Laima', 'Benkiene', '+37065957852','Laimaa85@gmail.com'),
('Bozena', 'Urinovic', '+37069578614', 'Bozenchik3@gmail.com'),
('Lukas', 'Lenkevicius', '+37069632146','Lenkevicius05@gmail.com'),
('Romas', 'Talmontas', '+37064785962', 'Talmontr84@gmail.com'),
('Ernestas', 'Rodzevicius', '+37064349852', 'Erni69@gmail.com'),
('Martynas', 'Lopato', '+37069874512', 'Lopato020@gmail.com'),
('Barbara', 'Krivonasaite', '+37064578235', 'Barb19@gmail.com'),
('Darjana', 'Ulbin', '+37069857514', 'Darjanaul@gmail.com'),
('Alicija', 'Taraskevic', '+37068542398', 'Altaraskevic9@gmail.com'),
('Maja', 'Denisovaite', '+37069573224', 'Majka321@gmail.com'),
('Amelija', 'Liubin', '+37069554522', 'LiubinAmelka@gmail.com');

SELECT * FROM clients;

INSERT INTO visits (client_id, service_id, employee_id, visit_date) VALUES
(1, 1,1, '2025-02-14 10:00'),
(2, 2,1, '2025-02-12 16:00'),
(3, 3,1, '2025-06-06 09:00'),
(4, 7, 2,'2025-03-30 10:00'),
(5, 10,7, '2025-02-11 11:00'),
(6, 11, 7,'2025-02-03 13:00'),
(7, 23, 11,'2025-04-24 16:00'),
(8, 15,8, '2025-04-20 14:00'),
(9, 18,10, '2025-03-22 17:00'),
(10, 11, 7,'2025-03-05 11:00'),
(11, 11, 7,'2025-03-07 13:00'),
(12, 10, 7,'2025-03-06 10:00'),
(13, 10, 7,'2025-03-08 11:00'),
(14, 17, 9,'2025-04-19 10:00'),
(15, 22, 11,'2025-05-05 13:00'),
(16, 9, 5,'2025-05-09 16:00'),
(17, 12,8, '2025-05-11 15:00'),
(18, 4, 2,'2025-05-15 14:00');

SELECT * FROM visits;

INSERT INTO payments(visit_id, amount, payment_date, payment_method) VALUES
( 1, '20.00', '2025-02-14 11:30', 'banko_kortele'),
( 2, '25.00', '2025-02-12 17:40', 'grynais'),
( 3, '30.00', '2025-06-06 10:50', 'grynais'),
( 4, '20.00', '2025-03-30 11:00', 'banko_kortele'),
( 5, '10.00', '2025-02-11 11:45', 'banko_kortele'),
( 6, '5.00', '2025-02-03 13:40', 'banko_kortele'),
( 7, '30.00', '2025-04-24 19:15', 'grynais'),
( 8, '50.00', '2025-04-20 15:10', 'grynais'),
( 9, '25.00', '2025-03-22 19:20', 'banko_kortele'),
( 10, '5.00', '2025-03-05 12:00', 'banko_kortele'),
( 11, '5.00', '2025-03-07 13:30', 'grynais'),
( 12, '10.00', '2025-03-06 10:50', 'grynais'),
( 13, '10.00', '2025-03-08 12:00', 'grynais'),
( 14, '25.00', '2025-04-19 11:15', 'banko_kortele'),
( 15, '25.00', '2025-05-05 15:00', 'grynais'),
( 16, '25.00', '2025-05-09 18:10', 'grynais'),
( 17, '25.00', '2025-05-11 16:15', 'banko_kortele'),
( 18, '50.00', '2025-05-15 15:45', 'banko_kortele');

SELECT * FROM payments;

INSERT INTO trainings( training_name, employee_id, training_date, duration_hours, price) VALUES
( 'Vizazo_mokymai', 1, '2025-06-25', '44',200.00),
( 'Blakstienu_priauginimo', 5, '2025-07-20', '20', 150.00),
( 'Antakiu_permanento', 2, '2025-05-07', '30', 250.00),
( 'Keratino_Botekso_mokymai', 11, '2025-08-18', '36', 300.00),
( 'Nagu_priauginimo', 10, '2025-09-29', '24', 150.00),
( 'Elektroepiliacijos', 9, '2025-10-17', '40', 400.00);

SELECT * FROM trainings;

INSERT INTO reviews ( client_id, employee_id, visit_id, rating, review_date) VALUES
( 1, 1, 1, 5, '2025-02-15'),
( 3, 1, 3, 5, '2025-06-10'),
( 5, 7, 5, 5, '2025-02-11'),
( 7, 11, 7, 4, '2025-04-25'),
( 9, 10, 9, 4, '2025-03-22'),
( 11, 7, 11, 3, '2025-03-07'),
( 14, 9, 14, 5, '2025-04-19'),
( 16, 5, 16, 5, '2025-05-09'),
( 17, 8, 17, 5, '2025-05-15'),
( 18, 8, 18, 5, '2025-05-20');

SELECT * FROM reviews;

-- DARBUOTOJU UZDARBIS --
SELECT 
    e.first_name AS darbuotojo_vardas,
    e.last_name AS darbuotojo_pavarde,
    SUM(p.amount) AS uzdarbis
FROM employees e
LEFT JOIN services s ON s.employee_id = e.employee_id
LEFT JOIN visits v ON v.service_id = s.service_id
LEFT JOIN payments p ON p.visit_id = v.visit_id
GROUP BY e.employee_id
ORDER BY uzdarbis DESC;

-- KLIENTAI SU PASLAUGOMIS IR KAS ATLIKO PROCEDURA --
SELECT v.visit_id,
       c.first_name AS kliento_vardas,
       c.last_name AS kliento_pavarde,
       s.service_name AS paslauga,
       e.first_name AS meistro_vardas,
       e.last_name AS meistro_pavarde,
       v.visit_date
FROM visits v
 JOIN clients c ON v.client_id = c.client_id
 JOIN services s ON v.service_id = s.service_id
 JOIN employees e ON v.employee_id = e.employee_id
ORDER BY v.visit_date;

-- KIEK KARTU BUVO ATLIKTA PROCEDURA --
SELECT s.service_id,
       s.service_name AS paslauga,
       e.first_name AS darbuotojo_vardas,
       e.last_name AS darbuotojo_pavarde,
       COUNT(v.visit_id) AS visit_count
FROM services s
LEFT JOIN visits v ON s.service_id = v.service_id
JOIN employees e ON s.employee_id = e.employee_id
GROUP BY s.service_id, s.service_name, e.first_name, e.last_name
ORDER BY visit_count DESC;