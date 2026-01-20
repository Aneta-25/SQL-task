-- =====================================================================
--       MySQL Intermediate Practice – Marketingo analizė
--            Duomenų bazė: AdventureWorks2019
-- =====================================================================
 
--  1 – Pigiausias produktas subkategorijoje (pricing / offer)
-- Parašyk SQL užklausą, kuri grąžintų produkto pavadinimą, katalogo kainą (ListPrice) ir ListPrice su alias „LeastExpensive“ tam produktui, kurio pardavimo kaina yra mažiausia pasirinktoje produkto subkategorijoje (ProductSubcategoryID = 37).
-- Naudojama lentelė: Production_Product
-- Reikalavimai:filtruoti pagal ProductSubcategoryID = 37
-- Teisingai nustatyti  pigiausią produktą (naudok MIN)

SELECT 
    Name AS ProductName,
    ListPrice,
    ListPrice AS LeastExpensive
FROM Production_Product
WHERE ProductSubcategoryID = 37
  AND ListPrice = (
      SELECT MIN(ListPrice)
      FROM Production_Product
      WHERE ProductSubcategoryID = 37
  )
  GROUP BY ProductName,ListPrice, LeastExpensive;
  
-- 2 – Produktų kainų segmentavimas 
-- Parašyk SQL užklausą, kuri klasifikuotų produktus toje pačioje subkategorijoje 
-- (ProductSubcategoryID = 37) į kainų segmentus. 
-- Naudojama lentelė: Production_Product 
-- Reikalavimai: 
-- Išvesti: produkto pavadinimą, ListPrice ir kainų segmentą 
-- CASE: 
-- < 20 → Budget 
-- 20–30 → Mid 
-- > 30 → Premium

SELECT
    Name AS ProductName,
    ROUND(ListPrice,2) AS ListPrice,
    CASE
        WHEN ListPrice < 20 THEN 'Budget'
        WHEN ListPrice BETWEEN 20 AND 30 THEN 'Mid'
        WHEN ListPrice > 30 THEN 'Premium'
    END AS PriceSegment
FROM Production_Product
WHERE ProductSubcategoryID = 37
ORDER BY ListPrice;
 
--  3 – Pardavimų kanalų palyginimas (verslo žvalgyba) 
-- Parašyk SQL užklausą, kuri parodytų, kiek užsakymų buvo atlikta kiekvienu pardavimo kanalu. 
-- Naudojama lentelė: Sales_SalesOrderHeader 
-- Reikalavimai: 
-- naudoti OnlineOrderFlag kanalų nustatymui (Online / Direct) 
-- išvesti pardavimo kanalą ir užsakymų skaičių (COUNT ir GROUP BY) 

SELECT
    CASE
        WHEN OnlineOrderFlag = 1 THEN 'Online'
        WHEN OnlineOrderFlag = 0 THEN 'Direct'
    END AS SalesChannel,
    COUNT(*) AS OrderCount
FROM Sales_SalesOrderHeader
GROUP BY
    CASE
        WHEN OnlineOrderFlag = 1 THEN 'Online'
        WHEN OnlineOrderFlag = 0 THEN 'Direct'
    END;

-- 4 – Sales channels pagal teritorijas (verslo žvalgyba) 
-- Kiek užsakymų buvo kiekvienoje teritorijoje per kiekvieną pardavimo kanalą. 
-- Naudojamos lentelės: Sales_SalesOrderHeader, Sales_SalesTerritory 
-- Reikalavimai: 
-- išvesti: teritorijos pavadinimą, pardavimo kanalą, užsakymų skaičių 
-- naudoti JOIN, CASE, COUNT, GROUP BY 

SELECT
    st.Name AS TerritoryName,
    CASE
        WHEN soh.OnlineOrderFlag = 1 THEN 'Online'
        WHEN soh.OnlineOrderFlag = 0 THEN 'Direct'
    END AS SalesChannel,
    COUNT(*) AS OrderCount
FROM Sales_SalesOrderHeader AS soh
JOIN Sales_SalesTerritory AS st
    ON soh.TerritoryID = st.TerritoryID
GROUP BY
    st.Name,
    CASE
        WHEN soh.OnlineOrderFlag = 1 THEN 'Online'
        WHEN soh.OnlineOrderFlag = 0 THEN 'Direct'
    END
ORDER BY
    st.Name,
    SalesChannel;

 -- 5 – apžvalginė marketingo ataskaita (mini BI report) 
-- Parašyk SQL užklausą, kuri sukurtų apžvalginę marketingo ataskaitą pagal teritorijas. 
-- Naudojamos lentelės: Sales_SalesOrderHeader, Sales_SalesTerritory 
-- Reikalavimai: 
-- išvesti: teritorijos pavadinimą, OrdersOnline (online užsakymų skaičių), OrdersDirect (direct 
-- užsakymų skaičių), TotalOrders, ChannelWinner – kuris kanalas dominuoja teritorijoje (Online, Direct, Equal) 
-- Naudoti SUM(CASE WHEN ...), GROUP BY, CASE

SELECT
    st.Name AS TerritoryName,
    SUM(CASE 
            WHEN soh.OnlineOrderFlag = 1 THEN 1 
            ELSE 0 
        END) AS OrdersOnline,
    SUM(CASE 
            WHEN soh.OnlineOrderFlag = 0 THEN 1 
            ELSE 0 
         END) AS OrdersDirect,
    COUNT(*) AS TotalOrders,
    CASE
        WHEN SUM(CASE WHEN soh.OnlineOrderFlag = 1 THEN 1 ELSE 0 END)
           > SUM(CASE WHEN soh.OnlineOrderFlag = 0 THEN 1 ELSE 0 END)
            THEN 'Online'
        WHEN SUM(CASE WHEN soh.OnlineOrderFlag = 1 THEN 1 ELSE 0 END)
           < SUM(CASE WHEN soh.OnlineOrderFlag = 0 THEN 1 ELSE 0 END)
            THEN 'Direct'
        ELSE 'Equal'
    END AS ChannelWinner
FROM Sales_SalesOrderHeader AS soh
JOIN Sales_SalesTerritory AS st
    ON soh.TerritoryID = st.TerritoryID
GROUP BY
    st.Name
ORDER BY
    st.Name;

-- 6 – Periodų analizė pagal kanalus (metai–mėnuo) 
-- Parašyk SQL užklausą, kuri parodytų metinius ir mėnesinius pardavimus pagal kanalus, naudojant TotalDue. 
-- Naudojama lentelė: Sales_SalesOrderHeader 
-- Reikalavimai: 
-- Išvesk stulpelius: OrderYear (metai), OrderMonth (mėnuo), SalesChannel (Online / Direct pagal OnlineOrderFlag), Orders (užsakymų skaičius), Revenue 
-- (SUM(TotalDue)) 
-- Naudoti funkcijas: YEAR(), MONTH(), CASE, COUNT(), SUM() 
-- Grupavimas: pagal metus, mėnesį ir kanalą 
-- Rikiavimas: pagal metus, mėnesį, kanalą

SELECT
    YEAR(OrderDate) AS OrderYear,
    MONTH(OrderDate) AS OrderMonth,
    CASE
        WHEN OnlineOrderFlag = 1 THEN 'Online'
        WHEN OnlineOrderFlag = 0 THEN 'Direct'
    END AS SalesChannel,
    COUNT(*) AS Orders,
    SUM(TotalDue) AS Revenue
FROM Sales_SalesOrderHeader
GROUP BY
    OrderYear,
    OrderMonth,
   SalesChannel
ORDER BY
    OrderYear,
    OrderMonth,
    SalesChannel;