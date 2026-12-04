-- coding exercise

CREATE TABLE reviews (
    review_id INT NOT NULL,
    customer_id INT NOT NULL,
    review_date DATE NOT NULL,
    rating INT NOT NULL,
    comment VARCHAR(200),
    CONSTRAINT pk_reviews PRIMARY KEY (review_id)
);
INSERT INTO reviews (review_id, customer_id, review_date, rating, comment)
VALUES
    (1, 2, '2021-04-12', 5, 'Fast delivery, thank you'),
    (2, 3, '2021-06-25', 4, NULL),
    (3, 1, '2021-01-20', 2, 'The package arrived late');
SELECT *
FROM reviews
ORDER BY review_date DESC

