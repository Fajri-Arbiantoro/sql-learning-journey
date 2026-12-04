-- LOWER, converts all characters to lowercase
-- convert the first name to lowercase

SELECT
    LOWER(first_name) AS low_name
FROM customers

-- UPPER, converst all characters to uppercase
-- convert the first name to uppercase

SELECT 
    UPPER(first_name) AS up_name
FROM customers
    