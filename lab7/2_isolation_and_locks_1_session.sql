USE car_rental;

START TRANSACTION;

UPDATE models
SET price_per_day = 2100
WHERE model_id = 1;

ROLLBACK;


START TRANSACTION;

UPDATE models
SET price_per_day = 2100
WHERE model_id = 1;

COMMIT;
