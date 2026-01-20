-- =========================================================================
--                              SUBQUERY TASK
-- ======================================================================
-- 1. Single-row subquery
-- Rask filmus, kurių trukmė didesnė už vidutinę visų filmų trukmę.

SELECT 
    film_id,
    title,
    length
FROM film
WHERE
    length > (SELECT 
	ROUND(AVG(length), 2)
FROM film); 

-- 2. Multi-row subquery (IN)
-- Rask klientus, kurių address_id naudojamas bent vienoje nuomoje.

SELECT 
    first_name, last_name
FROM
    customer
WHERE
    customer_id IN (SELECT DISTINCT
            c.customer_id
        FROM
            rental r
                JOIN
            customer c ON r.customer_id = c.customer_id);
-- 3. Correlated subquery (nuomų skaičius)
-- Rodyk kiekvieną klientą ir kiek nuomų jis atliko.

SELECT
    c.customer_id AS 'KlientoID',
    c.first_name  AS 'Vardas',
    c.last_name   AS 'Pavardė',
    (
        SELECT COUNT(*)
        FROM rental r
        WHERE r.customer_id = c.customer_id
    ) AS 'NuomųSkaičius'
FROM customer c
ORDER BY NuomųSkaičius DESC;

-- 4. Nested subquery (per kategoriją)
-- Rask filmus, kurie priklauso kategorijai „Comedy“.

SELECT
    f.film_id AS 'FilmoID',
    f.title AS 'FilmoPavadinimas'
FROM film f
WHERE f.film_id IN (
    SELECT fc.film_id
    FROM film_category fc
    WHERE fc.category_id = (
        SELECT c.category_id
        FROM category c
        WHERE c.name = 'Comedy'
    )
)
ORDER BY f.title;

-- 5. Scalar subquery (vidutinė trukmė)
-- Prie kiekvieno filmo parodyk vidutinę filmų trukmę.

SELECT
    f.film_id AS 'FilmoID',
    f.title AS 'FilmoPavadinimas',
    f.length AS 'FilmoTrukmė',
    (
        SELECT ROUND(AVG(length), 2)
        FROM film
    )               AS 'Vidutinė_filmų_trukmė'
FROM film f
ORDER BY f.title;

-- 6. EXISTS (correlated)
-- Rask klientus, kurie atliko bent vieną nuomą.

SELECT
    c.customer_id AS 'KlientoID',
    c.first_name  AS 'Vardas',
    c.last_name   AS 'Pavardė'
FROM customer c
WHERE EXISTS (
    SELECT 1
    FROM rental r
    WHERE r.customer_id = c.customer_id
)
ORDER BY c.last_name, c.first_name;

-- 7. CASE + subquery
-- Žymėk klientus pagal jų nuomų kiekį:
-- • daugiau nei 20 → 'VIP'
-- • 10–20 → 'Active'
-- • kitaip → 'New'

SELECT
    c.customer_id AS 'KlientoID',
    c.first_name  AS 'Vardas',
    c.last_name   AS 'Pavardė',
    r_stats.NuomuKiekis AS 'NuomųSkaičius',
    CASE
        WHEN r_stats.NuomuKiekis > 20 THEN 'VIP'
        WHEN r_stats.NuomuKiekis BETWEEN 10 AND 20 THEN 'Active'
        ELSE 'New'
    END AS 'KlientoTipas'
FROM customer c
JOIN (
    SELECT
        r.customer_id,
        COUNT(r.rental_id) AS 'NuomuKiekis'
    FROM rental r
    GROUP BY r.customer_id
) AS r_stats
    ON c.customer_id = r_stats.customer_id
ORDER BY r_stats.NuomuKiekis DESC;

-- 8. Subquery FROM dalyje (inline view)
-- Rask klientus, turinčius daugiau nei 15 nuomų.

SELECT
    c.customer_id AS 'KlientoID',
    c.first_name AS 'Vardas',
    c.last_name AS 'Pavardė',
    r_stats.nuomos_kiekis AS 'Nuomų_skaičius'
FROM (
    SELECT
        r.customer_id,
        COUNT(r.rental_id) AS nuomos_kiekis
    FROM rental r
    GROUP BY r.customer_id
) AS r_stats
JOIN customer c
    ON c.customer_id = r_stats.customer_id
WHERE r_stats.nuomos_kiekis > 15
ORDER BY r_stats.nuomos_kiekis DESC;

-- 9. Multi-row subquery su NOT IN
-- Rask filmus, kurie nepriklauso jokioms kategorijoms.

SELECT
    f.film_id AS 'Filmo_ID',
    f.title AS 'Filmo_pavadinimas'
FROM film f
WHERE f.film_id NOT IN (
    SELECT fc.film_id
    FROM film_category fc
)
ORDER BY f.title;

-- 10. Subquery + CAST – procentas
-- Suskaičiuok kiekvieno filmo nuomos procentą nuo visų nuomų, suapvalinti
-- iki 2 sk. po kablelio.

SELECT
    f.title AS 'Filmo_pavadinimas',
    COUNT(r.rental_id) AS 'Nuomų_skaičius',
    CAST(
        COUNT(r.rental_id) * 100.0 /
        (SELECT COUNT(*) FROM rental)
        AS DECIMAL(5,2)
    ) AS 'Nuomos_procentas'
FROM film f
JOIN inventory i 
    ON f.film_id = i.film_id
JOIN rental r 
    ON i.inventory_id = r.inventory_id
GROUP BY f.film_id, f.title
ORDER BY Nuomos_procentas DESC;