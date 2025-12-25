CREATE DATABASE bai_01;
USE bai_01;

CREATE TABLE accounts (
	account_id INT PRIMARY KEY,
    account_name VARCHAR(50) NOT NULL,
    balance DECIMAL(10,2) NOT NULL
);
INSERT INTO accounts (account_name, balance) VALUES 
('Nguyễn Văn An', 1000.00),
('Trần Thị Bảy', 500.00);

 /* Viết một Stored Procedure trong MySQL để thực hiện transaction nhằm chuyển tiền từ tài khoản này sang tài khoản khác
 Tham số đầu vào của Stored Procedure:
from_account (INT) - ID của tài khoản gửi tiền.
to_account (INT) - ID của tài khoản nhận tiền.
amount (DECIMAL(10,2)) - Số tiền cần chuyển.*/


DELIMITER $$

CREATE PROCEDURE pr_money (
    IN from_account INT,
    IN to_account INT,
    IN amount DECIMAL(10,2)
)
BEGIN
    DECLARE current_balance DECIMAL(10,2);

    -- Bắt đầu transaction
    START TRANSACTION;

    -- Lấy số dư tài khoản gửi
    SELECT balance INTO current_balance
    FROM accounts
    WHERE account_id = from_account;

    -- Kiểm tra số dư
    IF current_balance >= amount THEN
        -- Trừ tiền từ tài khoản gửi
        UPDATE accounts
        SET balance = balance - amount
        WHERE account_id = from_account;

        -- Cộng tiền vào tài khoản nhận
        UPDATE accounts
        SET balance = balance + amount
        WHERE account_id = to_account;

        -- Xác nhận giao dịch
        COMMIT;
    ELSE
        -- Nếu không đủ tiền thì rollback
        ROLLBACK;
    END IF;
END$$

DELIMITER ;

-- F09 – BÁO CÁO HOẠT ĐỘNG USER Thống kê số lượng bài viết, lượt thích, bình luận
CREATE VIEW view_user_activity AS
SELECT u.user_id, u.username,
       COUNT(DISTINCT p.post_id) posts,
       COUNT(DISTINCT l.post_id) likes
FROM users u
LEFT JOIN posts p ON u.user_id=p.user_id
LEFT JOIN likes l ON u.user_id=l.user_id
GROUP BY u.user_id;

-- F10 – GỢI Ý KẾT BẠN Hệ thống gợi ý bạn bè dựa trên mối quan hệ bạn của bạn. 
DELIMITER $$

CREATE PROCEDURE sp_suggest_friends(IN p_user INT)
BEGIN
    SELECT DISTINCT f2.friend_id AS suggested_friend
    FROM friends f1
    JOIN friends f2 ON f1.friend_id = f2.user_id
    WHERE f1.user_id = p_user
      AND f2.friend_id <> p_user
      AND f2.friend_id NOT IN (
          SELECT friend_id FROM friends WHERE user_id=p_user
      );
END$$
DELIMITER ;