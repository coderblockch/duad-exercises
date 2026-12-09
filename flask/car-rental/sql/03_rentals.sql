CREATE TABLE IF NOT EXISTS lyfter_car_rental.rentals (
    id          SERIAL      PRIMARY KEY,
    user_id     INT         NOT NULL REFERENCES lyfter_car_rental.users (id),
    car_id      INT         NOT NULL REFERENCES lyfter_car_rental.cars (id),
    rental_date TIMESTAMP   NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status      VARCHAR(20) NOT NULL DEFAULT 'ACTIVE'
);