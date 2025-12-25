USE bai_01;

-- Tạo một view tên view_user_post hiển thị danh sách các User với các cột: user_id(mã người dùng) và total_user_post (Tổng số bài viết mà từng người dùng đã đăng)
create or replace view view_user_post as
select us.user_id, count(p.post_id) as 'tổng số bài viết' from users us
join posts p on us.user_id = p.user_id
group by us.user_id;

-- Tiến hành hiển thị lại view_user_post để kiểm chứng
select * from view_user_post;

--  Kết hợp view view_user_post với bảng users để hiển thị các cột: full_name(họ tên) và  total_user_post (Tổng số bài viết mà từng người dùng đã đăng)
create or replace view view_user_post as
select us.user_id,us.full_name, count(p.post_id) as 'tổng số bài viết' from users us
join posts p on us.user_id = p.user_id
group by us.user_id;
select * from view_user_post;
