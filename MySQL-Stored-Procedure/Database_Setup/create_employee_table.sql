USE employe_db;

CREATE TABLE employe (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    designation VARCHAR(100),
    salary DECIMAL(10,2),
    companyname VARCHAR(100),
    departmentname VARCHAR(100)
);