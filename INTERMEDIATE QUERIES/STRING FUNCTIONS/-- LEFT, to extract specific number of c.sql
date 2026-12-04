-- LEFT, to extract specific number of characters from the start 
-- RIGHT, to extract specific number of characters from the end
-- retrieve the first two characters of each first name

SELECT
    first_name,
    LEFT(TRIM(first_name),2) AS first_2characters
FROM customers;

-- retrieve the last two characters of each first name

SELECT
    first_name,
    RIGHT(first_name,2) AS last_2characters
FROM customers