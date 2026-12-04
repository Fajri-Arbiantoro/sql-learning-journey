-- Coding exercise, clean text with string functions
-- Newsletter export: clean display name, lowercase user name without spaces, country in capitals

SELECT
    id,
    TRIM(first_name) AS display_name,
    LOWER(TRIM(first_name)) AS user_name,
    UPPER(country) AS country_tag
FROM customers
WHERE TRIM(first_name) IN ('John', 'Georg', 'Martin')
ORDER BY display_name ASC;