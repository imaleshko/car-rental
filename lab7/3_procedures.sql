USE car_rental;

DROP PROCEDURE IF EXISTS search_car_by_condition_and_price;

DROP PROCEDURE IF EXISTS change_model_price;

DELIMITER $$

CREATE PROCEDURE search_car_by_condition_and_price(IN by_car_condition VARCHAR(20),
                                                   IN by_price_per_day DECIMAL(10, 2) UNSIGNED)
BEGIN
    SELECT *
    FROM cars AS c
             JOIN models AS m ON m.model_id = c.model_id
    WHERE c.car_condition = by_car_condition
      AND m.price_per_day <= by_price_per_day;
END $$

CREATE PROCEDURE change_model_price(IN make_to_update VARCHAR(20),
                                    IN name_to_update VARCHAR(20),
                                    IN new_price      DECIMAL(10, 2) UNSIGNED)
BEGIN
    UPDATE models
    SET price_per_day = new_price
    WHERE make = make_to_update
      AND name = name_to_update;

    SELECT * FROM models WHERE models.make = make_to_update AND name = name_to_update;
END $$

DELIMITER ;

CALL search_car_by_condition_and_price('Чудовий', 1500.00);

CALL change_model_price('Toyota', 'Corolla', 3500.00);
