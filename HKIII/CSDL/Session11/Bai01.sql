use social_network_pro;

-- Tạo stored procedure có tham số IN nhận vào p_user_id: 	
-- Tạo stored procedure nhận vào mã người dùng p_user_id và trả về danh sách bài viết của user đó.Thông tin trả về gồm:
-- PostID (post_id)
-- Nội dung (content)
-- Thời gian tạo (created_at)
DELIMITER $$ 
create procedure pro_post_page(in p_user_id int)
begin 
	select post_id, content,created_at from posts
	where user_id = p_user_id;
end $$
DELIMITER $$ ;

-- Gọi lại thủ tục vừa tạo với user cụ thể mà bạn muốn
call  pro_post_page(1);

-- Xóa thủ tục vừa tạo.
drop procedure pro_post_page;