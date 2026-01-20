-- SQL SAKILA Užduotys
USE sakila;

/* ==================== TOPIC: SELECT ==================== */

-- ID 1 | Topic: SELECT
-- LT: Pasirinkite visus filmo lentelės stulpelius ir eilutes.
-- EN: Select all columns and rows from the film table.

SELECT * FROM film;

-- ID 2 | Topic: SELECT
-- LT: Iš filmo lentelės pasirinkite tik pavadinimo ir aprašymo stulpelius.
-- EN: Select only the title and description columns from the film table.

SELECT
   title,
   description
FROM film;


-- ID 3 | Topic: SELECT
-- LT: Nuskaitykite klientų vardą, pavardę ir el. pašto adresą.
-- EN: Display customers name, last name and email.

SELECT
   first_name,
   last_name,
   email
FROM customer;


-- ID 4 | Topic: SELECT
-- LT: Nuskaitykite darbuotojo vartotojo vardą ir slaptažodį.
-- EN: Show employee username and password.

SELECT
   username,
   password
FROM staff;

-- ID 5 | Topic: SELECT
-- LT: Nuskaitykite visas kategorijas.
-- EN: Show all categories.

SELECT * FROM category;

/* ==================== TOPIC: ORDER BY ==================== */

-- ID 6 | Topic: ORDER BY
-- LT: Iš filmo lentelės pasirinkite tik pavadinimo ir nuomos mokesčio stulpelius, ir surūšiuokite rezultatus nuo mažiausio iki didžiausio.
-- EN: Select only the title and rental rate columns from the film table, and order the results from lowest to highest.

SELECT 
  title,
  rental_rate
FROM film
ORDER BY rental_rate asc;


-- ID 7 | Topic: ORDER BY
-- LT: Gaukite klientų sąrašą ir surūšiuokite juos abėcėlės tvarka pagal jų pavardes. Į rezultatą įtraukite šiuos stulpelius: customer_id, first_name, last_name.
-- EN: Retrieve the list of customers and sort them in alphabetical order by their last name. Include the following columns in the result: customer_id, first_name, last_name.

SELECT
  customer_id,
  first_name,
  last_name
FROM customer
ORDER BY last_name asc;

-- ID 8 | Topic: ORDER BY
-- LT: Gaukite filmų sąrašą ir surūšiuokite juos mažėjančia tvarka pagal jų nuomos trukmę. Rezultate rodykite filmo_id, pavadinimą ir nuomos trukmę.
-- EN: Retrieve the list of films and sort them in descending order based on their rental duration. Display the film_id, title, and rental_duration in the result.

SELECT 
  film_id,
  title,
  rental_duration
FROM film
ORDER BY rental_duration desc;

-- ID 9 | Topic: ORDER BY
-- LT: Gaukite klientų sąrašą ir surūšiuokite juos pirmiausia pagal jų pavardes didėjančia tvarka, ir tada pagal vardą mažėjančia tvarka.
-- EN: Retrieve the list of customers and sort them first by their last name in ascending order, and then by their first name in descending order. Include the customer_id, first_name, and last_name columns in the result.

SELECT
  customer_id,
  first_name,
  last_name
FROM customer
ORDER BY last_name asc,first_name desc;

-- ID 10 | Topic: ORDER BY
-- LT: Gaukite filmų sąrašą ir surūšiuokite juos pirmiausia pagal išleidimo metus mažėjančia tvarka, ir tada pagal jų pavadinimą didėjančia tvarka. Rezultate rodykite filmo_id, pavadinimą ir išleidimo_metus.
-- EN: Retrieve the list of films and sort them first by their release year in descending order, and then by their title in ascending order. Display the film_id, title, and release_year in the result.

SELECT
   film_id,
   title,
   release_year
FROM film
ORDER BY release_year desc, title asc;

/* ==================== TOPIC: LIMIT ==================== */

-- ID 11 | Topic: LIMIT
-- LT: Iš filmų lentelės pasirinkite pirmuosius 10 filmų, surūšiuotų pagal filmo ID.
-- EN: Select the first 10 films from the film table, ordered by film ID.

SELECT
  film_id,
  title
FROM film
ORDER BY film_id asc
LIMIT 10;

-- ID 12 | Topic: LIMIT
-- LT: Gaukite 5 daugiausiai pajamų surinkusius filmus. Rezultate rodykite filmo ID, pavadinimą ir nuomos kainą.
-- EN: Retrieve the top 5 highest-grossing films. Display the film ID, title, and rental rate in the result.

SELECT
  film_id,
  title,
  rental_rate
FROM film 
ORDER BY rental_rate desc
LIMIT 5;

-- ID 13 | Topic: LIMIT
-- LT: Ištraukite 10 seniausių filmų. Rezultate rodyti filmo ID, pavadinimą ir išleidimo metus.
-- EN: Retrieve the 10 oldest films. Display the film ID, title, and release year in the result.

SELECT
 film_id,
 title,
 release_year
FROM film
ORDER BY release_year asc
LIMIT 10;

-- ID 14 | Topic: LIMIT
-- LT: Ištraukite 3 paskutinius pridėtus klientus. Rodyti kliento ID, vardą ir pavardę, pavardę ir sukūrimo datą.
-- EN: Retrieve the 3 most recently added customers. Display the customer ID, first name, last name, and creation date in the result.

SELECT
  customer_id,
  first_name,
  last_name,
  create_date
FROM customer
ORDER BY create_date DESC
LIMIT 3;

-- ID 15 | Topic: LIMIT
-- LT: Gaukite 7 didžiausius pakeitimo sąnaudų (replacement cost) filmus. Rezultate rodomas filmo ID, pavadinimas ir pakeitimo kaina.
-- EN: Retrieve the 7 highest replacement cost films. Display the film ID, title, and replacement cost in the result.

SELECT
 film_id,
 title,
 replacement_cost
FROM film
ORDER BY replacement_cost DESC
LIMIT 7;

/* ==================== TOPIC: DISTINCT ==================== */

-- ID 16 | Topic: DISTINCT
-- LT: Gaukite unikalius filmų reitingus ir surūšiuokite juos abėcėlės tvarka.
-- EN: Retrieve the unique ratings of films available and sort them in alphabetical order.

SELECT distinct
  rating
FROM film
ORDER BY rating asc;


-- ID 17 | Topic: DISTINCT
-- LT: Gaukite unikalius aktorių vardus iš duomenų bazės ir surūšiuokite juos atvirkštine abėcėlės tvarka.
-- EN: Retrieve the unique actors' first names from the database and sort them in reverse alphabetical order.

SELECT distinct
 first_name,
 last_name
FROM actor
ORDER BY first_name desc;

-- ID 18 | Topic: DISTINCT
-- LT: Gaukite skirtingas filmų nuomos trukmes ir surūšiuokite jas didėjančia tvarka.
-- EN: Retrieve the distinct rental durations of films and sort them in ascending order.

SELECT distinct
 rental_duration
FROM film
ORDER BY rental_duration asc;

-- ID 19 | Topic: DISTINCT
-- LT: Gaukite unikalius klientų el. laiškus iš duomenų bazės ir surūšiuokite juos abėcėlės tvarka.
-- EN: Retrieve the unique customer emails from the database and sort them in alphabetical order.

SELECT distinct
 email
FROM customer
ORDER BY email asc;

-- ID 20 | Topic: DISTINCT
-- LT: Gauti skirtingas mokėjimų sumas iš mokėjimų lentelės ir surūšiuoti jas mažėjančia tvarka.
-- EN: Retrieve the distinct payment amounts from the payment table and sort them in descending order.

SELECT distinct
 amount
FROM payment
ORDER BY amount desc;

/* ==================== TOPIC: ALIAS ==================== */

-- ID 21 | Topic: ALIAS
-- LT: Pasirinkite ir pervadinkite stulpelį "first_name" į "Customer First Name".
-- EN: Select and rename the "first_name" column to "Customer First Name".

SELECT
 first_name AS 'Customer_first_name',
 last_name AS 'Customer_last_name'
FROM customer;

-- ID 22 | Topic: ALIAS
-- LT: Pervadinkite stulpelį "last_name" į "Customer Last Name" ir stulpelį "email" į "Customer Email".
-- EN: Rename the "last_name" column to "Customer Last Name" and the "email" column to "Customer Email".

SELECT
 first_name AS 'Customer_first_name',
 last_name AS 'Customer_last_name',
 email AS 'Customer_email'
FROM customer;

-- ID 23 | Topic: ALIAS
-- LT: Pervadinkite stulpelį "title" į "Film Title", o stulpelį "description" - į "Film Description" ir rodykite tik pirmuosius 10 rezultatų.
-- EN: Rename the "title" column to "Film Title" and the "description" column to "Film Description", and only display the first 10 results.

SELECT
 title AS 'Film_title',
 description AS 'Film_description'
FROM film
LIMIT 10;

-- ID 24 | Topic: ALIAS
-- LT: Gauti skirtingas klientų pavardes ir atitinkamus el. pašto adresus kaip "Customer Email", surūšiuokite juos abėcėlės tvarka pagal pavardę ir apribokite rezultatą iki 5 įrašų.
-- EN: Retrieve the distinct last names of customers and their corresponding email addresses as "Customer Email", and sort them in alphabetical order by the last name and limit the result to 5 records.

SELECT distinct
 last_name AS 'Customer_last_name',
 email AS 'Customer_email'
FROM customer
ORDER BY last_name asc
LIMIT 5;

-- ID 25 | Topic: ALIAS
-- LT: Gaukite filmo pavadinimą, išleidimo metus ir filmų nuomos trukmę. Pateikite lentelės slapyvardį "f" ir stulpelių slapyvardžius "Title", "Year" ir "Duration". Rezultatus surūšiuokite didėjančia tvarka pagal filmo pavadinimą ir apribokite išvestį tik iki 10 įrašų.
-- EN: Retrieve the film title, release year, and rental duration of films. Provide an alias for the table as "f" and aliases for the columns as "Title", "Year", and "Duration". Sort the results in ascending order based on the film title and limit the output to only 10 records.

SELECT
 f.title AS 'Title',
 f.release_year AS 'Year',
 f.rental_duration AS 'Duration'
FROM film AS f
ORDER BY f.title asc
LIMIT 10;

/* ==================== TOPIC: FUNCTIONS ==================== */

-- ID 26 | Topic: FUNCTIONS
-- LT: Suskaičiuokite klientų skaičių klientų lentelėje.
-- EN: Count the number of customers in the customer table.

select 
 COUNT(*) AS 'Customer_count'
 FROM customer;

-- ID 27 | Topic: FUNCTIONS
-- LT: Raskite adresų skaičių adresų lentelėje, kurių stulpelyje address2 yra NULL reikšmė ir adresų, kurių stulpelyje address2 nėra NULL, skaičių.
-- EN: Find the number of addresses in the address table that have a NULL value in the address2 column and the number of addresses with a non-NULL address2.

SELECT
    COUNT(CASE WHEN address2 IS NULL THEN 1 END) AS address2_null_count,
    COUNT(CASE WHEN address2 IS NOT NULL THEN 1 END) AS address2_not_null_count
FROM address;

-- ID 28 | Topic: FUNCTIONS
-- LT: Raskite didžiausią kada nors įvykusį mokėjimą.
-- EN: Find the maximum payment ever happened.

SELECT MAX(amount) AS max_payment
FROM payment;

-- ID 29 | Topic: FUNCTIONS
-- LT: Raskite vidutinę visų filmų keitimo kainą, įskaitant tuos filmus, kurių "replacement_cost" stulpelyje yra NULL reikšmė.
-- EN: Find the average replacement cost of all films in the film table, including those that have a NULL value in the "replacement_cost" column.

SELECT AVG(COALESCE(replacement_cost, 0)) AS avg_replacement_cost
FROM film;

-- ID 30 | Topic: FUNCTIONS
-- LT: Apskaičiuokite bendrą visų filmų, pateiktų filmų lentelėje, ilgį.
-- EN: Calculate the total length of all films in the film table.

SELECT SUM(length) AS total_film_length
FROM film;

-- ID 31 | Topic: FUNCTIONS
-- LT: Parašykite SQL užklausą, kad apskaičiuotumėte visų nuomos sumų sumą. Rezultatą pateikite kaip "Bendra mokėjimo suma".
-- EN: Write an SQL query to calculate the sum of payment amounts for all rentals. Present the result as "Total Payment Amount".

SELECT SUM(amount) AS 'Bendra_mokejimo_suma'
FROM payment;

-- ID 32 | Topic: FUNCTIONS
-- LT: Konvertuoti visus filmų lentelės pavadinimus į didžiąsias raides.
-- EN: Convert all titles in the film table to uppercase.

SELECT 
 UPPER(title) AS 'Title'
from film;

-- ID 33 | Topic: FUNCTIONS
-- LT: Sujunkite kiekvieno kliento vardą ir pavardę iš lentelės "Klientai" į vieną eilutę, atskiriamą tarpu.
-- EN: Combine the first name and last name of each customer in the customer table into a single string, separated by a space.

SELECT 
 concat(first_name, ' ', last_name) AS 'Full_name'
FROM customer;

-- ID 34 | Topic: FUNCTIONS
-- LT: Sujunkite kiekvieno filmo pavadinimą ir aprašymą filmo lentelėje į vieną eilutę, pavadinimą ir aprašymą atskirti dvitaškiu.
-- EN: Combine the title and description of each film in the film table into a single string, with the title and description separated by a colon.

SELECT CONCAT(title, ': ', description) AS title_description
FROM film;

-- ID 35 | Topic: FUNCTIONS
-- LT: Sujunkite klientų lentelėje esančių klientų vardus ir pavardes į vieną eilutę, su didžiąja raide užrašytu vardu ir mažąja raide užrašyta pavarde.
-- EN: Combine the first and last names of customers in the customer table into a single string, with the first name in uppercase and the last name in lowercase.

SELECT 
    CONCAT(UPPER(first_name), ' ', LOWER(last_name)) AS full_name
FROM customer;

-- =========================================================================================================================================
-- =========================================================================================================================================

-- 1. -- Optional -- Kombinuotas filtravimas 
-- Raskite visus filmus, kurių trukmė ilgesnė nei 120 min, 
-- nepriklauso kategorijai „Documentary“ (film.description) 
-- (HINT: film.description NOT LIKE '%Documentary%' )
-- ir kurių nuomos kaina viršija 2.99. (film.description)
-- Naudokite WHERE, AND, NOT.

SELECT
 title,
 length,
 description,
 rental_rate
FROM film
WHERE length > 120 
   AND description not LIKE '%Documentary%'
   AND rental_rate > 2.99;
 
   
-- 2. Rikiavimas pagal kelis kriterijus
-- Išveskite 10 naujausių filmų, kurių trukmė virš 100 min, 
-- rikiuotus pagal išleidimo metus mažėjančia, pavadinimą abėcėlės tvarka.
-- Naudokite ORDER BY, LIMIT.

SELECT
 title,
 length,
 release_year
FROM film
WHERE length > 100
ORDER BY release_year desc,
         title asc
LIMIT 10;
   
   
-- 3. Alias’ai ir išraiškos
-- Sudarykite užklausą, kuri išveda client customer_id viename stulpelyje bei jų nuomos sumą eurais (amount), 
-- su stulpelio pavadinimu as Kliento_idenfikacija ir Nuoma_Eur (payment lentelė)
-- Naudokite CONCAT AS Alias sukurti naujam stulpelio pavadinimaui ataskaitoje

SELECT
	CONCAT(customer_id, '   kaina ',amount, ' eur') AS 'Kliento_idenfikacija ir Nuoma_Eur'
FROM payment;

-- 4. LIKE ir simbolių filtrai

-- Išveskite visus filmus, kurių pavadinime yra žodis „Love“ arba baigiasi raide „r“.
-- Naudokite LIKE, % ir WHERE.

SELECT 
  title
FROM film
WHERE title LIKE '%Love%'
   OR title LIKE '%r';

-- Optional--
-- 5. Subužklausa su IN* Where nukreipia i kitą lentelės listą.
-- Raskite visus filmus, kurių language_id yra tarp tų kalbų, 
-- kurios egzistuoja language lentelėje ir turi filmo pavadinimą trumpesnį nei 10 simbolių. 

SELECT * FROM film
WHERE language_id IN (
    SELECT language_id
    FROM language
)
AND LENGTH(title) < 10;

-- =====================================================================================================================================
-- =====================================================================================================================================