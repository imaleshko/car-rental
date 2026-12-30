# Проєктування баз даних та експертних систем

Лабораторні роботи з дисципліни "Проєктування баз даних та експертних систем"

## Схема БД

Основні таблиці (визначені в [`lab1/1_create.sql`](./lab1/1_create.sql)):

- `clients` — клієнти (ПІБ, номер і дата видачі посвідчення водія)
- `models` — моделі авто (назва, марка, місткість, ціна за день оренди, тип кузова)
- `cars` — автомобілі (номер, рік випуску, колір, стан, пробіг, зовнішній ключ на `models`)
- `rental_agreements` — договори оренди (клієнт, автомобіль, дата укладення, тривалість у днях, вартість, дата повернення)

## Структура

| Лабораторна      | Тема                                                                  | Зміст                                                                                                                                                                                                                                                                            |
|------------------|-----------------------------------------------------------------------|----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| [`lab1`](./lab1) | Створення БД                                                          | створення БД `car_rental` і 4 таблиць (`PK`, `FK`, `CHECK`, `ENUM`, `UNIQUE`, `DEFAULT`), `INSERT`, `SELECT`, `ALTER TABLE`, `UPDATE`, `DELETE`                                                                                                                                  |
| [`lab2`](./lab2) | Побудова найпростіших запитів до БД                                   | `SELECT` із `DISTINCT`, `IN` / `NOT IN`, `BETWEEN`, `LIKE`, `REGEXP`, `IS NULL` / `IS NOT NULL`, `ORDER BY` (зростання, спадання, кілька стовпців), `LIMIT`, `OFFSET`                                                                                                            |
| [`lab3`](./lab3) | Агрегатні функції і підзапити                                         | `AVG`, `COUNT`, `MIN`, `MAX`, `SUM` (`DISTINCT` / `ALL`), `GROUP BY` і `HAVING`, корельовані й некорельовані підзапити, підзапити в `SELECT` / `INSERT` / `UPDATE` / `DELETE`, `EXISTS` / `NOT EXISTS`                                                                           |
| [`lab4`](./lab4) | З'єднання таблиць                                                     | неявне з'єднання (2 і 3 таблиці), `INNER JOIN` (2 і 3 таблиці), `LEFT OUTER JOIN`, `RIGHT OUTER JOIN`, `UNION` / `UNION ALL` (з таблицею `booking_agreements`)                                                                                                                   |
| [`lab5`](./lab5) | View, індекси та аналіз ефективності запитів                          | прості (`all_clients`, `sedans`) і складні (`body_stats`, `rental_amount`) `VIEW`, `information_schema.views`, алгоритми `MERGE` / `TEMPTABLE`, DML через `VIEW`, індекси (`INDEX`, `UNIQUE`, складений), `EXPLAIN`                                                              |
| [`lab6`](./lab6) | Користувачі, ролі, права доступу, резервне копіювання                 | користувачі (`worker`, `manager`, `analyst`), `GRANT` / `REVOKE` (БД, таблиці, стовпці), роль `vehicle_manager`, обмеження доступу через `VIEW` (`ended_agreement`), дампи `mysqldump` ([`6_dumps`](./lab6/6_dumps)) і відновлення                                               |
| [`lab7`](./lab7) | Транзакції, блокування, ізоляція, процедури, функції, тригери в MySQL | транзакції (`COMMIT`, `ROLLBACK`), 4 рівні ізоляції та `FOR UPDATE` (у 2 сесіях), процедури (`search_car_by_condition_and_price`, `change_model_price`), функції (`model_name`, `discount_price`), тригери (`before_rental_agreements_insert`, `after_rental_agreements_update`) |

## Запуск

**lab1 (ініціалізація БД):** створення бази даних `car_rental` і заповнення тестовими даними через MySQL CLI або DataGrip:

```bash
mysql -u root -p -f < lab1/1_create.sql
mysql -u root -p < lab1/2_insert.sql
```

> Прапорець `-f` потрібен лише під час першого запуску, оскільки [`1_create.sql`](./lab1/1_create.sql) починається з `DROP DATABASE car_rental;`. Скрипт [`4_alter.sql`](./lab1/4_alter.sql) змінює структуру таблиць (видаляє `patronymic`, перейменовує `colour` на `body_color`, прибирає `fk_rental_agreements_clients`), тому перед запуском `lab2 – lab7` базу потрібно перестворити з `1_create.sql` і `2_insert.sql`.

**lab2 – lab5:** виконуються поверх базової БД `car_rental` (в IDE або через `mysql -u root -p < labX/file.sql`). У `lab5` скрипт [`4_DML_operations.sql`](./lab5/4_DML_operations.sql) спирається на представлення з [`1_simple_view.sql`](./lab5/1_simple_view.sql), а [`6_explain.sql`](./lab5/6_explain.sql) — на індекси з [`5_index.sql`](./lab5/5_index.sql).

**lab6:** скрипти [`1_users.sql`](./lab6/1_users.sql) – [`5_view.sql`](./lab6/5_view.sql) виконуються покроково (керування користувачами, ролями й привілеями під `root`, перевірка доступу під `analyst` і `manager`). У [`6_dumps`](./lab6/6_dumps) збережено три дампи `mysqldump`: повний ([`full_dump.sql`](./lab6/6_dumps/full_dump.sql)), лише структуру ([`structure.sql`](./lab6/6_dumps/structure.sql)) і лише дані ([`data.sql`](./lab6/6_dumps/data.sql)). Відновлення в нову БД (як у [`7_restore.sql`](./lab6/7_restore.sql)):

```bash
mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS car_rental_restored;"
mysql -u root -p car_rental_restored < lab6/6_dumps/full_dump.sql
```

**lab7:** скрипти [`1_transactions.sql`](./lab7/1_transactions.sql), [`3_procedures.sql`](./lab7/3_procedures.sql), [`4_functions.sql`](./lab7/4_functions.sql) і [`5_triggers.sql`](./lab7/5_triggers.sql) виконуються в одній сесії. Скрипти [`2_isolation_and_locks_1_session.sql`](./lab7/2_isolation_and_locks_1_session.sql) та [`2_isolation_and_locks_2_session.sql`](./lab7/2_isolation_and_locks_2_session.sql) запускаються покроково у двох паралельних сесіях для перевірки рівнів ізоляції (`READ UNCOMMITTED`, `READ COMMITTED`, `REPEATABLE READ`, `SERIALIZABLE`) і блокування `SELECT ... FOR UPDATE`.

## Вимоги

- MySQL 9+ (дампи створено на MySQL 9.7.2; запити сумісні з MySQL 8.0+)
- SQL-клієнт
