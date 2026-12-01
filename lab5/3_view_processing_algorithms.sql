USE car_rental;

CREATE OR REPLACE ALGORITHM = MERGE VIEW models_info AS
SELECT name,
       make,
       body
FROM models;

SELECT *
FROM models_info;

CREATE OR REPLACE ALGORITHM = MERGE VIEW perfect_cars AS
SELECT registration_plate,
       year_of_manufacture,
       colour,
       mileage
FROM cars
WHERE car_condition = 'Чудовий';

SELECT *
FROM perfect_cars;

CREATE OR REPLACE ALGORITHM = TEMPTABLE VIEW client_agreement_stats AS
SELECT client_id,
       COUNT(rental_agreement_id) AS agreements_count,
       SUM(agreement_cost)        AS cost_sum
FROM rental_agreements
GROUP BY client_id;

SELECT client_id, agreements_count, cost_sum
FROM client_agreement_stats;

CREATE OR REPLACE ALGORITHM = TEMPTABLE VIEW all_colours AS
SELECT DISTINCT colour
FROM cars;

SELECT *
FROM all_colours;
