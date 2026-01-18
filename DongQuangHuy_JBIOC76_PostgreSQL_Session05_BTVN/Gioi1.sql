create table customers(
	customer_id serial primary key,
	customer_name varchar(45) not null,
	city varchar(100) not null
);
drop table customers;
drop table orders;
drop table order_items;
create table orders(
	order_id int primary key,
	customer_id int references customers(customer_id),
	order_date date not null,
	total_price int
);

create table order_items(
	item_id serial primary key,
	order_id int references orders(order_id),
	product_id int references products(product_id),
	quantity int,
	price int
);

insert into customers (customer_id, customer_name, city) values
(1, 'nguyễn văn a', 'hà nội'),
(2, 'trần thị b', 'đà nẵng'),
(3, 'lê văn c', 'hồ chí minh'),
(4, 'phạm thị d', 'hà nội');

insert into orders (order_id, customer_id, order_date, total_price) values
(101, 1, '2024-12-20', 3000),
(102, 2, '2025-01-05', 1500),
(103, 1, '2025-02-10', 2500),
(104, 3, '2025-02-15', 4000),
(105, 4, '2025-03-01', 800);

insert into order_items (item_id, order_id, product_id, quantity, price) values
(1, 101, 1, 2, 1500),
(2, 102, 2, 1, 1500),
(3, 103, 3, 5, 500),
(4, 104, 2, 4, 1000);

--Viết truy vấn hiển thị tổng doanh thu và 
--tổng số đơn hàng của mỗi khách hàng:
--Chỉ hiển thị khách hàng có tổng doanh thu > 2000
--Dùng ALIAS: total_revenue và order_count
select o.customer_id,
sum(o.total_price) total_revenue, count(o.order_id) order_count
from customers c join orders o on c.customer_id = o.customer_id
group by o.customer_id
having sum(total_price) > 2000;

--Viết truy vấn con (Subquery) để tìm doanh thu trung bình của tất cả khách hàng
--Sau đó hiển thị những khách hàng có doanh thu lớn hơn mức trung bình đó
select customer_id, sum(total_price) total_revenue
from orders
group by customer_id
having sum(total_price) > (select avg(t.total_revenue) from(select customer_id, sum(total_price) total_revenue
															from orders group by customer_id) t);
							
--Dùng HAVING + GROUP BY để lọc ra thành phố có tổng doanh thu cao nhất
select c.city, sum(t.total_revenue)
from(select customer_id, sum(total_price) total_revenue
 	from orders group by customer_id) t join customers c on t.customer_id = c.customer_id
group by c.city having sum(t.total_revenue) = (select sum(t.total_revenue) "Tổng doanh thu"
											  from(select customer_id, sum(total_price) total_revenue
											  from orders group by customer_id) t join customers c on t.customer_id = c.customer_id
										      group by c.city
											  order by "Tổng doanh thu" desc
											  limit 1);


--(Mở rộng) Hãy dùng INNER JOIN giữa customers, orders, order_items để hiển thị chi tiết:
--Tên khách hàng, tên thành phố, tổng sản phẩm đã mua, tổng chi tiêu
select c.customer_name, c.city, k.order_count "Tổng sản phẩm đã mua",
k.total_revenue "Tổng chi tiêu"
	from(select o.customer_id, sum(i.quantity) order_count,
	 sum(o.total_price) total_revenue
	 from orders o left join order_items i on o.order_id = i.order_id
	 group by o.customer_id) k join customers c on k.customer_id = c.customer_id;









