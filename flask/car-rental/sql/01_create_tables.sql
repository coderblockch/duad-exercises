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
-- Seed data: 50 users (generated with Mockaroo)
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Corene Flecknoe', 'cflecknoe0@blogger.com', 'cflecknoe0', 'dJ2&~&wahrt0viX', '1967-05-04', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Bruce Tooker', 'btooker2@360.cn', 'btooker2', 'rG9''eRykh>RO_8QF', '1968-01-24', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Petunia Bernasek', 'pbernasek3@fc2.com', 'pbernasek3', 'dS1%qCJyE>', '1978-12-31', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Philip Valler', 'pvaller4@nps.gov', 'pvaller4', 'bL1(Ai@''$5j=P', '2003-08-19', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Hermann Ferras', 'hferras5@creativecommons.org', 'hferras5', 'fX8=fcfe,Eec', '1974-02-05', 'INACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Kelcey Klagge', 'kklagge6@sun.com', 'kklagge6', 'eH0{FGB8XDJH', '1989-06-09', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Sharyl Vaggers', 'svaggers7@miibeian.gov.cn', 'svaggers7', 'rF5$F>o|0v8V50Ew', '1984-06-12', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Franz Wentworth', 'fwentworth8@google.de', 'fwentworth8', 'eY1.`M~''E2{lY(r', '1984-05-19', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Helyn Ransbury', 'hransbury9@marriott.com', 'hransbury9', 'tM3"zYrIN`mwjg', '1990-03-20', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Ulrich Pretswell', 'upretswella@w3.org', 'upretswella', 'iX1@vYHOG"wanO/,', '1982-05-11', 'INACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Benita Sibbering', 'bsibberingb@tripadvisor.com', 'bsibberingb', 'gB6?8MLy7Jt/', '2000-02-27', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Mikaela Wonfar', 'mwonfarc@tamu.edu', 'mwonfarc', 'iC1@L=1m`JK4%s', '1990-09-18', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Cathrin Cobleigh', 'ccobleighd@boston.com', 'ccobleighd', 'zU8|txut.uJL}aQ', '1995-06-21', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Judi Aynold', 'jaynolde@rakuten.co.jp', 'jaynolde', 'hG9?8n?''um', '1996-03-04', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Sheelah Putten', 'sputtenf@ihg.com', 'sputtenf', 'wO1$K''C2}N', '1974-07-09', 'INACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Boy Sclanders', 'bsclandersg@webeden.co.uk', 'bsclandersg', 'mO7$Is%Ym_', '1961-08-02', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Milt Fendley', 'mfendleyh@simplemachines.org', 'mfendleyh', 'tZ7!7(.s3+M1`S', '1986-05-02', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Lib Athowe', 'lathowei@joomla.org', 'lathowei', 'lN7@`_+!PY4"2_', '1980-08-08', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Clyde Romagnosi', 'cromagnosij@skype.com', 'cromagnosij', 'iO4*9/W.1', '1983-05-24', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Orsa Slixby', 'oslixbyk@answers.com', 'oslixbyk', 'iY6~H?o,NiV2AHGD', '1973-02-13', 'INACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Raven Shevlin', 'rshevlinn@unicef.org', 'rshevlinn', 'gG1_S~#k|f(aDFI', '1971-08-09', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Amery Blue', 'ablueo@disqus.com', 'ablueo', 'mB3/0oAL4X', '1984-07-11', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Eolande Younglove', 'eyounglovep@bloglines.com', 'eyounglovep', 'oM1%8LHZ?,Lk<kj+', '1980-09-15', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Lindi Embury', 'lemburyq@sciencedirect.com', 'lemburyq', 'uY2+%7/?', '1985-04-16', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Brnaba Swatheridge', 'bswatheridger@reuters.com', 'bswatheridger', 'bF6<3o''s{ae}kGd', '2003-04-08', 'INACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Obidiah Dows', 'odowss@jalbum.net', 'odowss', 'fA5!T<e`rK`.bnb', '1985-04-26', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Lowell Thomazet', 'lthomazett@yelp.com', 'lthomazett', 'rZ7_hv4TEkixvJ$', '2001-05-01', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Danya Doorly', 'ddoorlyu@imdb.com', 'ddoorlyu', 'mZ0#qHUGClbZsz', '1994-01-18', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Philly Hassard', 'phassardv@youku.com', 'phassardv', 'sS1<)xhHK`l', '1974-08-10', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Jamie Prazor', 'jprazorw@mail.ru', 'jprazorw', 'iM8,ii|(', '1989-07-03', 'INACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Gabi Ashwood', 'gashwoodx@paypal.com', 'gashwoodx', 'iR5>z<2qQ', '1999-04-04', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Wayland Tropman', 'wtropmany@princeton.edu', 'wtropmany', 'dN0$quvE', '1977-07-03', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Ole Dillamore', 'odillamorez@wufoo.com', 'odillamorez', 'sB8>p_rJkX"m', '1995-05-28', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Augustine Guilloton', 'aguilloton11@pen.io', 'aguilloton11', 'oZ7(DKMY', '1971-05-23', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Jacky Shepheard', 'jshepheard13@apple.com', 'jshepheard13', 'wI2$g@j5b>zCd/', '2002-07-11', 'INACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Edwin Cotterrill', 'ecotterrill14@whitehouse.gov', 'ecotterrill14', 'jW0>k$K%buS4W<k', '1976-07-17', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Karry Sisson', 'ksisson15@msu.edu', 'ksisson15', 'iD2&~$eWhy??mMg', '1973-07-27', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Symon Welberry', 'swelberry17@webs.com', 'swelberry17', 'eR5`2*oSCB1inc3X', '1982-11-29', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Puff McKinn', 'pmckinn18@columbia.edu', 'pmckinn18', 'uQ8=Q=ZS&GC<p', '2001-08-07', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Marcel Roper', 'mroper19@ucoz.com', 'mroper19', 'vN1#49V(t)Wkk6$', '1961-07-28', 'INACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Barnabas Ridolfi', 'bridolfi1c@earthlink.net', 'bridolfi1c', 'bR4(@s9p''', '1977-05-12', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Edy Haworth', 'ehaworth1d@tinypic.com', 'ehaworth1d', 'bT7&#7*I)Yz', '1996-03-07', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Bear Cops', 'bcops1e@admin.ch', 'bcops1e', 'uC5''E>I(A}`F', '1965-01-17', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Alvan Semon', 'asemon1f@elegantthemes.com', 'asemon1f', 'cA1{#xJjTc', '1997-10-28', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Benoit Petrovic', 'bpetrovic1g@goo.gl', 'bpetrovic1g', 'fT4=S`%`mJDN<ag', '1971-05-29', 'INACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Barrie Scalia', 'bscalia1h@apache.org', 'bscalia1h', 'bY2@{p0"NhoXal7i', '1988-09-29', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Giovanna Ludwig', 'gludwig1i@exblog.jp', 'gludwig1i', 'fC6''cGxMUS131BMt', '1999-04-06', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Valerie Mossop', 'vmossop1j@gov.uk', 'vmossop1j', 'pK4*lxdzw', '1974-06-30', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Renate Wass', 'rwass1k@japanpost.jp', 'rwass1k', 'iH6$p2j?"2Nk(', '2005-01-03', 'ACTIVE');
INSERT INTO lyfter_car_rental.users (name, email, username, password, birth_date, account_status) VALUES ('Lilla Arndell', 'larndell1l@umich.edu', 'larndell1l', 'dB4&6w8`W|/2xWj', '1969-08-06', 'INACTIVE');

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