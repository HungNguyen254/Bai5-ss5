-- em sẽ sử dụng case when trong trường hợp này để rẽ nhánh logic và để tự tạo cột em sẽ sử dụng end as 
-- xử lý ngoại lệ em sẽ sử dụng when is null lúc đó nếu dữ liệu là null thì hệ thống sẽ bắt đc trường hợp đó và xếp thành bình thường
select 
Ten_khach_hang,
case when total_order >500 then 'Kim cương'
when total_order between 100 and 500 then 'Vàng'
when total_order < 100 then 'Bạc' 
when total_order is null then 'chưa đặt hàng'
else 'Bình thường'
end as Xep_hang
from orders;