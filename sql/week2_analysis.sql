-- Week 2: Business Intelligence SQL Analysis
-- Project: Bengaluru Traffic Analysis
-- Domain: AI-Enabled Business Intelligence

-- Query 1: Select all customers from USA
SELECT *
FROM Customer
WHERE Country = 'USA';


-- Query 2: Select customers from Canada
SELECT *
FROM Customer
WHERE Country = 'Canada';


-- Query 3: Arrange customers alphabetically
SELECT *
FROM Customer
ORDER BY FirstName ASC;


-- Query 4: Count customers in each country
SELECT Country, COUNT(*) AS Total_Customers
FROM Customer
GROUP BY Country;


-- Query 5: Calculate total spending of each customer
SELECT CustomerId, SUM(Total) AS Total_Spending
FROM Invoice
GROUP BY CustomerId;


-- Query 6: Calculate average track duration by genre
SELECT GenreId, AVG(Milliseconds) AS Average_Duration
FROM Track
GROUP BY GenreId;


-- Query 7: Find countries having more than 5 customers
SELECT Country, COUNT(*) AS Total_Customers
FROM Customer
GROUP BY Country
HAVING COUNT(*) > 5;


-- Query 8: Display customers with their invoice amounts
SELECT Customer.FirstName, Customer.LastName, Invoice.Total
FROM Customer
INNER JOIN Invoice
ON Customer.CustomerId = Invoice.CustomerId;


-- Query 9: Display artists with their albums
SELECT Artist.Name, Album.Title
FROM Artist
INNER JOIN Album
ON Artist.ArtistId = Album.ArtistId;


-- Query 10: Display all customers and their invoice IDs
SELECT Customer.FirstName, Customer.LastName, Invoice.InvoiceId
FROM Customer
LEFT JOIN Invoice
ON Customer.CustomerId = Invoice.CustomerId;


-- Query 11: Find customers having an invoice above 10
SELECT FirstName, LastName
FROM Customer
WHERE CustomerId IN (
    SELECT CustomerId
    FROM Invoice
    WHERE Total > 10
);

-- SQL Murder Mystery 


