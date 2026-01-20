-- ==================================================
--       MySQL tasks AdventureWorks2019_KPI 
-- ==================================================
-- 1. Apskaičiuok bendrą pardavimų sumą, atskirai online ir direct kanalams.
 
 USE adv;
SELECT
    CASE 
        WHEN OnlineOrderFlag = 1 THEN 'Online'
        ELSE 'Direct'
    END AS 'Kanalas',
    SUM(TotalDue) AS 'BendraPardavimųSuma'
FROM sales_salesorderheader
GROUP BY OnlineOrderFlag;

-- 2. Apskaičiuok vidutinę užsakymo vertę pagal pardavimo kanalą. 

SELECT
    CASE 
        WHEN OnlineOrderFlag = 1 THEN 'Online'
        ELSE 'Direct'
    END AS 'Kanalas',
    ROUND(AVG(TotalDue), 2) AS 'VidutinėUžsakymoVertė'
FROM sales_salesorderheader
GROUP BY OnlineOrderFlag;

-- 3. Apskaičiuok bendrą produktų pardavimo sumą (linetotal), suskirstytą pagal kanalą. 

SELECT
    CASE 
        WHEN h.OnlineOrderFlag = 1 THEN 'Online'
        ELSE 'Direct'
    END AS 'Kanalas',
    SUM(d.LineTotal) AS 'ProduktųPardavimoSuma'
FROM sales_salesorderheader h
JOIN sales_salesorderdetail d
    ON h.SalesOrderID = d.SalesOrderID
GROUP BY h.OnlineOrderFlag;

-- 4. Rask 5 labiausiai parduodamus produktus kiekviename kanale pagal kiekį.
 
 SELECT *
FROM (
    SELECT
        CASE 
            WHEN h.OnlineOrderFlag = 1 THEN 'Online'
            ELSE 'Direct'
        END AS 'Kanalas',
        p.Name AS 'Produktas',
        SUM(d.OrderQty) AS 'PardavimoKiekis',
        ROW_NUMBER() OVER (
            PARTITION BY h.OnlineOrderFlag
            ORDER BY SUM(d.OrderQty) DESC
        ) AS rn
    FROM sales_salesorderheader h
    JOIN sales_salesorderdetail d ON h.SalesOrderID = d.SalesOrderID
    JOIN production_product p ON d.ProductID = p.ProductID
    GROUP BY h.OnlineOrderFlag, p.Name
) t
WHERE rn <= 5;
 
-- 5. Rask klientus, kurie bent du kartus pirko online arba direct kanalu. 

SELECT
    CustomerID,
    CASE 
        WHEN OnlineOrderFlag = 1 THEN 'Online'
        ELSE 'Direct'
    END AS 'Kanalas',
    COUNT(*) AS 'UžsakymųSkaičius'
FROM sales_salesorderheader
GROUP BY CustomerID, OnlineOrderFlag
HAVING COUNT(*) >= 2;

-- 6. Naudojant CTE, rask tik online užsakymus, kurių suma viršija online užsakymų vidurkį.
 
 WITH OnlineOrders AS (
    SELECT *
    FROM sales_salesorderheader
    WHERE OnlineOrderFlag = 1
),
AvgOnline AS (
    SELECT AVG(TotalDue) AS avg_total
    FROM OnlineOrders
)
SELECT *
FROM OnlineOrders
WHERE TotalDue > (SELECT avg_total FROM AvgOnline);
 
-- 7. Rask visus produktus, kurie buvo bent kartą parduoti, ir apskaičiuok jų pelną 
-- (listprice - standardcost).
 
 SELECT DISTINCT
    p.ProductID,
    p.Name AS Produktas,
    (p.ListPrice - p.StandardCost) AS Pelnas
FROM production_product p
JOIN sales_salesorderdetail d
    ON p.ProductID = d.ProductID;
 
-- 8. Apskaičiuok kiekvieno mėnesio pardavimų sumą, atskirai pagal kanalą.
 
 SELECT
    YEAR(OrderDate) AS 'Metai',
    MONTH(OrderDate) AS 'Mėnuo',
    CASE 
        WHEN OnlineOrderFlag = 1 THEN 'Online'
        ELSE 'Direct'
    END AS Kanalas,
    SUM(TotalDue) AS 'PardavimųSuma'
FROM sales_salesorderheader
GROUP BY YEAR(OrderDate), MONTH(OrderDate), OnlineOrderFlag
ORDER BY Metai, Mėnuo;
 
-- 9. Apskaičiuok vidutinį pristatymo laiką (shipdate - orderdate) tik direct kanalui. 

SELECT
    ROUND(AVG(DATEDIFF(ShipDate, OrderDate)), 2)
        AS 'VidutinisPristatymoLaikas' 
FROM sales_salesorderheader
WHERE OnlineOrderFlag = 0
  AND ShipDate IS NOT NULL;

-- 10. Apskaičiuok, kiek skirtingų produktų buvo parduota bent kartą kiekviename kanale. 

SELECT
    CASE 
        WHEN h.OnlineOrderFlag = 1 THEN 'Online'
        ELSE 'Direct'
    END AS 'Kanalas',
    COUNT(DISTINCT d.ProductID) AS 'SkirtingųProduktųSkaičius'
FROM sales_salesorderheader h
JOIN sales_salesorderdetail d
    ON h.SalesOrderID = d.SalesOrderID
GROUP BY h.OnlineOrderFlag;

-- 11. Apskaičiuok bendrą pardavimų sumą pagal pardavimo teritoriją. 
-- (Naudoti JOIN tarp sales_salesorderheader ir sales_salesterritory)
 
 SELECT
    t.Name AS 'Teritorija',
    ROUND(SUM(h.TotalDue),2) AS 'PardavimųSuma'
FROM sales_salesorderheader h
JOIN sales_salesterritory t
    ON h.TerritoryID = t.TerritoryID
GROUP BY t.Name;
 
-- 12. Apskaičiuok online ir direct pardavimų sumą kiekvienai teritorijai atskirai. 
-- (Naudoti CASE su GROUP BY territory)
 
 SELECT
    t.Name AS Teritorija,
    SUM(CASE WHEN h.OnlineOrderFlag = 1 THEN h.TotalDue ELSE 0 END) AS Online_suma,
    SUM(CASE WHEN h.OnlineOrderFlag = 0 THEN h.TotalDue ELSE 0 END) AS Direct_suma
FROM sales_salesorderheader h
JOIN sales_salesterritory t
    ON h.TerritoryID = t.TerritoryID
GROUP BY t.Name;
 
-- 13. Rask teritorijas, kuriose vidutinė online užsakymo vertė viršija direct. 
-- (Naudoti subquery arba GROUP BY su CASE)
 
 SELECT
    t.Name AS 'Teritorija'
FROM sales_salesorderheader h
JOIN sales_salesterritory t
    ON h.TerritoryID = t.TerritoryID
GROUP BY t.Name
HAVING
    AVG(CASE WHEN h.OnlineOrderFlag = 1 THEN h.TotalDue END)
    >
    AVG(CASE WHEN h.OnlineOrderFlag = 0 THEN h.TotalDue END);
 
-- 14. Apskaičiuok vidutinį pristatymo laiką kiekvienoje teritorijoje (visiems 
-- užsakymams). (shipdate - orderdate)

SELECT
    t.Name AS Teritorija,
    ROUND(AVG(DATEDIFF(h.ShipDate, h.OrderDate)), 2)
        AS 'VidutinisPristatymoLaikas'
FROM sales_salesorderheader h
JOIN sales_salesterritory t
    ON h.TerritoryID = t.TerritoryID
WHERE h.ShipDate IS NOT NULL
GROUP BY t.Name;
