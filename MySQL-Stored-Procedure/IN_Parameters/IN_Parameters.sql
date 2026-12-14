-- Stored Procedures with IN Parameters	Practice problem

-- 1. Create a procedure to display employee details based on employee ID.
delimiter //
create procedure get_emp_by_id(in emp_id int)
begin
	select * from employe where id= emp_id;
end//
delimiter ;
-- Execute procedure
call get_emp_by_id(2)


-- 2.	Create a procedure to display employees based on department name
delimiter //
create procedure get_emp_by_dept(in dept_name varchar (40))
begin
	select * from employe where departmentname= dept_name;
end//
delimiter ;
-- Execute procedure
call get_emp_by_dept('hr')

-- 3. Create a procedure to display employees based on company name.
delimiter //
create procedure get_emp_by_company(in comp_name varchar (40))
begin
	select * from employe where companyname= comp_name;
end//
delimiter ;
-- Execute procedure
call get_emp_by_company('google')


-- 4. Create a procedure to display employees based on designation.
delimiter //
create procedure get_emp_by_designation(in deg_name varchar (40))
begin
	select * from employe where designation= deg_name;
end//
delimiter ;
-- Execute procedure
call get_emp_by_designation('python developer')


-- 5. 	Create a procedure to display employees earning more than a given salary.
delimiter //
create procedure get_emp_more_minsalary(in min_sal decimal (10,2))
begin
	select * from employe where salary> min_sal;
end//
delimiter ;
-- Execute procedure
call get_emp_more_minsalary('50000');


-- 6. Create a procedure to display employees whose salary is between two given amounts.
delimiter //
create procedure get_emp_salry_rang(in high_sal decimal(10,2),in low_sal decimal(10,2))
begin
   select * from employe where salary between high_sal and low_sal;
end//
delimiter ;
-- Execute procedure
call get_emp_salry_rang(20000, 100000);

-- 7.	Create a procedure to display employees based on employee name.
delimiter //
create procedure get_emp_by_name(in emp_name varchar(40))
begin
    select * from employe where name = emp_name;
end //
delimiter ;

-- execute procedure
call get_emp_by_name('Rahul');






