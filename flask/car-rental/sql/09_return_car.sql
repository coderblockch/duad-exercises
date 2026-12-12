BEGIN;
    UPDATE lyfter_car_rental.rentals 
    SET status = 'COMPLETED'
    WHERE id = 1;

    UPDATE lyfter_car_rental.cars
    SET status = 'AVAILABLE'
    WHERE id = 2;
COMMIT; 