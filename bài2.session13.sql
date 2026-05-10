create database bai2_session13;
use bai2_session13;

update appointments
set status = 'Completed'
where appointment_id = 104;

drop trigger if exists preventstatusrevert;

delimiter //

create trigger preventstatusrevert
before update on appointments
for each row
begin

    if old.status = 'Completed' then

        signal sqlstate '45000'
        set message_text = 'loi: khong duoc phep cap nhat lich kham da hoan thanh';

    end if;

end //

delimiter ;

-- phải dùng old.status vì đây là giá trị trạng thái trước khi cập nhật
-- nếu lịch khám trước đó đã là completed thì mới cần chặn update, dùng new.status sẽ chặn cả những cập nhật hợp lệ sang completed