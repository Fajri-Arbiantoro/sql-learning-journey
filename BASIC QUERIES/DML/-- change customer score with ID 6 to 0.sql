-- change customer score with ID 6 to 0

UPDATE customers 
SET score = 0
WHERE id = 6


-- this is a safeguard just to make sure i targeted the right row
/* SELECT *
FROM customers 
WHERE id = 6 */

 SELECT *
 FROM customers