USE car_rental;

START TRANSACTION;

INSERT INTO clients(first_name, last_name, patronymic, driving_licence_number, driving_licence_date_of_issue)
VALUES ('Адам', 'Розум', 'Омелянович', 'АА2234ZB', '2026-12-10');

INSERT INTO rental_agreements(client_id, car_id, agreement_date, agreement_duration_days, agreement_cost, return_date)
VALUES ((SELECT client_id
         FROM clients
         WHERE first_name = 'Адам'
           AND last_name = 'Розум'
           AND patronymic = 'Омелянович'
           AND driving_licence_number = 'АА2234ZB'),
        5,
        '2026-12-14',
        10,
        (SELECT price_per_day * 10 FROM models WHERE model_id = 5),
        NULL);

COMMIT;

SELECT *
FROM clients
WHERE first_name = 'Адам'
  AND last_name = 'Розум'
  AND patronymic = 'Омелянович'
  AND driving_licence_number = 'АА2234ZB';

SELECT *
FROM rental_agreements
WHERE client_id = (SELECT client_id
                   FROM clients
                   WHERE first_name = 'Адам'
                     AND last_name = 'Розум'
                     AND patronymic = 'Омелянович'
                     AND driving_licence_number = 'АА2234ZB');


START TRANSACTION;

INSERT INTO clients(first_name, last_name, patronymic, driving_licence_number, driving_licence_date_of_issue)
VALUES ('Даніель', 'Киріяк', 'Йосипович', 'АА4534ZB', '2026-12-11');

INSERT INTO rental_agreements(client_id, car_id, agreement_date, agreement_duration_days, agreement_cost, return_date)
VALUES ((SELECT client_id
         FROM clients
         WHERE first_name = 'Даніель'
           AND last_name = 'Киріяк'
           AND patronymic = 'Йосипович'
           AND driving_licence_number = 'АА4534ZB'),
        5,
        '2026-12-19',
        1000,
        (SELECT price_per_day FROM models WHERE model_id = 5),
        NULL);

ROLLBACK;

SELECT *
FROM clients
WHERE first_name = 'Даніель'
  AND last_name = 'Киріяк'
  AND patronymic = 'Йосипович'
  AND driving_licence_number = 'АА4534ZB';

SELECT *
FROM rental_agreements
WHERE client_id = (SELECT client_id
                   FROM clients
                   WHERE first_name = 'Даніель'
                     AND last_name = 'Киріяк'
                     AND patronymic = 'Йосипович'
                     AND driving_licence_number = 'АА4534ZB');
