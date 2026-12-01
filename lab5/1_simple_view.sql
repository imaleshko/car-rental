USE car_rental;

CREATE OR REPLACE VIEW all_clients AS
SELECT first_name,
       last_name,
       patronymic,
       driving_licence_number,
       driving_licence_date_of_issue
FROM clients;

SELECT *
FROM all_clients;

SELECT *
FROM information_schema.views
WHERE table_name = 'all_clients';

CREATE OR REPLACE VIEW sedans AS
SELECT name,
       make,
       capacity,
       price_per_day
FROM models
WHERE body = 'sedan';

SELECT *
FROM sedans;

SELECT *
FROM information_schema.views
WHERE table_name = 'sedans';
