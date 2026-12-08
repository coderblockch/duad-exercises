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