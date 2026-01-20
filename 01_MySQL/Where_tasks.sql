-- Tasks 41–54: WHERE practice (LT/EN)
-- Using Sakila sample database

-- 41
-- Topic: WHERE
-- LT: Gauti visų filmų, kurių reitingas "PG", pavadinimus, surūšiuotus pagal abėcėlę.
-- EN: Retrieve the titles of all films that have a rating of "PG" ordered alphabeticaly.

SELECT
 film_id,
 title,
 rating
FROM film
WHERE rating LIKE '%PG'
ORDER BY title asc;


-- 42 
-- Topic: WHERE
-- LT: Gauti visų 2005 m. įvykusių nuomos sandorių, surūšiuotų pagal inventoriaus ID, nuomos ID ir nuomos datas.
-- EN: Retrieve the rental IDs and rental dates for all rentals that took place in 2005 ordered by inventory id.

SELECT 
  rental_id,
  rental_date,
  inventory_id
FROM rental
WHERE YEAR(rental_date) = 2005
ORDER BY inventory_id, rental_id, rental_date;

-- 43
-- Topic: WHERE
-- LT: Pasirinkite visus filmus, turimus 2-ojoje parduotuvėje, ir surūšiuokite rezultatus pagal filmo ID.
-- EN: Select all the films which are stored in the 2nd store and order results by film id.

SELECT 
 film_id,
 title
FROM film
WHERE film_id IN (
    SELECT film_id
    FROM inventory
    WHERE store_id = 2
)
ORDER BY film_id;

-- 44
-- Topic: WHERE
-- LT: Gaukite visų filmų, kurių nuomos kaina yra 2,99 ir reitingas "PG", pavadinimus ir išrikiuokite rezultatus nuo ilgiausio filmo.
-- EN: Retrieve the titles of all films that have a rental rate of 2.99 and a rating of "PG" and order results from the longest movie.

SELECT
 title,
 rental_rate,
 rating
FROM film
WHERE rental_rate = 2.99
  AND rating = 'PG'
ORDER BY length desc;

-- 45
-- Topic: WHERE
-- LT: Apskaičiuokite vidutinę filmų, kurių reitingas "PG-13" ir nuomos trukmė ilgesnė nei 4 dienos, nuomos trukmę. Rezultatą pateikite kaip "Įvertinimas" ir "Vidutinė nuomos trukmė".
-- EN: Calculate the average rental duration for films in "PG-13" rating and a rental duration greater than 4 days. Present the result as "Rating" and "Average Rental Duration".

SELECT
  rating AS 'Įvertinimas',
  AVG(rental_duration) AS 'Vidutinė_nuomos_trukmė'
FROM film
WHERE rating = 'PG-13'
  AND rental_duration > 4;

-- 46 
-- Topic: WHERE
-- LT: Gaukite visų 2005 m. arba 2006 m. įvykusių nuomos sandorių nuomos ID ir nuomos datas ir surūšiuokite rezultatus nuo paskutinio atnaujinto.
-- EN: Retrieve the rental IDs and rental dates for all rentals that took place in 2005 or 2006 and order results from the last updated.

SELECT 
    rental_id,
    rental_date
FROM rental
WHERE YEAR(rental_date) IN (2005, 2006)
ORDER BY last_update DESC;

-- 47
-- Topic: WHERE
-- LT: Gaukite visų filmų pavadinimus, kurių nuomos kaina yra 2,99, reitingas "PG" ir trukmė trukmė nuo 120 iki 130 minučių arba nuomos mokestis 4,99 ir įvertinimas "R". Rezultatus surūšiuokite pagal išleidimo metus.
-- EN: Retrieve the titles of all films that have a rental rate of 2.99, a rating of "PG", and a length between 120 and 130 minutes or a rental rate of 4.99 and a rating of "R". Order results based on release year.

SELECT
 title,
 rental_rate,
 rating,
 length
FROM film 
WHERE ( rental_rate = 2.99
        AND rating = 'PG'
        AND length BETWEEN 120 AND 130)
	or
     ( rental_rate = 4.99
       AND rating = 'R');


-- 48
-- Topic: WHERE
-- LT: Pasirinkite visus adresus, kurių ID yra nuo 10 iki 50 ir yra nurodytas pašto kodas arba miesto ID yra vienas iš 500,502,555.
-- EN: Select all the addresses which has ID between 10 and 50 and postal code is supplied or city ID is either 500,502,555.

SELECT * FROM address
WHERE 
    (
        address_id BETWEEN 10 AND 50
        AND postal_code IS NOT NULL
    )
    OR city_id IN (500, 502, 555);

-- 49
-- Topic: WHERE
-- LT: Gaukite visų filmų, kurių nuomos mokestis yra 2,99, o trukmė - nuo 120 iki 130 minučių, pavadinimus. Parodykite rezultatus nuo brangiausiai keičiamų iki pigiausių.
-- EN: Retrieve the titles of all films that have a rental rate of 2.99 and a length between 120 and 130 minutes. Show results from the most expensive to replace to the least.

SELECT title
FROM film
WHERE rental_rate = 2.99
  AND length BETWEEN 120 AND 130
ORDER BY replacement_cost DESC;

-- 50
-- Topic: WHERE
-- LT: Pasirinkite visų filmų, kurių pavadinimas prasideda raide "A", pavadinimą ir aprašymą.
-- EN: Select the film title and description of all films where the title starts with the letter "A".

SELECT 
    title,
    description
FROM film
WHERE title LIKE 'A%';

-- 51
-- Topic: WHERE
-- LT: Pasirinkite visų klientų vardą ir pavardę, kurių pavardė baigiasi raide "son". Rezultatus surūšiuokite pagal pavardę nuo Z iki A.
-- EN: Select the customer first name and last name of all customers where the last name ends with "son". Order results by last name from Z to A.

SELECT 
    first_name,
    last_name
FROM customer
WHERE last_name LIKE '%son'
ORDER BY last_name DESC;

-- 52
-- Topic: WHERE
-- LT: Pasirinkite filmo pavadinimą ir nuomos mokestį (rental rate) visiems filmams, kurių reitingas nėra "R", o nuomos mokestis yra didesnis nei 2,00. Išrikiuokite rezultatus pagal nuomos mokestį nuo mažiausio.
-- EN: Select the film title and rental rate of all films where the rating is not "R" and the rental rate is greater than 2.00. Order results by rental rate from the lowest.

SELECT 
    title,
    rental_rate
FROM film
WHERE rating <> 'R'
  AND rental_rate > 2.00
ORDER BY rental_rate ASC;

-- 53 -- Keep for later
-- Topic: WHERE
-- LT: Pasirinkite filmo pavadinimą, išleidimo metus ir nuomos mokestį (rental rate) visiems filmams, kurių išleidimo metai visada yra ne 2005 m., o nuomos mokestis yra mažesnis nei 3,00 arba didesnis nei 5,00. Rezultatus surūšiuokite nuo didžiausios nuomos kainos ir abėcėlės tvarka pagal pavadinimą.
-- EN: Select the film title, release year, and rental rate of all films where the release year is always not 2005 and the rental rate is less than 3.00 or greater than 5.00. Order results from highest rental_rate and title alphabeticaly.

SELECT 
    title,
    release_year,
    rental_rate
FROM film
WHERE release_year <> 2005
  AND (rental_rate < 3.00 OR rental_rate > 5.00)
ORDER BY rental_rate DESC, title ASC;
