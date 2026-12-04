-- coding exercise, The gift list: customers from Germany or the USA with a score of 500 or more, highest score first.

SELECT *
FROM customers
WHERE country IN ('Germany', 'USA') AND score >= 500
ORDER BY score DESC;

-- The support search: an r somewhere in the first name, a score from 500 to 900, highest score first.

SELECT *
FROM customers
WHERE first_name LIKE '%r%' 
    AND score BETWEEN 500 AND 900
ORDER BY score DESC