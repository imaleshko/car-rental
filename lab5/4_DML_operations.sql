USE car_rental;

SELECT client_id
FROM clients
WHERE last_name = 'Малешко';

INSERT INTO all_clients(first_name, last_name, patronymic, driving_licence_number, driving_licence_date_of_issue)
VALUES ('Іван', 'Малешко', 'Іванович', 'BXT123412', '2023-05-20');

SELECT client_id
FROM clients
WHERE last_name = 'Малешко';

SELECT model_id, body
FROM models
WHERE price_per_day < 1000;

UPDATE sedans
SET price_per_day = 1000
WHERE price_per_day < 1000;

SELECT model_id, body
FROM models
WHERE price_per_day < 1000;
