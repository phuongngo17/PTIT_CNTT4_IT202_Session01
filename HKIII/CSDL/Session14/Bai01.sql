CREATE DATABASE bai_01;
USE bai_01;

CREATE TABLE users(
	user_id int primary key auto_increment,
    username varchar(50) not null,
    posts_count int default 0
);
CREATE TABLE posts (
	post_id int primary key auto_increment,
    user_id int not null,
    content text not null,
    created_at datetime default current_timestamp(),
    foreign key(user_id) references users(user_id)
);

INSERT INTO users (username) VALUES ('Nguyen Van A'), ('Tran Thi B');

START TRANSACTION;
INSERT INTO posts (user_id, content) VALUES (1, 'Bài viết đầu tiên của Nguyen Van A');
UPDATE users SET posts_count = posts_count + 1
WHERE user_id = 1;
COMMIT;

SELECT * FROM users;
SELECT * FROM posts;

START TRANSACTION;

INSERT INTO posts (user_id, content)
VALUES (999, 'Bài viết lỗi do user_id không tồn tại');

UPDATE users
SET posts_count = posts_count + 1
WHERE user_id = 999;

ROLLBACK;
