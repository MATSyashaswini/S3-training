-- Stored Procedures with INOUT Parameters Practice problem
use employe_db;
-- 1.Create a procedure to increase an employee's salary by a given percentage.
delimiter //
create procedure increase_salary(in emp_id int, inout new_sal decimal (10,2))
begin 
	update employe
    set salary = salary +(salary*new_sal/100)
    where id= emp_id;
    
    select salary into new_sal from employe where id =emp_id;
end//
delimiter ;
set @per =10;

call increase_salary(1, @per);
select @per as updated_salary;

-- 2. Create a procedure to add a bonus amount to an employee's salary.
DELIMITER //

CREATE PROCEDURE add_bonus(IN emp_id INT, INOUT bonus_amount DECIMAL(10,2))
BEGIN
    SELECT salary + bonus_amount INTO bonus_amount
    FROM employe
    WHERE id = emp_id;
END //

DELIMITER ;

-- Run it:
SET @bonus = 10000;
CALL add_bonus(1, @bonus);
SELECT @bonus AS total_payout_with_bonus;

-- 3.Create a procedure to calculate salary after deducting a given amount.
delimiter //
create procedure deduct_salary(in emp_id int, inout amount decimal(10,2))
begin
    select salary - amount into amount
    from employe
    where id=emp_id;
end //
delimiter ;
set @deduct =3000;
call deduct_salary(1,@deduct);
select @deduct as salary_after_deduction;

-- 4. Create a procedure to calculate salary after applying a percentage increment.
delimiter //
create procedure cal_per_increment(in emp_id int, inout pct_val decimal(10,2))
begin
	select salary +(salary+pct_val/100) into pct_val from employe where id=emp_id;
end //
delimiter ;

set @inc=10;
call cal_per_increment(1, @inc);
select @inc as calculated_salary;
