-- ===================================================
--                  JOIN TASKS
-- ===================================================
-- 1. Raskite, kuriame filme vaidino daugiausia aktorių.
-- Rezultatas: Filmo pavadinimas ir aktorių skaičius.  
SELECT
  f.title AS filmo_pavadinimas,
  COUNT(fa.actor_id) AS aktoriu_skaicius
FROM film f
JOIN  film_actor fa ON f.film_id = fa.actor_id
GROUP BY f.title
ORDER BY aktoriu_skaicius DESC
LIMIT 5;

-- 2. Kiek kartų filmas „Academy Dinosaur“ buvo išnuomotas parduotuvėje, kurios ID yra 1? 
-- Rezultatas: Išnuomotų filmų skaičius. 
SELECT
   COUNT(r.rental_id) AS 'Išnuomotų _filmų_skaičius'
FROM film f
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
WHERE 
   f.title = 'Academy Dinosaur'
  AND i.store_id = 1;
   
-- 3. Išvardinkite trijų populiariausių filmų pavadinimus.
-- Rezultatas: Filmo pavadinimas, nuomos kartai.
SELECT 
   f.title,
   COUNT(r.rental_id) AS 'Nuomos_karta'
FROM film f
JOIN inventory i ON f.film_id = i.film_id
JOIN  rental r ON i.inventory_id = r.inventory_id
GROUP BY f.title
ORDER BY COUNT(r.rental_id) DESC
LIMIT 3;
    
-- 4. Suskaičiuokite, kiek filmų yra nusifilmavę aktoriai. 
-- Rezultatas: Filmų skaičius, aktoriaus vardas ir pavardė. 
-- Papildoma sąlyga: Pateikite 10 aktorių, nusifilmavusių daugiausiai filmų (Top 10).  
SELECT
    a.first_name AS Vardas,
    a.last_name AS Pavarde,
    COUNT(fa.film_id) AS filmu_skaicius
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
GROUP BY a.first_name,a.last_name
ORDER BY filmu_skaicius DESC
LIMIT 10;

-- 5. Suskaičiuokite, kiek yra kiekvieno žanro filmų ir kokia yra vidutinė kiekvieno žanro filmo trukmė.
-- Rezultatas: Filmų skaičius ir žanro pavadinimas.
-- Papildoma sąlyga: Rezultatus išrikiuokite pagal vidutinę filmo trukmę mažėjimo tvarka.  
 SELECT 
     c.name AS zanras,
  COUNT(f.film_id) AS filmu_skaicius,
     AVG(f.length) AS vidutine_filmo_trukme
FROM category c
JOIN film_category fc ON c.category_id = fc.category_id
JOIN film f ON fc.film_id = f.film_id
GROUP BY c.name
ORDER BY vidutine_filmo_trukme DESC;

-- 6. Pateikite filmus, kurių film_id reikšmė yra nuo 1 iki 5, ir juose vaidinusius aktorius.
-- Rezultatas: Filmo pavadinimas, aktoriaus vardas ir pavardė.
-- Papildoma sąlyga: Rezultatus išrikiuokite pagal filmo pavadinimą didėjimo tvarka ir pagal aktoriaus vardą bei pavardę mažėjimo tvarka.  
SELECT
   f.film_id,
   f.title,
   a.first_name AS aktoriaus_vardas,
   a.last_name AS aktoriaus_pavarde
FROM film f
JOIN film_actor fa ON f.film_id = fa.film_id
JOIN actor a ON fa.actor_id = a.actor_id
WHERE f.film_id BETWEEN 1 AND 5
ORDER BY
    f.title ASC,
    a.first_name DESC,
    a.last_name DESC;
    
-- 7. Suskaičiuokite, kiek kiekvienas klientas yra sumokėjęs už filmų nuomą.
-- Rezultatas: Kliento vardas, pavardė, adresas ir sumokėta suma. Papildoma sąlyga: Pateikite tik tuos klientus, kurie 
-- yra sumokėję 170 ar didesnę sumą. 
SELECT
    c.first_name AS kliento_vardas,
    c.last_name AS kliento_pavarde,
  SUM(p.amount) AS sumoketa_suma
FROM  customer c
JOIN   payment p ON c.customer_id = p.customer_id
GROUP BY c.first_name, c.last_name
ORDER BY sumoketa_suma DESC;

-- 8. Raskite, kiek filmų nusifilmavo kiekvienas aktorius, priklausomai nuo filmo žanro.
-- Rezultatas: Filmų skaičius, aktoriaus vardas ir pavardė, filmo žanras.
-- Papildoma sąlyga: Rezultatus išrikiuokite pagal aktoriaus vardą, pavardę ir filmo žanrą didėjimo tvarka.  
SELECT 
    a.first_name AS aktoriaus_vardas,
    a.last_name AS aktoriaus_pavarde,
    c.name AS zanras,
    COUNT(f.film_id) AS filmu_skaicius
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
JOIN film f ON fa.film_id = f.film_id
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
GROUP BY
     a.first_name,
     a.last_name,
     c.name
ORDER BY
  a.first_name ASC,
    a.last_name ASC,
    c.name ASC;
    
    -- 9. Išvardinkite lankytojus, kurie nuomavosi „sci-fi“ žanro filmus daugiau nei du kartus. 
-- Rezultatas: Lankytojo vardas, pavardė, nuomos kartai. Papildoma sąlyga: Rezultatus išrikiuokite 
-- pagal nuomos kartus didėjimo tvarka. 

SELECT
    payment_id,
    DATE(payment_date),
    amount
FROM payment
WHERE payment_date = (
    SELECT MAX(payment_date)
    FROM payment
)
ORDER BY amount DESC;

-- 10. Suskaičiuoti kiek yra kiekvieno žanro filmų. 
-- Rezultatas: filmų skaičius ir žanro pavadinimą. Rezultatą surikiuoti pagal filmų skaičių mažėjimo tvarka.
SELECT
    c.name AS zanras,
    COUNT(fc.film_id) AS filmu_kiekis
FROM category c
JOIN film_category fc ON c.category_id = fc.category_id
JOIN film f ON fc.film_id = f.film_id
GROUP BY c.name
ORDER BY filmu_kiekis DESC;

-- 11. Pateikti filmus ir juose vaidinusius aktorius. 
-- Rezultatas: filmo pavadinimas, aktoriaus vardas ir pavardė. Rezultate turi būti rodomi tik filmai, 
-- kurių identifikatoriaus (film_id) reikšmė yra nuo 1 iki 2. Duomenys rūšiuojami pagal filmo pavadinimą,
-- aktoriaus vardą ir pavardę didėjančia tvarka. 
SELECT
   f.title AS filmo_pavadinimas,
   a.first_name AS aktoriaus_vardas,
   a.last_name AS aktoriaus_pavarde
FROM  film f
JOIN film_actor fa ON f.film_id = fa.film_id
JOIN actor a ON fa.actor_id = a.actor_id
WHERE f.film_id BETWEEN 1 AND 2
ORDER BY
    f.title ASC,
    a.first_name ASC,
    a.last_name ASC;

-- 12. Suskaičiuoti, kiek filmų yra nusifilmavęs kiekvienas aktorius. 
-- Rezultatas: filmų skaičius, aktoriaus vardas, pavardė. Rezultatą surikiuoti pagal filmų skaičių 
-- mažėjančia tvarka ir pagal aktoriaus vardą didėjančia tvarka. 
SELECT
  a.actor_id,
  a.first_name AS vardas,
  a.last_name AS pavarde,
  COUNT(fa.film_id) AS filmu_kiekis
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
GROUP BY a.actor_id, a.first_name, a.last_name
ORDER BY filmu_kiekis DESC;