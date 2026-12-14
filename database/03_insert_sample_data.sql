use hotel_reservation_system;

-- Run once on empty tables so the IDs below match the sample rows.

insert into customers (first_name, last_name, email, phone_number)
values
    ('Adam', 'Khalid', 'adam.khalid@example.com', '+971501110001'),
    ('Sara', 'Hassan', 'sara.hassan@example.com', '+971501110002'),
    ('Omar', 'Nasser', 'omar.nasser@example.com', '+971501110003'),
    ('Maya', 'George', 'maya.george@example.com', '+971501110004'),
    ('Yusuf', 'Ali', 'yusuf.ali@example.com', '+971501110005'),
    ('Lina', 'Saleh', 'lina.saleh@example.com', '+971501110006'),
    ('Daniel', 'Reed', 'daniel.reed@example.com', '+971501110007'),
    ('Noor', 'Ahmed', 'noor.ahmed@example.com', '+971501110008');

insert into room_types (type_name, price_per_night, description)
values
    ('Single', 180.00, 'One bed, suitable for one guest'),
    ('Double', 260.00, 'Double bed, suitable for two guests'),
    ('Deluxe', 390.00, 'Larger room with upgraded facilities'),
    ('Suite', 650.00, 'Separate living area and premium facilities');

-- Room 302 is the only one under maintenance.
insert into rooms (room_number, type_id, room_status)
values
    ('101', 1, 'Available'), ('102', 1, 'Available'),
    ('201', 2, 'Available'), ('202', 2, 'Available'),
    ('301', 3, 'Available'), ('302', 3, 'Maintenance'),
    ('401', 4, 'Available'), ('402', 4, 'Available');

insert into staff (first_name, last_name, job_title)
values
    ('Amir', 'Farouk', 'Receptionist'),
    ('Hana', 'Mansour', 'Front Desk Manager'),
    ('Leo', 'Martin', 'Receptionist');

-- Booking 6 starts out pending. The next script confirms it.
insert into bookings (customer_id, room_id, staff_id, check_in, check_out, booking_status)
values
    (1, 1, 1, '2026-12-01', '2026-12-04', 'Completed'),
    (2, 3, 2, '2026-12-05', '2026-12-08', 'Completed'),
    (3, 5, 1, '2026-12-10', '2026-12-13', 'Completed'),
    (4, 7, 3, '2026-12-15', '2026-12-18', 'Confirmed'),
    (5, 2, 1, '2026-12-20', '2026-12-22', 'Confirmed'),
    (6, 4, 2, '2026-12-22', '2026-12-25', 'Pending'),
    (7, 8, 3, '2026-12-26', '2026-12-29', 'Confirmed'),
    (8, 1, 1, '2027-01-05', '2027-01-08', 'Confirmed');

-- Booking 8 has no payment yet.
insert into payments (booking_id, amount, payment_date, payment_method, payment_status)
values
    (1, 540.00, '2026-12-01', 'Card', 'Paid'),
    (2, 780.00, '2026-12-05', 'Online', 'Paid'),
    (3, 1170.00, '2026-12-10', 'Bank Transfer', 'Paid'),
    (4, 1950.00, '2026-12-15', 'Card', 'Paid'),
    (5, 360.00, '2026-12-20', 'Cash', 'Pending'),
    (6, 780.00, '2026-12-22', 'Card', 'Pending'),
    (7, 1950.00, '2026-12-26', 'Online', 'Paid');
