-- Replace, replaces specific character with a new character
-- remove dashes from phone number

SELECT
'123-456-7890' AS phone,
REPLACE('123-456-7890', '-', '') AS new_phone;

-- replace file ext from txt to csv

SELECT
'report.txt' AS old_filename,
REPLACE('report.txt', '.txt', '.csv') AS new_filename
