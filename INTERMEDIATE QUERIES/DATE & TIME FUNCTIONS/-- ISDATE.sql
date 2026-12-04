-- ISDATE
-- Checks if a value is a date
-- Returns 1 if the string value is a valid date or 0 if it's not a valid date (1 = TRUE, 0 = FALSE)
-- ISDATE(value)

-- Example

SELECT
ISDATE('123') AS DateCheck1,
ISDATE('2025-08-20') AS DateCheck2,
ISDATE('20-08-2025') AS DateCheck3,     -- this returns 0 because it is not a date, sql doesnt recognize the value if its not standard value
ISDATE('2025') AS DateCheck4,
ISDATE('08') AS DateCheck5;