create table book(
	book_id serial primary key,
	title varchar(255),
	author varchar(100),
	genre varchar(50),
	price decimal(10,2),
	description text,
	created_at timestamp default current_timestamp
);

-- Tạo các chỉ mục phù hợp để tối ưu truy vấn sau
create index idx_book_genre on book using btree(genre);
create index idx_book_author_trgm on book using gin(author gin_trgm_ops);

-- So sánh thời gian truy vấn trước và sau khi tạo Index (dùng EXPLAIN ANALYZE)
explain analyze select * from book where genre = 'Fantasy';
explain analyze select * from book where ilike '%Rowling%';

-- Tạo một Clustered Index (sử dụng lệnh CLUSTER) trên bảng book theo cột genre và kiểm tra sự khác biệt trong hiệu suất
cluster book using idx_book_genre;


