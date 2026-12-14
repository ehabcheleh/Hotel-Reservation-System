use hotel_reservation_system;

create table if not exists customers (
    customer_id int auto_increment primary key,
    first_name varchar(50) not null,
    last_name varchar(50) not null,
    email varchar(120) not null unique,
    phone_number varchar(25)
);

create table if not exists staff (
    staff_id int auto_increment primary key,
    first_name varchar(50) not null,
    last_name varchar(50) not null,
    job_title varchar(50) not null
);

-- Rooms of the same type share a nightly rate.
create table if not exists room_types (
    type_id int auto_increment primary key,
    type_name varchar(40) not null unique,
    price_per_night decimal(10, 2) not null,
    description varchar(255),

    constraint chk_room_type_price check (price_per_night > 0)
);

create table if not exists rooms (
    room_id int auto_increment primary key,
    room_number varchar(10) not null unique,
    type_id int not null,
    room_status varchar(20) not null default 'Available',

    constraint chk_room_status check (
        room_status in ('Available', 'Maintenance', 'Inactive')
    ),
    constraint fk_rooms_room_type foreign key (type_id)
        references room_types(type_id) on update cascade on delete restrict
);

create table if not exists bookings (
    booking_id int auto_increment primary key,
    customer_id int not null,
    room_id int not null,
    staff_id int,
    check_in date not null,
    check_out date not null,
    booking_status varchar(20) not null default 'Confirmed',

    constraint chk_booking_dates check (check_out > check_in),
    constraint chk_booking_status check (
        booking_status in ('Pending', 'Confirmed', 'Checked-in', 'Completed', 'Cancelled')
    ),

    constraint fk_bookings_customer foreign key (customer_id)
        references customers(customer_id) on update cascade on delete restrict,
    constraint fk_bookings_room foreign key (room_id)
        references rooms(room_id) on update cascade on delete restrict,
    -- Keep the booking if a staff member leaves.
    constraint fk_bookings_staff foreign key (staff_id)
        references staff(staff_id) on update cascade on delete set null,

    index idx_bookings_status (booking_status)
);

create table if not exists payments (
    payment_id int auto_increment primary key,
    booking_id int not null,
    amount decimal(10, 2) not null,
    payment_date date not null,
    payment_method varchar(30) not null,
    payment_status varchar(20) not null default 'Paid',

    constraint chk_payment_amount check (amount > 0),
    constraint chk_payment_method check (
        payment_method in ('Cash', 'Card', 'Bank Transfer', 'Online')
    ),
    constraint chk_payment_status check (
        payment_status in ('Paid', 'Pending', 'Refunded')
    ),
    constraint fk_payments_booking foreign key (booking_id)
        references bookings(booking_id) on update cascade on delete restrict
);
