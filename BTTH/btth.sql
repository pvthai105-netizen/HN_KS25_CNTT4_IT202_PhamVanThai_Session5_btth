create database btth;
use btth;

CREATE TABLE orders(
	order_id int primary key auto_increment,
    user_id int null,
	total_amount bigint not null,
    status varchar(10) not null,
    note TEXT null,
    created_at date default (current_date)
);
insert into orders (user_id, total_amount, status, note) 
values 
(101,  4500000, 'PENDING',    'cần gấp hàng cho khách'),
(NULL, 3200000, 'PROCESSING', 'đơn hệ thống tự tạo'),
(203,  2100000, 'CANCELLED',  'khách hủy, có từ gấp'),
(NULL, 4800000, 'PENDING',    'auto-generated'),
(105,  1500000, 'DONE',       'giao bình thường'),
(306,  3750000, 'PROCESSING', 'khách nhắn gấp lắm'),
(107,  5000000, 'PENDING',    'order cuối ngày'),
(NULL, 6200000, 'PENDING',    'vượt ngưỡng 5M'),     
(209,  4200000, 'CANCELLED',  'đã hủy'), 
(310,  2800000, 'DONE',       'giao gấp cho sự kiện'),
(NULL, 2500000, 'PENDING',    'hệ thống sinh'),
(112,  3100000, 'PROCESSING', 'đơn thường'),
(213,  4700000, 'PENDING',    'khách VIP, gấp'),
(NULL, 1800000, 'PENDING',    'dưới ngưỡng 2M'),
(315,  3300000, 'DONE',       'giao đúng hẹn'),
(116,  2900000, 'CANCELLED',  'note gấp nhưng đã hủy'),    
(NULL, 4100000, 'PROCESSING', 'system order v2'),
(218,  3600000, 'PENDING',    'cần gấp trước 5h'),
(319,  4900000, 'DONE',       'đơn sát ngưỡng 5M'),
(120,  2200000, 'PENDING',    'bình thường'),
(NULL, 3400000, 'PENDING',    'auto-gen batch 3'),
(222,  2600000, 'PROCESSING', 'gấp - xuất kho ngay'),
(323,  4400000, 'PENDING',    'khách nhắc gấp lần 2'),
(NULL, 3900000, 'CANCELLED',  'system nhưng bị hủy'),   
(125,  3050000, 'DONE',       'giao thường');

select
	order_id,
    user_id,
    total_amount,
    status,
    note,
    created_at,
	case
		when total_amount > 4000000 then 'Nguy hiểm'
        else 'Bình thường'
	end as xep_loai 
from orders 
where total_amount between 2000000 and 5000000 and status <> 'CANCELLED' and (note like '%gấp%' or order_id is null)
order by total_amount Desc
LIMIT  20 -- một trang có 20 bản ghi thì bỏ đi 40 bản tức là bỏ đi 2 trang đầu bắt đầu tính hiện lên từ trang thứ 3 có thể có cách khác nhưng e chưa nghĩ ra
OFFSET 40;
-- nếu thiếu () ở chỗ or thì sẽ sai logic vif  nếu như vậy nó sẽ chỉ tính null cho order_id là riêng mà không cần xét tới trường hợp nó có khác cancel hay không 
-- yêu cầu đề bài là viêt công thức toàn học tính offset thì offset = (số trang yêu cầu  - 1) * số bản ghi hiện ra trong một trang
-- ở phần back end thì e sẽ cho vào điều kiện nếu page không phải số nguyên hoặc page < 1 thì e cho nó quay về trang 1
--   if (!Number.isInteger(page) || page < 1) {
--     page = 1;
--   }

