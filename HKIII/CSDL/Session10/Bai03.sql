USE social_network_mini;
-- Viết câu truy vấn Select tìm tất cả những User ở Hà Nội. Sử dụng EXPLAIN ANALYZE để kiểm tra truy vấn thực tế
select * from users
where  hometown = 'Hà Nội';

-- Tạo một chỉ mục có tên idx_hometown cho cột hometown của bảng User
select * from users;
select * from posts;
create unique index idx_hometown on users(hometown);
-- Chạy lại yêu cầu số (2) với EXPLAIN ANALYZE để kiểm tra kết quả sau khi đánh chỉ mục . So sánh kết quả trước và sau khi đánh chỉ mục
select * from users
where hometown = 'Hà Nội';

drop index idx_hometown on users;