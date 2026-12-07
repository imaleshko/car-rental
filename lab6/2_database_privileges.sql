SELECT *
FROM car_rental.rental_agreements;

GRANT SELECT ON car_rental.* TO 'analyst'@'%';

GRANT SELECT, INSERT, UPDATE ON car_rental.* TO 'manager'@'192.168.65.1';

# SHOW GRANTS;

SHOW GRANTS FOR 'analyst'@'%';

SHOW GRANTS FOR 'manager'@'192.168.65.1';

REVOKE SELECT ON car_rental.* FROM 'analyst'@'%';

REVOKE SELECT, INSERT, UPDATE ON car_rental.* FROM 'manager'@'192.168.65.1';
