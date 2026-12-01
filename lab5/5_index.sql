USE car_rental;

CREATE INDEX idx_models_price ON models(price_per_day);

CREATE UNIQUE INDEX idx_models_name ON models(name);

CREATE INDEX idx_models_make_name ON models(make, name);

SHOW INDEX FROM models;

DROP INDEX idx_models_price ON models;

SHOW INDEX FROM models;
