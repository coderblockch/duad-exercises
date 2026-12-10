# Lyfter Car Rental

Backend for a car rental company: PostgreSQL database, SQL scripts and a Flask API.

## Task 1: Create and populate the database

Scripts in `sql/`, run in this order:

| Script | What it does |
|---|---|
| `01_users.sql` | Creates the `lyfter_car_rental` schema and the `users` table, and inserts 50 users |
| `02_cars.sql` | Creates the `cars` table and inserts 50 cars |
| `03_rentals.sql` | Creates the `rentals` cross table between users and cars |

Test data was generated with [Mockaroo](https://www.mockaroo.com).

### How to run

    createdb car_rental
    psql -d car_rental -f sql/01_users.sql
    psql -d car_rental -f sql/02_cars.sql
    psql -d car_rental -f sql/03_rentals.sql

### Statuses

| Table | Values |
|---|---|
| `users.account_status` | `ACTIVE`, `INACTIVE` |
| `cars.status` | `AVAILABLE`, `RENTED`, `DISABLED` |
| `rentals.status` | `ACTIVE`, `COMPLETED` |