create database BookStoreDB;

use BookStoreDB;
create table Category(
category_id int auto_increment primary key not null,
category_name varchar(100) not null,
description varchar(255)
);
create table Book(
book_id int auto_increment primary key not null,
title varchar(150) not null,
status int default 1,
publish_date Date,
price Decimal(10,2),
category_id int ,
foreign key( category_id) references Category( category_id)
);
create table BookOder(
order_id int auto_increment primary key not null,
customer_name varchar(100) not null,
book_id int,
foreign key( book_id) references Book( book_id) on delete cascade,
order_date Date default(current_date),
delivery_date Date
);
-- Thêm cột author_name (V ARCHAR(100), NOT NULL) vào bảng book
alter table Book
add author_name varchar(100) not null;
-- Thay đổi cột customer _name trong bảng BookOrder thành varchar(200)
alter table BookOder
modify customer_name varchar(200);
-- Thêm ràng buộc check cho bookoder để đảm bảo delivery_date luôn lớn hơn hoặc bằng oder_date
alter table BookOder
add constraint CHK_DeliveryDate
check (delivery_date >= order_date ),
modify order_date varchar(200);

INSERT INTO Category( category_id, category_name, description) values
(1, 'IT & Tech', 'Sách lập trình'),
(2, 'Business', 'Sách kinh doanh'),
(3, 'Novel', 'Tiểu thuyết');

INSERT INTO Book (book_id, title, status, publish_date, price, category_id, author_name) VALUES
(1, 'Clean Code', 1, '2020-05-10', 500000, 1, 'Robert C. Martin'),
(2, 'Đắc Nhân Tâm', 0, '2018-08-20', 150000, 2, 'Dale Carnegie'),
(3, 'JavaScript Nâng cao', 1, '2023-01-15', 350000, 1, 'Kyle Simpson'),
(4, 'Nhà Giả Kim', 0, '2015-11-25', 120000, 3, 'Paulo Coelho');

INSERT INTO BookOder ( customer_name, book_id, order_date, delivery_date) VALUES
( 'Nguyen Hai Nam ', 1, '2025-01-10', '2025-01-15'),
( 'Tran Bao Ngoc  ', 3, '2025-02-05', '2025-02-10'),
( 'Le Hoang Yen', 4, '2025-03-12', NULL);
update book
set price =+ 5000
where catefory_id =(
select category_id
from category
where category_id =1
);
alter table oder_date
modify bookoder varchar (200);

