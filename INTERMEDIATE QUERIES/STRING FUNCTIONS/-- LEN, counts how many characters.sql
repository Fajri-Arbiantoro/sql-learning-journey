-- LEN, counts how many characters
-- calculate the length of each customer's first name

SELECT 
    first_name,
    LEN(first_name) AS characters
FROM customers