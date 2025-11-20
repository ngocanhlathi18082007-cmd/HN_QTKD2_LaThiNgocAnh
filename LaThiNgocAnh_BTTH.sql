create database flight;
use flight;
create table flight (
	flight_id varchar (10) primary key,
	airline_name varchar (100) not null,
	departure_airport varchar (100) not null,
	arrival_airport varchar (100) not null,
	departure_time datetime not null,
    arrival_time datetime not null,
	ticket_price decimal (10,2) not null
	);
    
create table Passenger (
	passenger_id varchar (10) primary key,
	passenger_full_name varchar (150) not null,
	passenger_email varchar (255) not null unique,
	passenger_phone varchar (15) not null unique,
	passenger_bod date not null
	);
    
create table Booking (
	booking_id int primary key auto_increment,
	passenger_id varchar(10) not null,
	flight_id varchar (10) not null,
	booking_date date not null,
	booking_status ENUM('Confirmed','Cancelled','Pending') not null
	);
    
create table Payment (
	payment_id int primary key auto_increment,
	booking_id int not null, FOREIGN KEY (booking_id) references booking (booking_id),
	payment_method Enum('Credit Card, Bank Transfer, Cash'),
	payment_amount float not null,
	payment_date date not null,
	payment_status ENUM('Success','Failed','Pending') not null
	);
    
-- Thêm cột passenger_gender có kiểu dữ liệu là enum với các giá trị 'Nam', 'Nữ','Khác' trong bảng Passenger.
alter table passenger 
add column passenger_gender enum ('Nam', 'Nữ','Khác');

-- Thêm cột ticket_quantity trong bảng Booking có kiểu dữ liệu là integer, có rằng buộc NOT NULL và giá trị mặc định là 1. Cột này thể hiện số lượng vé mà hành khách đã đặt
alter table booking
add column ticket_quantity integer not null default(1);

-- Thêm rằng buộc cho cột payment_amount trong bảng Payment phải có giá trị lớn hơn 0 và có kiểu dữ liệu là DECIMAL(10, 2).
ALTER TABLE Payment
MODIFY COLUMN payment_amount DECIMAL(10,2) NOT NULL;

-- PHẦN 3: Thao tác với dữ liệu các bảng
-- 1. Thêm dữ liệu vào các bảng theo yêu cầu
INSERT INTO passenger (passenger_id, passenger_full_name, passenger_email, passenger_phone, passenger_bod, passenger_gender) 
VALUES
    ('P0001', 'Nguyen Anh Tuan', 'tuan.nguyen@example.com', '0901234567', '1995-05-15', 'Nam'),
    ('P0002', 'Tran Thi Mai', 'mai.tran@example.com', '0912345678', '1996-06-16', 'Nu'),
    ('P0003', 'Le Minh Tuan', 'tuan.le@example.com', '0923456789', '1997-07-17', 'Nam'),
    ('P0004', 'Pham Hong Son', 'son.pham@example.com', '0934567890', '1998-08-18', 'Nam'),
    ('P0005', 'Nguyen Thi Lan', 'lan.nguyen@example.com', '0945678901', '1999-09-19', 'Nu'),
    ('P0006', 'Vu Thi Bao', 'bao.vu@example.com', '0956789012', '2000-10-20', 'Nu'),
    ('P0007', 'Doan Minh Hoang', 'hoang.doan@example.com', '0967890123', '2001-11-21', 'Nam'),
    ('P0008', 'Nguyen Thi Thanh', 'thanh.nguyen@example.com', '0978901234', '2002-12-22', 'Nu'),
    ('P0009', 'Trinh Bao Vy', 'vy.trinh@example.com', '0989012345', '2003-01-23', 'Nu'),
    ('P0010', 'Bui Hoang Nam', 'nam.bui@example.com', '0990123456', '2004-02-24', 'Nam');
    
    INSERT INTO flight(flight_id, airline_name, departure_airport, arrival_airport, departure_time, arrival_time, ticket_price) 
    VALUES
    ('F001', 'VietJet Air', 'Tan Son Nhat', 'Nha Trang', '2025-03-01 08:00:00', '2025-03-01 10:00:00', 150.5),
    ('F002', 'Vietnam Airlines', 'Noi Bai', 'Hanoi', '2025-03-01 09:00:00', '2025-03-01 11:30:00', 200.0),
    ('F003', 'Bamboo Airways', 'Da Nang', 'Phu Quoc', '2025-03-01 10:00:00', '2025-03-01 12:00:00', 120.8),
    ('F004', 'Vietravel Airlines', 'Can Tho', 'Ho Chi Minh', '2025-03-01 11:00:00', '2025-03-01 12:30:00', 180.0);
    
INSERT INTO booking(booking_id, passenger_id, flight_id, booking_date, booking_status, ticket_quantity) 
VALUES
    (1, 'P0001', 'F001', '2025-02-20', 'Confirmed', 1),
    (2, 'P0002', 'F002', '2025-02-21', 'Cancelled', 2),
    (3, 'P0003', 'F003', '2025-02-22', 'Pending', 1),
    (4, 'P0004', 'F004', '2025-02-23', 'Confirmed', 3),
    (5, 'P0005', 'F001', '2025-02-24', 'Pending', 1),
    (6, 'P0006', 'F002', '2025-02-25', 'Confirmed', 2),
    (7, 'P0007', 'F003', '2025-02-26', 'Cancelled', 1),
    (8, 'P0008', 'F004', '2025-02-27', 'Pending', 4),
    (9, 'P0009', 'F001', '2025-02-28', 'Confirmed', 1),
    (10, 'P0010', 'F002', '2025-02-28', 'Pending', 1),
    (11, 'P0001', 'F003', '2025-03-01', 'Confirmed', 3),
    (12, 'P0002', 'F004', '2025-03-02', 'Cancelled', 1),
    (13, 'P0003', 'F001', '2025-03-03', 'Pending', 2),
    (14, 'P0004', 'F002', '2025-03-04', 'Confirmed', 1),
    (15, 'P0005', 'F003', '2025-03-05', 'Cancelled', 2),
    (16, 'P0006', 'F004', '2025-03-06', 'Pending', 1),
    (17, 'P0007', 'F001', '2025-03-07', 'Confirmed', 3),
    (18, 'P0008', 'F002', '2025-03-08', 'Cancelled', 2),
    (19, 'P0009', 'F003', '2025-03-09', 'Pending', 1),
    (20, 'P0010', 'F004', '2025-03-10', 'Confirmed', 1);
    
    
-- Viết câu UPDATE cho phép cập nhật trạng thái thanh toán trong bảng Payment:
-- Cập nhật trạng thái thanh toán thành "Success" nếu số tiền thanh toán (payment_amount) > 0 và phương thức thanh toán là "Credit Card".
set sql_safe_updates = 0;
UPDATE Payment
SET payment_status = 'Success'
WHERE payment_amount > 0
AND payment_method = 'Credit Card';

-- Cập nhật trạng thái thanh toán thành "Pending" nếu phương thức thanh toán là "Bank Transfer" và số tiền thanh toán nhỏ hơn 100
UPDATE Payment
SET payment_status = 'Pending'
WHERE payment_method = 'Bank Transfer'
AND payment_amount < 100;

-- Chỉ cập nhật trạng thái thanh toán cho những giao dịch có ngày thanh toán (payment_date) là trước ngày hiện tại(CURRENT_DATE)
UPDATE Payment
SET payment_status = 'Pending'
WHERE payment_method = 'Bank Transfer'
AND payment_amount < 100
AND payment_date < CURRENT_DATE;


-- 3. Xóa các bản ghi trong bảng Payment nếu trạng thái thanh toán là "Pending" và phương thức thanh toán là "Cash".
DELETE FROM Payment
WHERE payment_status = 'Pending'
AND payment_method = 'Cash';


-- PHẦN 4: Truy vấn dữ liệu
-- Lấy thông tin 5 hành khách gồm mã, tên, email, ngày sinh, và giới tính, sắp xếp theo tên hành khách tăng dần
SELECT passenger_id, passenger_full_name, passenger_email, passenger_bod, passenger_gender
FROM passenger
ORDER BY passenger_full_name ASC
LIMIT 5;

-- . Lấy thông tin các chuyến bay gồm mã, tên hãng hàng không, sân bay khởi hành và sân bay đến, sắp xếp theo giá vé giảm dần
select flight_id, airline_name, departure_airport, arrival_airport
from flight 
order by ticket_price desc;

