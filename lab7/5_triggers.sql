USE car_rental;

DROP TRIGGER IF EXISTS before_rental_agreements_insert;

DROP TRIGGER IF EXISTS after_rental_agreements_update;

DELIMITER $$

CREATE TRIGGER before_rental_agreements_insert
    BEFORE INSERT
    ON rental_agreements
    FOR EACH ROW
BEGIN
    SET new.agreement_cost =
        (SELECT price_per_day FROM models WHERE model_id = (SELECT model_id FROM cars WHERE car_id = new.car_id)) *
        new.agreement_duration_days;
END $$

CREATE TRIGGER after_rental_agreements_update
    AFTER UPDATE
    ON rental_agreements
    FOR EACH ROW
BEGIN
    IF old.return_date IS NULL AND new.return_date IS NOT NULL THEN

        UPDATE cars
        SET car_condition = 'В ремонті'
        WHERE car_id = new.car_id;
    END IF;
END $$

DELIMITER ;


INSERT INTO rental_agreements (client_id, car_id, agreement_date, agreement_duration_days, agreement_cost, return_date)
VALUES (1, 4, '2026-12-15', 5, 0, NULL);

SELECT *
FROM rental_agreements
ORDER BY rental_agreement_id DESC
LIMIT 1;


UPDATE rental_agreements
SET return_date = NULL
WHERE rental_agreement_id = 1;

UPDATE cars
SET car_condition = 'Чудовий'
WHERE car_id = 1;

UPDATE rental_agreements
SET return_date = '2026-12-20'
WHERE rental_agreement_id = 1;

SELECT *
FROM cars
WHERE car_id = 1;
