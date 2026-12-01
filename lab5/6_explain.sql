USE car_rental;

SET explain_format = 'TRADITIONAL';

EXPLAIN
SELECT *
FROM models
WHERE name = 'Camry';

EXPLAIN
SELECT *
FROM models
WHERE make = 'Toyota';

EXPLAIN
SELECT *
FROM models
WHERE body = 'sedan';

EXPLAIN
SELECT *
FROM cars
WHERE model_id = (SELECT model_id
                  FROM models
                  WHERE name = 'Camry');
