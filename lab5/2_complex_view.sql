USE car_rental;

CREATE OR REPLACE VIEW body_stats AS
SELECT m.body,
       COUNT(m.model_id)    AS models_count,
       AVG(m.price_per_day) AS avg_price
FROM models AS m
GROUP BY m.body;

SELECT *
FROM body_stats;

SELECT *
FROM information_schema.views
WHERE table_name = 'body_stats';

CREATE OR REPLACE VIEW rental_amount AS
SELECT c.registration_plate,
       COUNT(ra.rental_agreement_id) AS rental_count
FROM cars AS c
         JOIN rental_agreements AS ra ON ra.car_id = c.car_id
GROUP BY c.registration_plate;

SELECT *
FROM rental_amount;

SELECT *
FROM information_schema.views
WHERE table_name = 'rental_amount';
