-- Substring, extracts a part of string at a specified position
-- retrieve a list of customer's first name after removing the first character

SELECT
    first_name,
    SUBSTRING(TRIM(first_name), 2, LEN(first_name)) AS sub_name        -- using LEN as syntax to make it more dynamic
FROM customers
