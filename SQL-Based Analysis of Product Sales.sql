SELECT 
    t.Name AS TrackName,
    SUM(il.Quantity) AS Total_Sold,
    SUM(il.UnitPrice * il.Quantity) AS Revenue
FROM InvoiceLine il
JOIN Track t ON il.TrackId = t.TrackId
GROUP BY t.Name
ORDER BY Total_Sold DESC
LIMIT 10;

SELECT 
    c.Country,
    SUM(il.UnitPrice * il.Quantity) AS Revenue
FROM InvoiceLine il
JOIN Invoice i ON il.InvoiceId = i.InvoiceId
JOIN Customer c ON i.CustomerId = c.CustomerId
GROUP BY c.Country
ORDER BY Revenue DESC;

SELECT 
    strftime('%Y-%m', i.InvoiceDate) AS Month,
    SUM(il.UnitPrice * il.Quantity) AS Revenue
FROM InvoiceLine il
JOIN Invoice i ON il.InvoiceId = i.InvoiceId
GROUP BY Month
ORDER BY Month;

SELECT 
    Country,
    TrackName,
    Total_Sold
FROM (
    SELECT 
        c.Country,
        t.Name AS TrackName,
        SUM(il.Quantity) AS Total_Sold,
        ROW_NUMBER() OVER (PARTITION BY c.Country ORDER BY SUM(il.Quantity) DESC) AS rn
    FROM InvoiceLine il
    JOIN Invoice i ON il.InvoiceId = i.InvoiceId
    JOIN Customer c ON i.CustomerId = c.CustomerId
    JOIN Track t ON il.TrackId = t.TrackId
    GROUP BY c.Country, t.Name
) sub
WHERE rn = 1
ORDER BY Country;
