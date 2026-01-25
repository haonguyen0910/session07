create table customer (
  customer_id serial primary key,
  full_name varchar(100),
  region varchar(50)
);

create table orders (
  order_id serial primary key,
  customer_id int references customer(customer_id),
  total_amount numeric(10,2),
  order_date date,
  status varchar(20)
);

create table product (
  product_id serial primary key,
  name varchar(100),
  price numeric(10,2),
  category varchar(50)
);

create table order_detail (
  order_id int references orders(order_id),
  product_id int references product(product_id),
  quantity int
);

insert into customer (full_name, region) values
('nguyen van a', 'north'),
('tran thi b', 'south'),
('le van c', 'central'),
('pham thi d', 'south');

insert into orders (customer_id, total_amount, order_date, status) values
(1, 500.00, '2025-01-05', 'completed'),
(1, 300.00, '2025-02-10', 'completed'),
(2, 1000.00, '2025-01-15', 'completed'),
(3, 700.00, '2025-02-05', 'pending'),
(4, 900.00, '2025-02-20', 'completed');

insert into product (name, price, category) values
('ao thun', 100.00, 'clothes'),
('quan jean', 200.00, 'clothes'),
('giay the thao', 500.00, 'shoes');

insert into order_detail (order_id, product_id, quantity) values
(1, 1, 2),
(1, 2, 1),
(2, 1, 3),
(3, 3, 2),
(4, 2, 1),
(5, 3, 1);

-- Tạo View tổng hợp doanh thu theo khu vực
create or replace view v_revenue_by_region as
select
  c.region,
  sum(o.total_amount) as total_revenue
from customer c
join orders o
  on c.customer_id = o.customer_id
group by c.region;

-- Viết truy vấn xem top 3 khu vực có doanh thu cao nhất
select *
from v_revenue_by_region
order by total_revenue desc
limit 3;

-- Tạo View chi tiết đơn hàng có thể cập nhật được
create or replace view v_order_updatable as
select
  order_id,
  customer_id,
  total_amount,
  order_date,
  status
from orders
with check option;

-- Cập nhật status của đơn hàng thông qua View này
update v_order_updatable
set status = 'completed'
where order_id = 4;

-- Kiểm tra hành vi khi vi phạm điều kiện WITH CHECK OPTION
update v_order_updatable
set status = 'pending'
where order_id = 1;

-- Tạo View phức hợp
create or replace view v_revenue_above_avg as
select *
from v_revenue_by_region
where total_revenue >
(
  select avg(total_revenue)
  from v_revenue_by_region
);




























