-- Q3 (10 pts)
-- What are the total number of unique customers for each state, ordered alphabetically by state?

SELECT State, COUNT(DISTINCT CustomerId) AS UniqueCustomers
FROM customers
WHERE State IS NOT NULL
GROUP BY State
ORDER BY State ASC;
