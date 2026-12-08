CREATE SCHEMA IF NOT EXISTS lyfter_car_rental;

CREATE TABLE IF NOT EXISTS lyfter_car_rental.users (
    id              SERIAL          PRIMARY KEY,
    name           VARCHAR(100) NOT NULL,
    email          VARCHAR(100) NOT NULL UNIQUE,
    username       VARCHAR(50)  NOT NULL UNIQUE,
    password       VARCHAR(255) NOT NULL,
    birth_date     DATE,
    account_status VARCHAR(20)  NOT NULL DEFAULT 'ACTIVE'
);
CREATE TABLE IF NOT EXISTS lyfter_car_rental.cars (
    id               SERIAL  PRIMARY KEY,
    brand            VARCHAR(50) NOT NULL,
    model            VARCHAR(50) NOT NULL,
    manufacture_year INT  NOT NULL,
    status           VARCHAR(20) NOT NULL DEFAULT 'AVAILABLE'
);
CREATE TABLE IF NOT EXISTS lyfter_car_rental.rentals (
    id          SERIAL      PRIMARY KEY,
    user_id     INT         NOT NULL REFERENCES lyfter_car_rental.users (id),
    car_id      INT         NOT NULL REFERENCES lyfter_car_rental.cars (id),
    rental_date TIMESTAMP   NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status      VARCHAR(20) NOT NULL DEFAULT 'ACTIVE'
);