# Hotel Reservation Management System — Project Report

## First Page: Student Information

- **Student name:** Ehab Cheleh
- **Student ID:** GH1056445
- **Module:** Databases And Big Data
- **University:** Gisma University Of Applied Sciences
- **GitHub repository:** https://github.com/ehabcheleh/Hotel-Reservation-system
- **Video demonstration:**

---

## 1. Introduction

The Hotel Reservation Management System is a database project created to help organize the main operations of a hotel. It stores information about customers, room types, rooms, staff members, bookings, and payments.

The main purpose of this project is to keep hotel information organized and make it easier to manage and find reservation details. It also helps reduce repeated information by storing data in separate but connected tables. Throughout this project, I worked with SQL to create tables, connect them using relationships, add constraints, manage data, and write different queries.

## 2. System Design

The database consists of six main tables: Customers, Room Types, Rooms, Staff, Bookings, and Payments. The ER diagram can be found in `diagrams/er_diagram.mmd`.

### Relationships

- One customer can make multiple bookings, but each booking belongs to one customer.
- One room can be booked multiple times over different dates. Each booking is linked to one room.
- One room type can be assigned to multiple rooms, while each room has only one room type.
- One staff member can handle multiple bookings. However, a booking does not always need to have a staff member assigned.
- One booking can have multiple payment records, but each payment belongs to one booking.

### Normalization

The database was designed to keep information organized and avoid unnecessary repetition. For example, room type names and nightly prices are stored in the `room_types` table instead of being repeated for every room. The bookings table also uses foreign keys to connect customers and rooms rather than storing all their details again.

This makes the database easier to manage and follows the main principles of database normalization, including 1NF, 2NF, and 3NF.

## 3. Implementation

I created the database using MySQL/MariaDB. All the SQL files are organized inside the `database` folder and should be executed in numerical order.

### Tables

1. `customers`: Stores customer names and contact information.
2. `room_types`: Stores room categories, descriptions, and nightly prices.
3. `rooms`: Stores room numbers, room types, and room status.
4. `staff`: Stores staff names and job titles.
5. `bookings`: Stores booking details, including the customer, room, assigned staff member, stay dates, and booking status.
6. `payments`: Stores payment amounts, dates, methods, and payment status.

### Keys and Constraints

Each table has its own primary key to identify its records. Foreign keys are used to connect the tables and make sure that related records exist.

I also used different constraints throughout the database. `UNIQUE` prevents duplicate customer email addresses, room numbers, and room type names. `NOT NULL` makes sure that important fields cannot be left empty. `CHECK` constraints are used to validate values such as prices, payment amounts, dates, and booking statuses.

A basic index was also added to the booking status column to make searches by status easier.

## 4. Results

After creating the database and adding the sample data, I tested it using different SQL queries.

The project includes examples of:

- Selecting customer and room information.
- Adding a new customer using INSERT.
- Updating a booking status.
- Deleting a customer who has no bookings.
- Using JOIN queries to combine bookings with customer, room, and room type information.
- Counting bookings based on their status.
- Calculating the total amount of completed payments for each payment method.
- Checking which rooms are available for specific dates.

These queries helped me understand how to retrieve and manage information from multiple related tables.

## 5. Challenges and Solutions

While working on this project, I faced a few challenges when creating the database and writing the SQL queries. Some of the main ones are explained below.

### 1. Connecting Tables

**Challenge:** Connecting the tables correctly using primary keys and foreign keys.

**Solution:** I used primary and foreign keys to connect the tables and make sure that the relationships between them were correct.

### 2. SQL Queries

**Challenge:** Understanding how to write different SQL queries, especially queries that use JOIN.

**Solution:** I worked on the queries step by step and tested them in DBeaver to check if they were working correctly.

### 3. Room Availability

**Challenge:** Making sure that the same room is not booked by different customers for overlapping dates.

**Solution:** I created a query that checks existing bookings and compares their dates to help identify whether a room is available.

### 4. SQL Errors

**Challenge:** Getting errors while creating tables or running SQL commands.

**Solution:** I went through the code, checked where the mistakes were, corrected them, and ran the commands again.

## 6. Conclusion and Future Work

Working on this project helped me improve my SQL skills and understand how relational databases are designed and used. I learned how to create tables, connect them using primary and foreign keys, write different queries, and solve common SQL errors.

The database provides a basic system for managing hotel reservations and keeping information organized. It also demonstrates how SQL can be used to insert, update, delete, retrieve, and summarize data.

In the future, the project could be improved by adding a front-end application, user login and permissions, automatic prevention of overlapping reservations, invoices, room-service records, and more detailed reports.
