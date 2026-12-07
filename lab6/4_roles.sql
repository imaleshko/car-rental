CREATE ROLE IF NOT EXISTS 'vehicle_manager';

GRANT SELECT, INSERT, UPDATE ON car_rental.models TO 'vehicle_manager';

GRANT SELECT, INSERT, UPDATE ON car_rental.cars TO 'vehicle_manager';

SHOW GRANTS FOR 'vehicle_manager';

GRANT 'vehicle_manager' TO 'manager'@'192.168.65.1';

SELECT m.make, m.name, c.registration_plate
FROM car_rental.models AS m, car_rental.cars AS c
WHERE m.model_id = c.model_id;

# SET ROLE 'vehicle_manager';

SET DEFAULT ROLE 'vehicle_manager' TO 'manager'@'192.168.65.1';

REVOKE 'vehicle_manager' FROM 'manager'@'192.168.65.1';

DROP ROLE IF EXISTS 'vehicle_manager';
