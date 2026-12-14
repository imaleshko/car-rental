USE car_rental;

DROP FUNCTION IF EXISTS model_name;

DROP FUNCTION IF EXISTS discount_price;

DELIMITER $$

CREATE FUNCTION model_name(make VARCHAR(20), name VARCHAR(20))
    RETURNS VARCHAR(50)
    DETERMINISTIC
BEGIN
    RETURN CONCAT(make, ' ', name);
END $$

CREATE FUNCTION discount_price(price_per_day DECIMAL(10, 2) UNSIGNED, percentage SMALLINT UNSIGNED)
    RETURNS DECIMAL(10, 2) UNSIGNED
    DETERMINISTIC
BEGIN
    RETURN price_per_day * (100 - percentage) / 100;
END $$

DELIMITER ;

SELECT model_name(make, name) AS model
FROM models
WHERE price_per_day > 2000;

INSERT INTO rental_agreements (client_id, car_id, agreement_date, agreement_duration_days, agreement_cost, return_date)
VALUES (1,
        1,
        '2026-12-12',
        10,
        discount_price((SELECT price_per_day FROM models WHERE model_id = 1), 15) * 10,
        NULL);

SELECT *
FROM rental_agreements;
