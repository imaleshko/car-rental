SELECT agreement_duration_days, agreement_cost
FROM car_rental.rental_agreements;

GRANT SELECT (agreement_duration_days, agreement_cost) ON car_rental.rental_agreements TO 'analyst'@'%';

UPDATE car_rental.rental_agreements
SET agreement_cost = 1000
WHERE rental_agreement_id = 1;

GRANT SELECT (rental_agreement_id), UPDATE (agreement_cost) ON car_rental.rental_agreements TO 'manager'@'192.168.65.1';

SHOW GRANTS FOR 'analyst'@'%';

SHOW GRANTS FOR 'manager'@'192.168.65.1';

REVOKE SELECT (agreement_duration_days, agreement_cost) ON car_rental.rental_agreements FROM 'analyst'@'%';

REVOKE SELECT (rental_agreement_id), UPDATE (agreement_cost) ON car_rental.rental_agreements FROM 'manager'@'192.168.65.1';
