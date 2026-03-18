create table students(
	id serial PRIMARY KEY,
	name VARCHAR(50),
	age int,
	major varchar(50),
	gpa decimal(3,2)
);

insert into students(name,age,major,gpa) values
('An',20,'CNTT',3.5),
('Bình',21,'Toán',3.2),
('Cường',22,'CNTT',3.8),
('Dương',20,'Vật Lý',3.0),
('Em',21,'CNTT',2.9);

select * from students

--thêm sinh viên mới 
insert into students(name,age,major,gpa) 
values ('Hùng',23,'Hóa học',3.4)

--cập nhật gpa của sinh viên bình thành 3.6
update students
set gpa=3.6
where name='Bình'
--xóa sinh viên có gpa thấp hơn 3.0
delete from students 
where gpa<3.0

--liệt kê tất cả các sinh viên, chỉ hiển thị tên và chuyên ngành , sắp xếp theo gpa giảm dần
select name,major from students order by gpa desc
--liệt kê tên sinh viên duy nhất có tên ngành là CNTT

select distinct name
from students
where major ILIKE 'cntt'


--liệt kê sinh viên có gpa từ 3.0 đến 3.6
select * from students
where gpa>=3.0 and gpa<=3.6
order by gpa desc;


--liệt kê sinh viên có tên bắt đầu bằng chữ 'C' sử dụng like và ilike
select * from students 
where name ilike 'C%'


--hiện thị 3 sinh viên đầu tiên theo thứ tự tên tăng dần, 
select * from students 
order by name asc 
limit 3
--hoặc lấy từ sinh vien thứ 2 đến thứ 4 theo limit offset

select * from students
order by name asc
limit 3 offset 1;	

