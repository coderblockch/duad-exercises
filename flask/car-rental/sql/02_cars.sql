CREATE TABLE IF NOT EXISTS lyfter_car_rental.cars (
    id               SERIAL      PRIMARY KEY,
    brand            VARCHAR(50) NOT NULL,
    model            VARCHAR(50) NOT NULL,
    manufacture_year INT         NOT NULL,
    status           VARCHAR(20) NOT NULL DEFAULT 'AVAILABLE'
);
-- Seed data: 50 cars (generated with Mockaroo)
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Audi', 'A6', 2001, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Chevrolet', 'Tracker', 2002, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Chevrolet', 'Express 2500', 2003, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Oldsmobile', 'Bravada', 1998, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('BMW', '745', 2002, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Buick', 'Rainier', 2006, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Acura', 'CL', 1999, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Audi', 'A8', 2002, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Suzuki', 'Reno', 2008, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Subaru', 'Forester', 2001, 'DISABLED');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Chevrolet', 'G-Series 2500', 1998, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('GMC', 'Jimmy', 1996, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Dodge', 'Dakota Club', 2003, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Ford', 'Excursion', 2003, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('BMW', '5 Series', 2001, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Mercury', 'Monterey', 2005, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Dodge', 'Grand Caravan', 1996, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('BMW', '5 Series', 2009, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Toyota', 'Tundra', 2006, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Infiniti', 'QX', 2005, 'DISABLED');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Dodge', 'Ram Van 1500', 1997, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Ford', 'Th!nk', 2002, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Lotus', 'Esprit', 2000, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Dodge', 'Charger', 2009, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Honda', 'S2000', 2004, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Ford', 'Focus', 2006, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Suzuki', 'Swift', 1996, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Chevrolet', 'Corvette', 1998, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Mercedes-Benz', 'S-Class', 1997, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Spyker', 'C8', 2007, 'DISABLED');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('GMC', '1500 Club Coupe', 1996, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('GMC', 'Envoy', 1998, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('GMC', 'Canyon', 2006, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Plymouth', 'Neon', 1998, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Lincoln', 'Aviator', 2004, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Honda', 'Accord', 2001, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Suzuki', 'Swift', 1995, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Nissan', 'GT-R', 2013, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Dodge', 'Caravan', 2002, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Lexus', 'IS', 2003, 'DISABLED');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Audi', 'A4', 2011, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Land Rover', 'Range Rover', 2011, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Hyundai', 'Accent', 2006, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Toyota', 'Sienna', 1999, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Pontiac', 'Firebird', 1998, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('MINI', 'Cooper Countryman', 2012, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Chevrolet', 'TrailBlazer', 2008, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Chevrolet', 'Silverado 2500', 2007, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Honda', 'S2000', 2004, 'AVAILABLE');
INSERT INTO lyfter_car_rental.cars (brand, model, manufacture_year, status) VALUES ('Dodge', 'Ram 3500', 1996, 'DISABLED');