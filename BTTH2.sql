create database btth2_db;
use btth2_db;

create table employees(
	empId int primary key,
    empName varchar(50),
    salary int,
    deptId int,
    phone varchar(10)
);
insert into employees (empid, empname, salary, deptid, phone) values
(101, 'Nguyễn Thị Mai', 800, 1, '0901112233'),
(102, 'Trần Văn Hùng', 400, 2, '0912223344'),
(103, 'Lê Hoàng Phúc', 1500, 1, '0923334455'),
(104, 'Nguyễn Tuấn Anh', 2500, 3, '0934445566'),
(105, 'Phạm Trà My', 600, 2, '0945556677');

select * from employees
where salary > 800;

select * from employees
where salary between 500 and 1500;

select * from employees
where deptId in (1,3);

select * from employees
where empName like 'Nguyễn%';

select empid, empname, salary,
case
    when salary < 500 then 'thực tập'
    when salary < 1000 then 'nhân viên'
    when salary < 2000 then 'trưởng nhóm'
    else 'quản lý'
end as salarylevel
from employees;