-- Number functions
-- ROUND

SELECT
3.516 AS static,
ROUND(3.516,2) AS round_two,         -- after the comma, decides how many decimal places we want
ROUND(3.516,1) AS round_one,
ROUND(3.516,0) AS round_zero

-- ABS, returns absolute (positive) value of a number, removing any negatice sign

SELECT
-10 AS static,
ABS(-10) AS abs;