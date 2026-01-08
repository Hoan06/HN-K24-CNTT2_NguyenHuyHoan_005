create database hackathon;

use hackathon;

create table creators(
	creator_id varchar(5) primary key,
    creator_name varchar(100) not null,
    creator_email varchar(100) not null unique,
    creator_phone varchar(15) not null unique,
    creator_platform varchar(50) not null
);

create table studios(
	studio_id varchar(5) primary key,
    studio_name varchar(100) not null,
    studio_location varchar(100) not null,
    hourly_price decimal(10,2) not null,
    studio_status varchar(20) not null
);

create table live_sessions(
	session_id int primary key auto_increment,
    creator_id varchar(5) not null,
    studio_id varchar(5) not null,
    session_date date not null,
    duration_hours int not null,
    foreign key(creator_id) references creators(creator_id),
    foreign key(studio_id) references studios(studio_id)
);

create table payment(
	payment_id int primary key auto_increment,
    session_id int not null,
    payment_method varchar(50) not null,
    payment_amount decimal(10,2) not null,
    payment_date date not null,
    foreign key(session_id) references live_sessions(session_id)
);

insert into creators (creator_id , creator_name , creator_email , creator_phone , creator_platform) values
('CR01' , 'Nguyen Van A' , 'a@live.com' , '0901111111' , 'Tiktok'),
('CR02' , 'Nguyen Van B' , 'b@live.com' , '0902222222' , 'Youtube'),
('CR03' , 'Nguyen Van C' , 'c@live.com' , '0903333333' , 'Facebook'),
('CR04' , 'Nguyen Van D' , 'd@live.com' , '0904444444' , 'Tiktok'),
('CR05' , 'Nguyen Van E' , 'e@live.com' , '0905555555' , 'Shopee live');

insert into studios (studio_id , studio_name , studio_location , hourly_price , studio_status) values
('ST01' , 'Studio A' , 'Ha Noi' , 20.00 , 'Available'),
('ST02' , 'Studio B' , 'HCM' , 25.00 , 'Available'),
('ST03' , 'Studio C' , 'Danang' , 30.00 , 'Booked'),
('ST04' , 'Studio D' , 'Ha Noi' , 22.00 , 'Available'),
('ST05' , 'Studio E' , 'Can Tho' , 18.00 , 'Maintenance');

insert into live_sessions (session_id , creator_id , studio_id , session_date , duration_hours) values 
( 1 , 'CR01' , 'ST01' , '2025-05-01' , 3),
( 2 , 'CR02' , 'ST02' , '2025-05-02' , 4),
( 3 , 'CR03' , 'ST03' , '2025-05-03' , 2),
( 4 , 'CR01' , 'ST04' , '2025-05-04' , 5),
( 5 , 'CR05' , 'ST02' , '2025-05-05' , 1);

insert into payment (payment_id , session_id , payment_method , payment_amount , payment_date) values
( 1 , 1 , 'Cash' , 60.00 , '2025-05-01'),
( 2 , 2 , 'Credit Card' , 100.00 , '2025-05-02'),
( 3 , 3 , 'Bank Transfer' , 60.00 , '2025-05-03'),
( 4 , 4 , 'Credit Card' , 110.00 , '2025-05-04'),
( 5 , 5 , 'Cash' , 25.00 , '2025-05-05');

select * from creators;

-- Cập nhật creator_platform của creator CR03 thành "YouTube" 
update creators
set creator_platform = 'YouTube'
where creator_id = 'CR03';

-- Do studio ST05 hoạt động trở lại, cập nhật studio_status = 'Available'  và giảm hourly_price 10%
select * from studios;

update studios 
set studio_status = 'Available' , hourly_price =  hourly_price * 0.9
where studio_id = 'ST05';

-- Xóa các payment có payment_method = 'Cash' và payment_date trước ngày 2025-05-03
select * from payment;

delete 
from payment
where payment_method = 'Cash' and payment_date < '2025-05-03';

-- Phần 2
-- Liệt kê studio có studio_status = 'Available' và hourly_price > 20
select studio_name from studios 
where studio_status = 'Available' and hourly_price > 20;

-- Lấy thông tin creator (creator_name, creator_phone) có nền tảng là TikTok
select creator_name 'Tên creator' , creator_phone 'Số điện thoại' from creators
where creator_platform = 'Tiktok'; 


-- Hiển thị danh sách studio gồm studio_id, studio_name, hourly_price sắp xếp theo giá thuê giảm dần
select studio_id 'Id studio' , studio_name 'Tên studio' , hourly_price 'Giá' from studios
order by hourly_price desc;

-- Lấy 3 payment đầu tiên có payment_method = 'Credit Card'
select payment_id 'Id thanh toán' from payment
where payment_method = 'Credit Card'
limit 3;

-- Hiển thị danh sách creator gồm creator_id, creator_name bỏ qua 2 bản ghi đầu và lấy 2 bản ghi tiếp theo
select creator_id 'Id creator' , creator_name 'Tên creator' from creators 
limit 2 offset 2;

-- Phần 3
-- Hiển thị danh sách livestream gồm: session_id, creator_name, studio_name, duration_hours, payment_amount
select l.session_id 'Id session' , c.creator_name 'Tên creator' , s.studio_name 'Tên studio' , l.duration_hours 'Giờ thuê' , p.payment_amount 'Số tiền thanh toán'
from live_sessions l
join  creators c on l.creator_id = c.creator_id
join studios s on l.studio_id = s.studio_id
join payment p on p.session_id = l.session_id;

-- Liệt kê tất cả studio và số lần được sử dụng (kể cả studio chưa từng được thuê)
select s.studio_name 'Tên studio' , count(l.studio_id) 'Số lần sử dụng' from studios s
left join live_sessions l on s.studio_id = l.studio_id
group by s.studio_id;


-- Tính tổng doanh thu theo từng payment_method
select payment_method 'Tên method' , sum(payment_amount) 'Tổng doanh thu' from payment p
group by p.payment_method;

-- Thống kê số session của mỗi creator chỉ hiển thị creator có từ 2 session trở lên
select c.creator_name 'Tên creator' , count(c.creator_id) 'Số session' from live_sessions l
join creators c on l.creator_id = c.creator_id
group by c.creator_id
having count(c.creator_id) >= 2;

-- Lấy studio có hourly_price cao hơn mức trung bình của tất cả studio
select s.studio_name 'Tên studio' from studios s
where s.hourly_price > (select avg(hourly_price) from studios);

-- Hiển thị creator_name, creator_email của những creator đã từng livestream tại Studio B
select c.creator_name 'Tên creator' , c.creator_email 'Email creator' from creators c
where c.creator_id in(
	select creator_id from live_sessions l  
	join studios s on l.studio_id = s.studio_id
	where s.studio_name = 'Studio B'
	);
    
-- Hiển thị báo cáo tổng hợp gồm: session_id, creator_name, studio_name, payment_method, payment_amount
select l.session_id 'Id session' , c.creator_name 'Tên creator' , s.studio_name 'Tên studio' , p.payment_method 'Phương thức thanh toán' , p.payment_amount 'Số tiền thanh toán'
 from live_sessions l
 join creators c on l.creator_id = c.creator_id
 join studios s on l.studio_id = s.studio_id
 join payment p on p.session_id = l.session_id;









