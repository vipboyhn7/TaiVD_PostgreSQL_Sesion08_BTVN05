create database session08;

create schema btvn05;

set search_path to btvn05;

create table employees
(
    id         serial primary key,
    name       varchar(100) not null,
    department varchar(50),
    salary     numeric(10, 2),
    bonus      numeric(10, 2) default 0
);

insert into employees (name, department, salary)
values ('nguyen van a', 'hr', 4000),
       ('tran thi b', 'it', 6000),
       ('le van c', 'finance', 10500),
       ('pham thi d', 'it', 8000),
       ('do van e', 'hr', 12000);

select *
from employees;

--Yêu cầu
create procedure update_employee_status(p_emp_id int, out p_status text)
    language plpgsql
as
$$
declare
    v_salary numeric;
begin
    select salary
    into v_salary
    from employees
    where id = p_emp_id;

    if not found then
        raise exception 'employee not found';
    end if;

    if v_salary is null then
        p_status := 'Chưa cập nhật lương';
        return;
    end if;

    if v_salary < 5000 then
        p_status := 'Junior';
    elsif v_salary between 5000 and 10000 then
        p_status := 'Mid-level';
    else
        p_status := 'Senior';
    end if;
end;
$$;


call update_employee_status(1, null);