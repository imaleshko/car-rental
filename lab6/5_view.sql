CREATE OR REPLACE VIEW car_rental.ended_agreement AS
SELECT agreement_date, agreement_duration_days, agreement_cost
FROM car_rental.rental_agreements
WHERE return_date IS NOT NULL;

SELECT *
FROM car_rental.ended_agreement;

SELECT *
FROM car_rental.rental_agreements;

GRANT SELECT ON car_rental.ended_agreement TO 'analyst'@'%';

SHOW GRANTS FOR 'analyst'@'%';

REVOKE SELECT ON car_rental.ended_agreement FROM 'analyst'@'%';
