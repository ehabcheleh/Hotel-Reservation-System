# Hotel Management Database Project

A beginner-friendly relational database project built using **MySQL/MariaDB**. It is designed to store and manage hotel information, including customers, room types, rooms, staff, bookings, and payments.

## Project Features

- Six related tables with primary keys and foreign keys.
- Constraints such as `NOT NULL`, `UNIQUE`, `CHECK`, and `DEFAULT`.
- A basic index to make searching for bookings by status easier.
- Sample data for testing the database.
- CRUD operations, joins, subqueries, and aggregate queries.
- A booking-date overlap query to help check room availability.

## Requirements

- MySQL 8.0 or newer, or a compatible MariaDB version.
- A SQL client such as DBeaver or MySQL Workbench.

## How to Run

Run the SQL files in the following order:

1. `database/01_create_database.sql`
2. `database/02_create_tables.sql`
3. `database/03_insert_sample_data.sql`
4. `database/04_queries.sql`

If you're using DBeaver, connect to your MySQL/MariaDB server, open each SQL file, and execute them one by one in the order listed above. After running them, you can check the results of the `SELECT` queries.

## Repository Contents

- `database/` – Contains the SQL files for creating the database and tables, inserting sample data, and running queries.
- `diagrams/` – Contains the ER diagram source file.
- `report/` – Contains the project report draft.
- `screenshots/` – A folder where you can add screenshots of your successful SQL executions.

## Important Notes

- The sample data uses fictional names and contact details.
- The database uses constraints to prevent invalid references and check some basic values.
- The query file covers the main SQL operations required for the assignment, including `SELECT`, `INSERT`, `UPDATE`, `DELETE`, `JOIN`, and aggregate functions.

# Video Demonstration

## Video Demonstration Link: (https://1drv.ms/v/c/992506a9feb22885/IQArgTJzebZxRZb9qNRg9vQwAQtuHXOUQ9OOSugbNLuT9Sw)
