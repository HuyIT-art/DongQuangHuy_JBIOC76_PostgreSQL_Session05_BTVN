create table customers (
    customer_id serial primary key,
    customer_name varchar(100),
    city varchar(50)
);
drop table customers;
drop table orders;
drop table order_items;
create table orders (
    order_id serial primary key,
    customer_id int references customers(customer_id),
    order_date date,
    total_amount numeric(10,2)
);

create table order_items (
    item_id serial primary key,
    order_id int references orders(order_id),
    product_name varchar(100),
    quantity int,
    price numeric(10,2)
);

insert into customers (customer_name, city) values
('nguyễn văn a', 'hà nội'),
('trần thị b', 'đà nẵng'),
('lê văn c', 'hồ chí minh'),
('phạm thị d', 'hà nội');

insert into orders (customer_id, order_date, total_amount) values
(1, '2025-01-10', 3000),
(1, '2025-02-05', 2500),
(2, '2025-01-20', 1500),
(3, '2025-02-15', 4000),
(4, '2025-03-01', 800);

insert into order_items (order_id, product_name, quantity, price) values
(1, 'laptop dell', 1, 3000),
(2, 'bàn học gỗ', 3, 500),
(2, 'ghế xoay', 1, 1000),
(3, 'tai nghe', 1, 1500),
(4, 'iphone 15', 2, 2000),
(5, 'chuột máy tính', 2, 400);

--ALIAS:
--Hiển thị danh sách tất cả các đơn hàng với các cột:
--Tên khách (customer_name)
--Ngày đặt hàng (order_date)
--Tổng tiền (total_amount)
select c.customer_name "Tên khách", o.order_date "Ngày đặt hàng", o.total_amount "Tổng tiền"
from customers c join orders o on c.customer_id = o.customer_id;

--Aggregate Functions:
--Tính các thông tin tổng hợp:
--Tổng doanh thu (SUM(total_amount))
select sum(total_amount) as "Tổng doanh thu"
from orders;
--Trung bình giá trị đơn hàng (AVG(total_amount))
select avg(total_amount) as "Giá trị trung bình"
from orders;
--Đơn hàng lớn nhất (MAX(total_amount))
select max(total_amount) as "Đơn hàng lớn nhất"
from orders;
--Đơn hàng nhỏ nhất (MIN(total_amount))
select min(total_amount) as "Đơn hàng nhỏ nhất"
from orders;
--Số lượng đơn hàng (COUNT(order_id))
select count(order_id) as "Số lượng đơn hàng"
from orders;


--GROUP BY / HAVING:
--Tính tổng doanh thu theo từng thành phố
--chỉ hiển thị những thành phố có tổng doanh thu lớn hơn 1.000
select c.city, sum(o.total_amount) "Tổng doanh thu"
from customers c join orders o on c.customer_id = o.customer_id
group by c.city having sum(o.total_amount) > 1000;

--JOIN:
--Liệt kê tất cả các sản phẩm đã bán, kèm:
--Tên khách hàng
--Ngày đặt hàng
--Số lượng và giá
--(JOIN 3 bảng customers, orders, order_items)
select c.customer_name, i.product_name, i.quantity, i.price, o.order_date
from customers c join orders o on c.customer_id = o.customer_id join order_items i on o.order_id = i.order_id;

--Subquery:
--Tìm tên khách hàng có tổng doanh thu cao nhất.
--Gợi ý: Dùng SUM(total_amount) trong subquery để tìm MAX
select c.customer_name, c.customer_id, sum(o.total_amount)
from customers c join orders o on c.customer_id = o.customer_id
group by c.customer_name, c.customer_id having sum(o.total_amount)= (select max(k.total_revenue)
																	from (select customer_id, sum(total_amount) total_revenue from orders
																	group by customer_id) k);

--UNION và INTERSECT:
--Dùng UNION để hiển thị danh sách tất cả thành phố có khách hàng hoặc có đơn hàng
select city
from customers
union
select c.city from customers c join orders o on c.customer_id = o.customer_id;

--Dùng INTERSECT để hiển thị các thành phố vừa có khách hàng vừa có đơn hàng
select city
from customers
intersect
select c.city from customers c join orders o on c.customer_id = o.customer_id;













