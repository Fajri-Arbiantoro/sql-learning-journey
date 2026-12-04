-- TRIM, removes leading and trailing spaces
-- find customers whose first name contains leading or trailing spaces

-- to check whether extra spaces is available

SELECT
    first_name
FROM customers
WHERE first_name != TRIM(first_name)

-- other way

SELECT
    first_name,
    LEN(first_name) AS len_name,
    LEN(TRIM(first_name)) AS len_trim_name,
    LEN(first_name) - LEN(TRIM(first_name)) AS flag
FROM customers

-- more complicated way

SELECT
    first_name,
    LEN(first_name) AS len_name,
    LEN(TRIM(first_name)) AS len_trim_name,
    LEN(first_name) - LEN(TRIM(first_name)) AS flag
FROM customers
WHERE LEN(first_name) != LEN(TRIM(first_name))