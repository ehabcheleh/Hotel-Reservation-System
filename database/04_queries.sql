use hotel_reservation_system;

select * from customers;

-- Who booked each room?
select b.booking_id, c.first_name, c.last_name, r.room_number,
       b.check_in, b.check_out, b.booking_status
from bookings b
join customers c using (customer_id)
join rooms r using (room_id);

-- Add a test customer with no bookings.
insert into customers (first_name, last_name, email, phone_number)
values ('Rami', 'Sami', 'rami.sami@example.com', '+971501110009');

-- Confirm Lina's booking for room 202.
update bookings
set booking_status = 'Confirmed'
where booking_id = 6;

delete from customers
where email = 'rami.sami@example.com';

-- After the update there should be 5 confirmed stays and 3 completed ones.
select booking_status, count(*) as number_of_bookings
from bookings
group by booking_status;

-- Leave out pending payments and refunds.
select payment_method, sum(amount) as total_paid
from payments
where payment_status = 'Paid'
group by payment_method;

-- This checks room status only. It doesn't check dates for overlapping stays.
select r.room_number, t.type_name, t.price_per_night
from rooms r
join room_types t using (type_id)
where r.room_status = 'Available';
