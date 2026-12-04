-- change the score of customer with ID 7 to 0 and update the country to UK

UPDATE customers
SET score = 0,
    country = 'UK'
WHERE id = 7

SELECT *
FROM customers
