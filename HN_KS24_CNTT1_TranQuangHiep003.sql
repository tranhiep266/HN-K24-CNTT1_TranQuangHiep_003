
create database final;
use final;

create table Guests (
guest_id int auto_increment primary key,
full_name varchar(155) not null,
email varchar(255) not null unique,
phone varchar(10) not null ,
points int check (points >= 0) default 0 
);

create table Guest_Profiles (
profile_id int primary key,
guest_id int ,
address varchar(255) not null,
birthday date not null,
national_id varchar(5) not null unique,
foreign key (guest_id) references Guests(guest_id)
);

create table Rooms (
room_id int auto_increment primary key,
room_name varchar(155) not null,
room_type enum('Standard','Deluxe','Suite'),
price_per_night int check (price_per_night >= 0) default 0  ,
room_status enum('Available', 'Occupied', 'Maintenance')
);

create table Bookings (
booking_id int primary key,
guest_id int ,
check_in_date date not null,
check_out_date date not null,
total_charge int not null ,
booking_status enum ('Pending', 'Completed', 'Cancelled'),
foreign key (guest_id) references Guests(guest_id)
);

create table Room_Log (
log_id int auto_increment primary key,
room_id int ,
action_type enum ('Check-in', 'Check-out', 'Maintenance', 'Cancelled'),
change_note text not null,
logged_at date not null 
);

insert into Guests (full_name,email, phone,points ) values 
('Nguyen Van A','anv@gmail.com','901234567',150),
('Tran Thi B','btt@gmail.com','912345678',500),
('Le Van C','cle@yahoo.com','922334455',0),
('Pham Minh D','dpham@hotmail.com','933445566',1000),
('Hoang Anh E','ehoang@gmail.com','944556677',20);

insert into Guest_Profiles (profile_id , guest_id , address , birthday , national_id) values
(101,1,'123 Le Loi Q1 HCM','1990-05-15',12345),
(102,2,'456 Nguyen Hue Q1 HCM','1985-10-20',23456),
(103,3,'789 Phan Chu Trinh, Da Nang','1995-01-12',34567),
(104,4,'101 Hoang Hoa Tham, Ha Noi','1988-03-25',45678),
(105,5,'202 Tran Hung Dao, Can Tho','2000-07-10',56789);

insert into Rooms(room_name,room_type,price_per_night,room_status) value 
('Room 101','Standard',1000000,'Available'),
('Room 202','Deluxe',500000,'Occupied'),
('Room 303','Suite',5000000,'Available'),
('Room 104','Standard',0,'Occupied'),
('Room 205','Deluxe',200000,'Maintenance');

insert into Bookings(booking_id,guest_id,check_in_date,check_out_date,total_charge,booking_status) value 
(1001,1,'2023-11-15','2023-11-18',35500000,'Completed'),
(1002,2,'2023-12-01','2023-12-04',28000000,'Completed'),
(1003,1,'2024-01-10','2024-01-11',500000,'Pending'),
(1004,3,'2023-05-20','2023-05-22',7000000,'Cancelled'),
(1005,4,'2024-01-18','2024-01-20',1200000,'Completed');

insert into Room_Log(room_id,action_type,change_note,logged_at) value 
(1,'Check-in','Guest checked in','2023-10-01'),
(1,'Check-out','Guest checked out','2023-11-15'),
(4,'Maintenance','Room reported as damaged','2023-11-20'),
(2,'Check-in','New guest arrival','2023-11-25 '),
(3,'Maintenance','Schedule maintenance','2023-12-01 ');

update Guests 
set points = points + 200 
where email like '%@gmail.com' ;
 
 delete from Room_Log where logged_at < '2023-11-10';
 
-- Phan 2

-- cau 1:
select room_name, price_per_night, room_status from Rooms
where price_per_night > 1000000 or room_status = 'Maintenance' or room_type = 'Suite';

-- cau 2:
select full_name, email from Guests
where email like '%@gmail.com' and points between 50 and 300;

-- cau 3:
select * from Bookings 
order by total_charge desc
limit 3 offset 1;

-- phan 3:
-- cau 1:
select g.full_name, gf.national_id, b.booking_id, b.check_in_date, b.total_charge from Bookings b
join Guests g on g.guest_id = b.guest_id
join Guest_Profiles gf on gf.guest_id = b.guest_id;

-- cau 2:
select * from Bookings 
order by total_charge desc
limit 1;
-- cau 3:
select * from Bookings 
order by total_charge/(check_out_date - check_in_date) desc
limit 1;