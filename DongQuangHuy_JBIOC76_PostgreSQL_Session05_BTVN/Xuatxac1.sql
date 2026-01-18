create table students (
    student_id serial primary key,
    full_name varchar(100),
    major varchar(50)
);

create table courses (
    course_id serial primary key,
    course_name varchar(100),
    credit int
);

create table enrollments (
    student_id int references students(student_id),
    course_id int references courses(course_id),
    score numeric(5,2)
);

insert into students (full_name, major) values
('nguyễn văn an', 'công nghệ thông tin'),
('trần thị bình', 'công nghệ thông tin'),
('lê văn cường', 'kế toán'),
('phạm thị dung', 'marketing'),
('hoàng văn em', 'công nghệ thông tin'),
('vũ thị hoa', 'kế toán'),
('đỗ văn long', 'quản trị kinh doanh'),
('bùi thị mai', 'marketing');

insert into courses (course_name, credit) values
('cơ sở dữ liệu', 3),
('lập trình java', 4),
('kế toán tài chính', 3),
('marketing căn bản', 2),
('phân tích dữ liệu', 3),
('quản trị nhân sự', 2),
('trí tuệ nhân tạo', 4); -- chưa ai đăng ký

insert into enrollments (student_id, course_id, score) values
-- nguyễn văn an
(1, 1, 8.5),
(1, 2, 7.0),
(1, 5, 9.0),

-- trần thị bình
(2, 1, 6.0),
(2, 2, 5.5),
(2, 4, 7.5),

-- lê văn cường
(3, 3, 8.0),
(3, 6, 6.5),

-- phạm thị dung
(4, 4, 8.5),
(4, 6, 7.0),

-- hoàng văn em
(5, 1, 4.5),  -- sát rớt
(5, 2, 5.0),
(5, 5, 6.0),

-- vũ thị hoa
(6, 3, 9.0),
(6, 5, 8.5),

-- đỗ văn long
(7, 6, 7.5),

-- bùi thị mai
(8, 4, 6.0);


--ALIAS:
--Liệt kê danh sách sinh viên cùng tên môn học và điểm
--dùng bí danh bảng ngắn (vd. s, c, e)
--và bí danh cột như Tên sinh viên, Môn học, Điểm
select distinct s.full_name "Tên sinh viên", c.course_name "Môn học", e.score "Điểm"
from students s join enrollments e on s.student_id = e.student_id join courses c on c.course_id = e.course_id;

--Aggregate Functions:
--Tính cho từng sinh viên:
--Điểm trung bình
select distinct s.student_id "Mã sinh viên", avg(e.score) "Điểm trung bình"
from students s join enrollments e on s.student_id = e.student_id join courses c on c.course_id = e.course_id
group by s.student_id;
--Điểm cao nhất
select distinct s.student_id "Tên sinh viên", max(e.score) "Điểm cao nhất"
from students s join enrollments e on s.student_id = e.student_id join courses c on c.course_id = e.course_id
group by s.student_id;
--Điểm thấp nhất
select distinct s.student_id "Tên sinh viên", min(e.score) "Điểm thấp nhất"
from students s join enrollments e on s.student_id = e.student_id join courses c on c.course_id = e.course_id
group by s.student_id;

--GROUP BY / HAVING:
--Tìm ngành học (major) có điểm trung bình cao hơn 7.5
select distinct s.major, avg(e.score) "Điểm trung bình"
from students s join enrollments e on s.student_id = e.student_id
group by s.major having avg(e.score) > 7.5;

--JOIN:
--Liệt kê tất cả sinh viên, môn học, số tín chỉ và điểm (JOIN 3 bảng)
select distinct s.student_id "id", s.full_name "Tên", c.course_name "Môn học", c.credit "Số tín chỉ", e.score "Điểm"
from students s join enrollments e on s.student_id = e.student_id join courses c on c.course_id = e.course_id;

--Subquery:
--Tìm sinh viên có điểm trung bình cao hơn điểm trung bình toàn trường
--Gợi ý: dùng AVG(score) trong subquery
select e.student_id, s.full_name, avg(e.score)
from students s join enrollments e on s.student_id = e.student_id 
group by e.student_id, s.full_name having avg(e.score) > (select avg(score) from enrollments);

--UNION và INTERSECT:
--UNION: Danh sách sinh viên có điểm >= 9
--hoặc đã học ít nhất một môn
select e.student_id, s.full_name
from students s join enrollments e on s.student_id = e.student_id 
where e.score >= 9
union
select e.student_id, s.full_name
from students s join enrollments e on s.student_id = e.student_id 


--INTERSECT: Danh sách sinh viên thỏa cả hai điều kiện trên
select e.student_id, s.full_name
from students s join enrollments e on s.student_id = e.student_id 
where e.score >= 9
intersect
select e.student_id, s.full_name
from students s join enrollments e on s.student_id = e.student_id;




