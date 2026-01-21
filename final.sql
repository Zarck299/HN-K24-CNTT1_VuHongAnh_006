create database hn_ks24_it202_kthk_006_vuhonganh;
use hn_ks24_it202_kthk_006_vuhonganh;
select database();
create table shippers (
	shipper_id int auto_increment primary key,
    full_name varchar(100) not null,
    phone_number varchar(30) unique not null,
    license_type varchar(10) not null,
    rating decimal(10,2) default 5.0 check(rating <= 5.0 and rating >= 0.0)
);
create table vehicle_details (
	vehicle_id int primary key,
    shipper_id int,
    license_plate varchar(50) unique not null,
    vehicle_type varchar(30) not null,
    max_payload decimal(10,2) check(max_payload > 0),
    foreign key (shipper_id) references shippers(shipper_id) 
);
create table shipments (
	shipment_id int primary key,
    product_name varchar(100) unique not null,
    weight decimal(10,2) check(weight > 0),
    goods_value decimal(10,2) check(goods_value > 0),
    status varchar(20) not null
);
create table delivery_orders (
	order_id int primary key,
    shipment_id int,
    shipper_id int,
    order_date varchar(100) not null,
    delivery_fee decimal(10, 2) check(delivery_fee > 0),
    foreign key (shipment_id) references shipments(shipment_id),
    foreign key (shipper_id) references shippers(shipper_id),
    status varchar(20) not null
);
create table delivery_log (
	log_id int auto_increment primary key,
	order_id int, 
    current_location varchar(50) not null,
    log_time varchar(100) not null,
    note text
);
-- Câu 1:
insert into shippers(full_name, phone_number, license_type, rating) values
('Nguyen Van An', '901234567', 'C', 4.8),
('Tran Thi Binh', '912345678', 'A2', 5),
('Le Hoang Nam', '983456789', 'FC', 4.2),
('Pham Minh Duc', '354567890', 'B2', 4.9),
('Hoang Quoc Viet', '775678901', 'C', 4.7);
insert into vehicle_details(vehicle_id,shipper_id,license_plate,vehicle_type, max_payload) values
(101, 1, '29C-123.45', 'Truck', 3500),
(102, 2, '59A-888.88', 'Motorbike', 500),
(103, 3, '15R-999.99', 'Container', 32000),
(104, 4, '30F-111.22', 'Truck', 1500),
(105, 5, '43C-444.55', 'Truck', 5000);
insert into shipments(shipment_id,product_name, weight, goods_value, status) values
(5001,'Smart TV Samsung 55 inch', 25.5, 15000000, 'In Transit'),
(5002,'Laptop Dell XPS', 2, 35000000, 'Delivered'),
(5003,'Industrial Air Compressor', 450, 12000000, 'In Transit'),
(5004,'Imported Fruit Boxes', 15, 2500000, 'Returned'),
(5005,'LG Inverter Washing Machine', 70, 9500000, 'In Transit');
insert into delivery_orders(order_id, shipment_id, shipper_id, order_date, delivery_fee, status) values
(9001, 5001, 1, '2024-20-5 8:00', 2000000, 'Processing'),
(9002, 5002, 2, '2024-20-5 9:30', 3500000, 'Finished'),
(9003, 5003, 3, '2024-20-5 10:15', 2500000, 'Processing'),
(9004, 5004, 4, '2024-21-5 7:00', 1500000, 'Finished'),
(9005, 5005, 5, '2024-21-5 8:45', 2500000, 'Pending');
insert into delivery_log(order_id, current_location, log_time, note) values
(9001, 'Main Warehouse - Hanoi', '2024-5-15 8:15', 'Departed'),
(9002, 'Phu Ly Toll Station', '2024-5-17 10:00', 'In transit'),
(9003, 'District 1 - HCM', '2024-5-19 10:30', 'Arrived'),
(9004, 'Hai Phong Port', '2024-5-20 11:00', 'Departed'),
(9005, 'Return Warehouse - Da Nang', '5/21/2024 14:00', 'Departed');
-- Câu 2:
-- select goods_value from shipments update goods_value = 120000000 where shipment_id = 5003;
-- Phần 3:
-- Câu 1:
select license_plate, vehicle_type, max_payload from vehicle_details where vehicle_type = 'Container' or max_payload >= 5000;
-- Câu 2:
select full_name, phone_number from shippers where rating >=4.5 and rating <= 5 and phone_number like '90%';
-- Câu 3:
select shipment_id, product_name, goods_value from shipments order by goods_value desc limit 3 offset 3;
-- Phần 4:
-- Câu 2: