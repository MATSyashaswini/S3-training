USE employe_db;

-- 1. Create a procedure to display all employee records.

DELIMITER //

CREATE PROCEDURE display_all_employees()
BEGIN
    SELECT * FROM employe;
END //

DELIMITER ;

-- Execute procedure
CALL display_all_employees();


-- 2 Create a procedure to display only employee names.
DELIMITER //
CREATE PROCEDURE display_employees_name()
BEGIN
    SELECT name FROM employe;
END //

DELIMITER ;

-- Execute procedure
CALL display_employees_name();


-- 3 Create a procedure to display employee names and salaries.
DELIMITER //
CREATE PROCEDURE employees_name_salary()
BEGIN
    SELECT name,salary FROM employe;
END //

DELIMITER ;

-- Execute procedure
CALL employees_name_salary();


-- 4 Create a procedure to display employees whose salary is greater than 50,000.
DELIMITER //
CREATE PROCEDURE high_salary_emp()
BEGIN
    SELECT * FROM employe where salary > 50000;
END //

DELIMITER ;

-- Execute procedure
CALL high_salary_emp()

-- 5 Create a procedure to display employees working in the IT department.
DELIMITER //
CREATE PROCEDURE it_emp()
BEGIN 
	SELECT * FROM employe WHERE departmentname='it';
END //
DELIMITER ;
-- Execute procedure
CALL it_emp()


-- 6 Create a procedure to display employees working in TCS.

DELIMITER //
CREATE PROCEDURE tcs_emp()
BEGIN 
	SELECT * FROM employe WHERE companyname='tcs';
END //
DELIMITER ;
-- Execute procedure
CALL tcs_emp()


-- 7 Create a procedure to display employees whose designation is Java Developer.
DELIMITER //
CREATE PROCEDURE java_devloper()
BEGIN 
	SELECT * FROM employe WHERE designation='java developer';
END //
DELIMITER ;
-- Execute procedure
CALL java_devloper()

-- 8	Create a procedure to display employees whose salary is between 40,000 and 60,000.
DELIMITER //
CREATE PROCEDURE mid_salary()
BEGIN 
	SELECT * FROM employe WHERE salary BETWEEN 40000 and 60000;
END //
DELIMITER ;
-- Execute procedure
CALL mid_salary()

