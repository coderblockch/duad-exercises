BEGIN;

INSERT INTO lyfter_car_rental.rentals (car_id, user_id)
VALUES (2, 2);

UPDATE lyfter_car_rental.cars
SET status = 'RENTED'
WHERE id = 2;

COMMIT;