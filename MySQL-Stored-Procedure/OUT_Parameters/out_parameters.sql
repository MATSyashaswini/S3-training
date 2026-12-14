-- Stored Procedures with OUT Parameters Practice problem
-- 1.	Create a procedure to get the total number of employees.
delimiter //
create procedure get_total_emp(out total_emp int)
begin
	select count(*) into total_emp from employe;
end//
delimiter ;
-- Execute PROCEDURE
call get_total_emp(@total);
select @total;


-- 2.	Create a procedure to get the maximum salary.
delimiter //
create procedure get_max_salary(out max_sal int)
begin
	select max(salary) into max_sal from employe;
end//
delimiter ;
-- Execute PROCEDURE
call get_max_salary(@max_s);
select @max_s;

-- 3. 	Create a procedure to get the minimum salary.
delimiter //
create procedure get_min_salary(out min_sal int)
begin
	select min(salary) into min_sal from employe;
end//
delimiter ;
-- Execute PROCEDURE
call get_min_salary(@min_s);
select @min_s;


-- 4.	Create a procedure to calculate the average salary.
delimiter //
create procedure get_average_salary(out avg_sal int)
begin
	select avg(salary) into avg_sal from employe;
end//
delimiter ;
-- Execute PROCEDURE
call get_average_salary(@avg_s);
select @avg_s;

-- 5. 	Create a procedure to get the total salary of all employees.
delimiter //
create procedure get_total_salary(out total_sal int)
begin
	select sum(salary) into total_sal from employe;
end//
delimiter ;
-- Execute PROCEDURE
call get_total_salary(@total_s);
select @total_s;


-- 6.	Create a procedure to get the employee count of a particular department.
delimiter //
create procedure get_emp_count_dep(in dep_name varchar (40),out dep_count int)
begin
	select count(*) into dep_count from employe where departmentname=dep_name;
end//
delimiter ;
-- Execute PROCEDURE
call get_emp_count_dep('it',@dep_c);
select @dep_c;

-- 7. Create a procedure to get the employee count of a particular company.
delimiter //
create procedure get_emp_count_com(in com_name varchar (40),out com_count int)
begin
	select count(*) into com_count from employe where companyname=com_name;
end//
delimiter ;
-- Execute PROCEDURE
call get_emp_count_com('google',@com);
select @com;	

