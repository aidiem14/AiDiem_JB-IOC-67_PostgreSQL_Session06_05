create table Course (
	id serial primary key,
	title varchar(100),
	instructor varchar(50),
	price numeric(10,2),
	duration int
);

-- Thêm ít nhất 6 khóa học vào bảng
insert into Course (title, instructor, price, duration) values
('SQL', 'Trần Bình An', 200000, 25),
('C++ Demo', 'Trần Ngọc Giảng', 600000, 45),
('Toeic', 'Hoàng Ngọc Linh', 1500000, 60),
('Ielts', 'Vũ Thị Thương', 2500000, 90),
('Python', 'Trần Ngọc Thịnh', 1800000, 28),
('Java', 'Đặng Văn Lương', 3000000, 50);

-- Cập nhật giá tăng 15% cho các khóa học có thời lượng trên 30 giờ
update Course set price = price * 1.15 where duration > 30;

-- Xóa khóa học có tên chứa từ khóa "Demo"
delete from Course where title ilike '%Demo%';

-- Hiển thị các khóa học có tên chứa từ "SQL"
select * from Course where title ilike '%SQL%';

-- Lấy 3 khóa học có giá nằm giữ 500000 và 2000000, sắp xếp theo giá giảm dần
select * from Course where price between 500000 and 2000000 order by price DESC limit 3;