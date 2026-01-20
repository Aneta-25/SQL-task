-- ================================================================================================================
--                                           FUNKCTION TASKS
-- ===============================================================================================================
-- 1. Raskite aktorių vardus, kurių pavardė prasideda raide „A“, ir pridėkite simbolių skaičių prie kiekvieno jų vardo. 

SELECT 
    first_name AS 'Vardas',
    last_name AS 'Pavardė',
    LENGTH(first_name) AS 'Simbolių_skaičius'
FROM
    actor
WHERE
    last_name LIKE 'A%';

-- 2. Apskaičiuokite kiekvieno kliento nuomos mokesčio vidurkį. 

SELECT 
    CONCAT(c.first_name, ' ', c.last_name) AS 'Kliento_vardas_pavardė',
    ROUND(AVG(p.amount),2) AS 'Nuomos_mokesčio_vidurkis'
FROM customer c
JOIN payment p ON c.customer_id = p.customer_id
GROUP BY kliento_vardas_pavardė;

-- 3. Sugrupuokite nuomas pagal metus ir mėnesį bei parodykite jų skaičių. 

SELECT 
    CONCAT(YEAR(rental_date),
            '-',
            MONTH(rental_date)) AS 'Nuomos_data',
    COUNT(*) AS 'Nuomos_kartai'
FROM rental
GROUP BY Nuomos_data;

-- 4. Parodykite klientų vardus su jų bendrais mokėjimais, apvalinant iki dviejų skaitmenų po kablelio. 

SELECT 
    CONCAT(c.first_name, ' ', c.last_name) AS 'Kliento_vardas_pavardė',
    ROUND(SUM(p.amount),2) AS 'Bendra_sumokėta_suma'
FROM customer c
JOIN payment p ON c.customer_id = p.customer_id
GROUP BY kliento_vardas_pavardė
ORDER BY bendra_sumokėta_suma DESC;

-- 5.  Rodyti kiekvieną filmą, id, pavadinimo pirmus 2 žodžius ir ar jo trukmė ilgesnė nei vidutinė (IF) 

SELECT 
    film_id,
    SUBSTRING_INDEX(title, ' ', 2) AS 'Pirmi_žodžiai',
    IF(length > (SELECT 
                AVG(length)
            FROM
                film),
        'Longer',
	IF(length = (SELECT 
                    AVG(length)
                FROM
                    film),
            'Equal',
            'Shorter')) AS 'Palyginimas'
FROM
    film;

-- 6. Išveskite visas kategorijas ir skaičių filmų, priklausančių kiekvienai kategorijai, bendrą pelną, vidutinį nuomos įkainį.  

SELECT 
    c.name AS 'Kategorija',
    COUNT(f.film_id) AS 'Filmai',
    SUM(p.amount) AS 'Pelnas',
    ROUND(AVG(f.rental_rate), 2) AS 'Vidutinis_nuomos_įkainis'
FROM film f
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
JOIN payment p ON r.rental_id = p.rental_id
GROUP BY c.name;

-- 7. Raskite visų nuomų, kurios įvyko darbo dienomis ir savaitgaliais, skaičių ir generuotas sumas 

SELECT 
    CASE
        WHEN DAYOFWEEK(r.rental_date) IN (1, 7) THEN 'Weekend'
		ELSE 'Weekday'
    END AS Dienos_tipas,
    COUNT(r.rental_id) AS 'Nuomos_skaičius',
    SUM(p.amount) AS 'Suma'
FROM payment p
JOIN rental r ON p.rental_id = r.rental_id
GROUP BY Dienos_tipas;

-- 8. Išveskite aktorius, kurių vardai yra ilgesni nei 6 simboliai. 

SELECT * FROM actor
WHERE LENGTH(first_name) > 6;

-- 9. Išveskite filmų pavadinimus kartu su jų kategorijomis, sudarytą viename stulpelyje. 

SELECT 
    CONCAT(f.title, ' - ', c.name) AS 'Filmai_Kategorija'
FROM film f
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id;

-- 10. Raskite aktoriaus pilną vardą ir kiek filmų jis (ji) suvaidino. 

SELECT 
    CONCAT(a.first_name, ' ', a.last_name) AS 'Aktorius',
    COUNT(f.film_id) AS 'Filmų_kiekis'
FROM film f
JOIN film_actor fa ON f.film_id = fa.film_id
JOIN actor a ON fa.actor_id = a.actor_id
GROUP BY Aktorius;

-- 11. Parodykite nuomų, kurios buvo grąžintos vėluojant 3 dienas ar daugiau, skaičių. 

SELECT
    r.rental_id  AS 'Nuomos_ID',
    r.rental_date  AS 'Išnuomota',
    DATE_ADD(
        r.rental_date,
        INTERVAL f.rental_duration DAY
    )    AS 'Reikėjo grąžinti',
    r.return_date AS 'Grąžinta',
    DATEDIFF(
        r.return_date,
        DATE_ADD(r.rental_date, INTERVAL f.rental_duration DAY)
    )  AS 'Vėlavimas_dienomis'
FROM rental r
JOIN inventory i 
    ON r.inventory_id = i.inventory_id
JOIN film f 
    ON i.film_id = f.film_id
WHERE r.return_date IS NOT NULL
  AND DATEDIFF(
        r.return_date,
        DATE_ADD(r.rental_date, INTERVAL f.rental_duration DAY)
      ) >= 3
ORDER BY Vėlavimas_dienomis DESC;
    
SELECT COUNT(*) AS veluojanciu_nuomu_sk
FROM rental r
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
WHERE DATEDIFF(r.return_date, r.rental_date) > f.rental_duration + 3;

-- 12. Raskite visų filmų pavadinimų raidžių skaičių vidurkį. 

SELECT 
    ROUND(AVG(CHAR_LENGTH(title)), 2) AS 'Vidutinis_pavadinimo_ilgis'
FROM film;

-- 13. Išveskite klientus, kurių vardai prasideda raide „M“, ir parodykite jų mokėjimų sumą. 

SELECT 
    CONCAT(c.first_name, ' ', c.last_name) AS 'Klientas',
    SUM(p.amount) AS 'Mokėjimo_suma'
FROM customer c
JOIN payment p ON c.customer_id = p.customer_id
WHERE
    LEFT(c.first_name, 1) = 'M'
GROUP BY Klientas;

-- 14. Parodykite filmų trukmes, sugrupuotas pagal intervalus (pvz., 0-60 min, 61-120 min ir t. t.). 

SELECT 
    CASE
        WHEN length BETWEEN 0 AND 60 THEN '0-60min'
        WHEN length BETWEEN 61 AND 120 THEN '61-120min'
        WHEN length BETWEEN 121 AND 180 THEN '121-180min'
        ELSE '181+ min'
    END AS 'Trukmė',
    COUNT(*) AS 'Filmai'
FROM film
GROUP BY Trukmė;

-- 16. Kiek nuomų atliko kiekvienas klientas (vardas pavardė sujungti) 

SELECT 
    CONCAT(c.first_name, ' ', c.last_name) AS 'Klientas',
    COUNT(r.rental_id)
FROM customer c
JOIN rental r ON c.customer_id = r.customer_id
GROUP BY Klientas;

-- 17. Priskirti klientui kategoriją pagal jų generuotas sumas (CASE)

SELECT 
    CONCAT(c.customer_id,
            ':',
            c.first_name,
            ' ',
            c.last_name) AS 'Klientas',
    SUM(p.amount) AS 'Suma',
    CASE
        WHEN SUM(p.amount) < 50 THEN 'Žemas'
        WHEN SUM(p.amount) BETWEEN 50 AND 150 THEN 'Vidutinis'
        ELSE 'Aukštas'
    END AS 'Kategorija'
FROM
    customer c
        JOIN
    payment p ON c.customer_id = p.customer_id
GROUP BY Klientas;

