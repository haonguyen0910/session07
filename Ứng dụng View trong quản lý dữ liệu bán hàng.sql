create table customer (
  customer_id serial primary key,
  full_name varchar(100) not null,
  email varchar(100),
  phone varchar(15)
);

create table orders (
  order_id serial primary key,
  customer_id int not null references customer(customer_id),
  total_amount numeric(10,2) not null,
  order_date date default current_date
);

insert into customer (full_name, email, phone) values
('nguyen van a', 'a@email.com', '0901234567'),
('tran thi b', 'b@email.com', '0912345678'),
('le van c', 'c@email.com', '0923456789');

insert into orders (customer_id, total_amount, order_date) values
(1, 500.00, '2025-01-05'),
(1, 300.00, '2025-01-20'),
(2, 1000.00, '2025-02-10'),
(3, 750.00, '2025-02-15');

/*Tạo một View tên v_order_summary hiển thị:
full_name, total_amount, order_date
(ẩn thông tin email và phone)*/
create or replace view v_order_summary as
select
  c.full_name,
  o.total_amount,
  o.order_date
from customer c
join orders o
  on c.customer_id = o.customer_id;

-- Viết truy vấn để xem tất cả dữ liệu từ View
select * from v_order_summary;

-- Cập nhật tổng tiền đơn hàng thông qua View (gợi ý: dùng WITH CHECK OPTION nếu cần)
create or replace view v_order_summary as
select
  c.full_name,
  o.total_amount,
  o.order_date,
  o.order_id
from customer c
join orders o
  on c.customer_id = o.customer_id
with check option;

-- Tạo một View thứ hai v_monthly_sales thống kê tổng doanh thu mỗi tháng
create or replace view v_monthly_sales as
select
  to_char(order_date, 'yyyy-mm') as month,
  sum(total_amount) as total_revenue
from orders
group by to_char(order_date, 'yyyy-mm')
order by month;

-- Thử DROP View và ghi chú sự khác biệt giữa DROP VIEW và DROP MATERIALIZED VIEW trong PostgreSQL
drop view v_order_summary;


























