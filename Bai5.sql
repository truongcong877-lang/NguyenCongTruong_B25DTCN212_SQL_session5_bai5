use sesion5;

create table Users(
    user_ID INT PRIMARY KEY auto_increment,
    Ten_Khach_Hàng VARCHAR(255),
    total_orders INT
);

insert into Users (User_ID, Ten_Khach_Hàng, total_orders)
values
(1, 'Nguyễn Văn A', 600),
(2, 'Trần Thị B', 250),
(3, 'Lê Văn C', 50),
(4, 'Phạm Minh D', NULL);

select Ten_Khach_Hàng,
   case
	   when total_orders > 500 then 'Kim Cương'
       when total_orders >= 100 and total_orders <= 500 then 'Vàng'
       when total_orders < 100 or total_orders is null then 'Bạc'
	end as 'Xếp hạng'
from Users;