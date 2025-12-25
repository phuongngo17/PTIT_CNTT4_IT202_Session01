use social_network_pro;

-- Viết procedure tên CalculateUserActivityScore nhận IN p_user_id (INT), trả về OUT activity_score (INT).
-- Điểm được tính: mỗi post +10 điểm, mỗi comment +5 điểm, mỗi like nhận được +3 điểm. 
-- Sử dụng CASE hoặc IF để phân loại mức hoạt động (ví dụ: >500 “Rất tích cực”, 200-500 “Tích cực”, <200 “Bình thường”) và trả thêm OUT activity_level (VARCHAR(50)).
-- Gợi ý: Dùng các SELECT COUNT riêng cho posts, comments, likes (JOIN posts và likes), tính tổng điểm, sau đó dùng CASE để xác định level.

DELIMITER $$ 
create procedure CalculateUserActivityScore(in p_user_id int, out activity_score int, out activity_level varchar(50))
begin 
	declare post_count int default 0;
    declare comment_count int default 0;
    declare like_count int default 0;
    -- Đếm số bài viết
    select count(*) into post_count from posts
    where user_id = p_user_id;

    -- Đếm số bình luận
    select count(*) into comment_count from comments
	where user_id = p_user_id;

    -- Đếm số lượt like nhận được (like vào post của user)
    SELECT COUNT(*) into like_count from likes l
    join posts p on l.post_id = p.post_id
    where p.user_id = p_user_id;

    -- Tính tổng điểm
    set activity_score = post_count * 10 + comment_count * 5 + like_count * 3;

    -- Phân loại mức độ hoạt động
    case
        when activity_score > 500 then
			 set activity_level = 'Rất tích cực';
        when activity_score between 200 and 500 then
            set activity_level = 'Tích cực';
        else
            set activity_level = 'Bình thường';
    end case;

end $$
DELIMITER $$ ;
-- Gọi thủ tục trên select ra activity_score và activity_level
call CalculateUserActivityScore(1, @score, @level);
select @score as activity_score,@level as activity_level;

-- Xóa thủ tục vừa khởi tạo trên
drop procedure CalculateUserActivityScore;