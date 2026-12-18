UPDATE lyfter_car_rental.cars
SET status = 'DISABLED'
WHERE id = 3
  AND status = 'AVAILABLE';