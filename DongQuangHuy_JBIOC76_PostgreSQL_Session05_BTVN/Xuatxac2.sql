create table departments (
    dept_id serial primary key,
    dept_name varchar(100)
);
drop table departments;
drop table employees;
drop table projects;
create table employees (
    emp_id serial primary key,
    emp_name varchar(100),
    dept_id int references departments(dept_id),
    salary numeric(10, 2),
    hire_date date
);

create table projects (
    project_id serial primary key,
    project_name varchar(100),
    dept_id int references departments(dept_id)
);

insert into departments (dept_name) values
('it'),        -- id = 1
('hr'),        -- id = 2
('finance'),   -- id = 3
('marketing'), -- id = 4
('r&d');       -- id = 5 (bẫy: không nhân viên, không dự án)

insert into employees (emp_name, dept_id, salary, hire_date) values
('an',   1, 1500.00, '2022-01-10'),
('binh', 1, 2000.00, '2021-03-15'),
('chi',  1, null,   '2023-07-01'),   -- bẫy: salary null
('dung', 2, 1200.00, '2020-06-20'),
('ha',   2, 1300.00, '2020-06-20'),   -- bẫy: cùng hire_date
('khanh',3, 3000.00, '2019-11-05'),
('linh', 4, 1800.00, '2022-09-12'),
('huy', 4, 1800.00, '2022-09-12');
-- dept_id = 5 (r&d) không có nhân viên (bẫy)

insert into projects (project_name, dept_id) values
('website revamp', 1),
('mobile app',     1),   -- it có 2 dự án
('recruitment system', 2),
('budget analysis', 3),
('ad campaign',    4),
('seo optimization',4);  -- marketing có 2 dự án
-- dept_id = 5 (r&d) không có dự án
--> Em lấy dữ liệu của chatGPT, còn các câu truy vấn là tự mình làm

--ALIAS:
--Hiển thị danh sách nhân viên gồm: Tên nhân viên, Phòng ban, Lương
--dùng bí danh bảng ngắn (employees as e,departments as d).
select e.emp_id "Id", e.emp_name "Tên nhân viên", d.dept_name "Phòng ban", e.salary "Lương"
from departments d join employees e on d.dept_id = e.dept_id;

--Aggregate Functions:
--Tính:
--Tổng quỹ lương toàn công ty
select sum(salary) "Tổng quỹ lương" from employees;
--Mức lương trung bình
select avg(salary) "Mức lương trung bình" from employees;
--Lương cao nhất, thấp nhất
select max(salary) "Lương cao nhất", min(salary) "Lương thấp nhât" from employees;
--Số nhân viên
select count(emp_id) "Số nhân viên" from employees;

--GROUP BY / HAVING:
--Tính mức lương trung bình của từng phòng ban
--chỉ hiển thị những phòng ban có lương trung bình > 1500
select d.dept_name "Phòng ban", avg(e.salary) "Lương trung bình"
from departments d join employees e on d.dept_id = e.dept_id
group by d.dept_name having avg(e.salary) > 1500;

--JOIN:
--Liệt kê danh sách dự án (project) cùng với phòng ban phụ trách và nhân viên thuộc phòng ban đó
select p.project_name, d.dept_name, e.emp_name
from projects p join departments d on p.dept_id = d.dept_id join employees e on d.dept_id = e.dept_id;

--Subquery:
--Tìm nhân viên có lương cao nhất trong mỗi phòng ban
--Gợi ý: Subquery lồng trong WHERE salary = (SELECT MAX(...))
select e.emp_name, d.dept_name, e.salary
from departments d join employees e on d.dept_id = e.dept_id
where e.salary = (select max(e2.salary) from employees e2 where e2.dept_id = e.dept_id

--UNION và INTERSECT:
--UNION: Liệt kê danh sách tất cả các phòng ban có nhân viên hoặc có dự án
select d.dept_name
from departments d
join employees e on e.dept_id = d.dept_id
union
select d.dept_name
from departments d
join projects p on p.dept_id = d.dept_id;
--INTERSECT: Liệt kê các phòng ban vừa có nhân viên vừa có dự án
select d.dept_name
from departments d
join employees e on e.dept_id = d.dept_id
intersect
select d.dept_name
from departments d
join projects p on p.dept_id = d.dept_id;






