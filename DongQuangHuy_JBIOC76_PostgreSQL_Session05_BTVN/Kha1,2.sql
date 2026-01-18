create table products(
	product_id serial primary key,
	product_name varchar(100) not null,
	category varchar(100) not null
);

create table orders(
	order_id int primary key,
	product_id int references products(product_id),
	quantity int,
	total_price bigint
);

insert into products (product_id, product_name, category) values
(1, 'laptop dell', 'electronics'),
(2, 'iphone 15', 'electronics'),
(3, 'bàn học gỗ', 'furniture'),
(4, 'ghế xoay', 'furniture');

insert into orders (order_id, product_id, quantity, total_price) values
(101, 1, 2, 2200),
(102, 2, 3, 3300),
(103, 3, 5, 2500),
(104, 4, 4, 1600),
(105, 1, 1, 1100);

select * from products;
select * from orders;

--Viết truy vấn hiển thị tổng doanh thu (SUM(total_price))
--và số lượng sản phẩm bán được (SUM(quantity)) cho từng 
--nhóm danh mục (category)
select p.category, sum(o.total_price) as total_sales, sum(o.quantity) as total_quantity
from products p join orders o on p.product_id = o.product_id
group by p.category;

--Chỉ hiển thị những nhóm có tổng doanh thu lớn hơn 2000
select p.category, sum(o.total_price) as total_sales, sum(o.quantity) as total_quantity
from products p join orders o on p.product_id = o.product_id
group by p.category having sum(o.total_price) > 2000;

--Sắp xếp kết quả theo tổng doanh thu giảm dần

select p.category, sum(o.total_price) as total_sales, sum(o.quantity) as total_quantity
from products p join orders o on p.product_id = o.product_id
group by p.category
order by total_sales desc;

--Viết truy vấn con (Subquery) để tìm sản phẩm có
--doanh thu cao nhất trong bảng orders
select p.product_name, t.total_revenue
from(select product_id, sum(total_price) "total_revenue"
	from orders
	group by product_id) t join products p on p.product_id = t.product_id
where t.total_revenue = (select max(total_revenue) from(select product_id, sum(total_price) "total_revenue"
														from orders
														group by product_id) x);

--Viết truy vấn hiển thị tổng doanh thu theo
--từng nhóm category (dùng JOIN + GROUP BY)
--Cách 1:
select p.category, sum(tong.total_revenue) as "Tổng doanh thu"
from(select product_id, sum(total_price) total_revenue
	from orders
	group by product_id) tong join products p on tong.product_id = p.product_id
group by p.category;
--Cách 2:
select p.category, sum(o.total_price)
from products p join orders o on p.product_id = o.product_id
group by p.category;

--Dùng INTERSECT để tìm ra nhóm category có sản phẩm
--bán chạy nhất (ở câu 1) cũng nằm trong danh sách nhóm
--có tổng doanh thu lớn hơn 3000
select p.category from
(select product_id, sum(quantity) as amount_product from orders group by product_id) t join products p
on t.product_id = p.product_id
where t.amount_product = (select max(x.amount_product) from (select product_id, sum(quantity) as amount_product from orders
															group by product_id) x)

intersect
select p.category
from products p join orders o on p.product_id = o.product_id
group by p.category having sum(o.total_price) > 3000;








