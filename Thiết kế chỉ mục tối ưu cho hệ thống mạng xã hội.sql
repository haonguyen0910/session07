create table post (
  post_id serial primary key,
  user_id int not null,
  content text,
  tags text[],
  created_at timestamp default current_timestamp,
  is_public boolean default true
);

create table post_like (
  user_id int not null,
  post_id int not null,
  liked_at timestamp default current_timestamp,
  primary key (user_id, post_id)
);

insert into post (user_id, content, tags, created_at, is_public) values
(1, 'du lich da lat rat dep', array['travel', 'dalat'], now() - interval '2 days', true),
(2, 'am thuc sai gon', array['food', 'saigon'], now() - interval '10 days', true),
(1, 'du lich phu quoc', array['travel', 'beach'], now() - interval '5 days', true),
(3, 'bai viet rieng tu', array['private'], now() - interval '1 days', false),
(2, 'du lich sapa', array['travel', 'mountain'], now() - interval '3 days', true);

insert into post_like (user_id, post_id) values
(1, 1),
(2, 1),
(3, 3),
(1, 5);

-- Tạo Expression Index sử dụng LOWER(content) để tăng tốc tìm kiếm
create index idx_post_content_lower
on post (lower(content));

explain analyze
select *
from post
where is_public = true and lower(content) like '%du lich%';

-- Tạo GIN Index cho cột tags
create index idx_post_tags_gin
on post
using gin (tags);

/*Tối ưu hóa truy vấn tìm bài đăng mới trong 7 ngày gần nhất:
Tạo Partial Index cho bài viết công khai gần đây:*/
create index idx_post_recent_public
on post (created_at desc)
where is_public = true;

-- Phân tích chỉ mục tổng hợp (Composite Index):
create index idx_post_user_recent
on post (user_id, created_at desc);



