use social_network_pro;

-- Viết stored procedure tên CalculateBonusPoints nhận hai tham số:
-- p_user_id (INT, IN) – ID của user
-- p_bonus_points (INT, INOUT) – Điểm thưởng ban đầu (khi gọi procedure, bạn truyền vào một giá trị điểm khởi đầu, ví dụ 100).
-- Trong procedure:
-- Đếm số lượng bài viết (posts) của user đó.
-- Nếu số bài viết ≥ 10, cộng thêm 50 điểm vào p_bonus_points.
-- Nếu số bài viết ≥ 20, cộng thêm tổng cộng 100 điểm (thay vì chỉ 50).
-- Cuối cùng, tham số p_bonus_points sẽ được sửa đổi và trả ra giá trị mới.
-- Gợi ý:
-- Sử dụng SELECT để lấy số bài viết, lưu vào biến tạm.
-- Dùng IF-ELSEIF-ELSE để kiểm tra điều kiện và cộng điểm trực tiếp vào tham số INOUT

DELIMITER $$ 
create procedure CalculateBonusPoints(in p_user_id int,inout p_bonus_points int) 
begin 
	declare v_post_count int default 0;
	select count(*) into v_post_count from posts
    where user_id =  p_user_id;
    
    if v_post_count >= 20 then 
		set p_bonus_points = p_bonus_points + 100;
	elseif v_post_count >=10 then
		set p_bonus_points = p_bonus_points + 50;
	end if;
end $$
DELIMITER $$ ;

-- Gọi thủ tục trên với giá trị id user và p_bonus_points bất kì mà bạn muốn cập nhật
set @bonus_points = 100;
call CalculateBonusPoints(1, @bonus_points);

-- Select ra p_bonus_points 
select @bonus_points;

-- Xóa thủ tục mới khởi tạo trên 
drop procedure CalculateBonusPoints;