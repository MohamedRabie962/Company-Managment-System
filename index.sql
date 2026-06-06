CREATE DATABASE COMPANY MANAGEMENT SYSTEM ;

CREATE TABLE DEPARTMENT(
     id INT AUTO_INCREMENT PRIMARY KEY,
     department_code int NOT NULL,
     name VARCHAR(255) NOT NULL,
     created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
     updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
)

CREATE TABLE EMPLOYEE(
     id INT AUTO_INCREMENT PRIMARY KEY,
     employee_code int NOT NULL,
     firstname VARCHAR(255) NOT NULL,
     lastname VARCHAR(255) NOT NULL,
     email VARCHAR(255) NOT NULL,
     phone VARCHAR(255) NOT NULL,
     date_of_birth DATE NOT NULL,
     hire_date DATE NOT NULL,  
     salary DECIMAL(5, 2) NOT NULL, 
     department_id INT, 
     manager_id INT,
     status ENUM('active', 'inactive') NOT NULL,
     created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
     updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,  
        foreign Key (department_id) REFERENCES DEPARTMENT(id),
        foreign Key (manager_id) REFERENCES EMPLOYEE(id),
    
 
)


CREATE TABLE JOB_TITLE(
     id INT AUTO_INCREMENT PRIMARY KEY,
     title_name VARCHAR(255) NOT NULL,
     description TEXT NOT NULL, 
     created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
     updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
)


CREATE TABLE EMPLOYEE_JOB(
     id INT AUTO_INCREMENT PRIMARY KEY,
     employee_id INT NOT NULL,
     job_title_id INT NOT NULL,
     start_date DATE NOT NULL,
     end_date DATE NOT NULL
)

CREATE TABLE PROJECT(
    id INT AUTO_INCREMENT PRIMARY KEY,
    project_id int NOT NULL,
    employee_id INT NOT NULL,
    role VARCHAR(255) NOT NULL,
    assigned_date DATE NOT NULL
       
       foreign Key (employee_id) REFERENCES EMPLOYEE(id),
       foreign Key (project_id) REFERENCES PROJECT(id)
)

CREATE TABLE ATTENDANCE(
    id INT AUTO_INCREMENT PRIMARY KEY,
    employee_id INT NOT NULL,
    attendance_date DATE NOT NULL,
    check_in_time TIME NOT NULL,
    check_out_time TIME NOT NULL,
    status ENUM('present', 'absent', 'late') NOT NULL
   
   foreign Key (employee_id) REFERENCES EMPLOYEE(id) on DELETE RESTRICT



)
CREATE TABLE LEAVE_REQUEST(
    id INT AUTO_INCREMENT PRIMARY KEY,
    employee_id INT NOT NULL,
    leave_type ENUM('sick', 'vacation', 'personal') NOT NULL,
    Start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    reason TEXT NOT NULL,
    status ENUM('pending', 'approved', 'rejected') NOT NULL,
    approved_by int NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    foreign Key (employee_id) REFERENCES EMPLOYEE(id) on DELETE RESTRICT,
    foreign Key (approved_by) REFERENCES EMPLOYEE(id) on DELETE RESTRICT
)


CREATE TABLE PAYROLL(
    id INT AUTO_INCREMENT PRIMARY KEY,
    employee_id INT NOT NULL,
    pay_period_start DATE NOT NULL,
    pay_period_end DATE NOT NULL,
    basic_salary DECIMAL(5, 2) NOT NULL,
    bonuses DECIMAL(4, 2) NOT NULL,
    deductions DECIMAL(4, 2) NOT NULL,
    net_salary DECIMAL(4, 2) NOT NULL,
    payment_date DATE NOT NULL,

    foreign Key (employee_id) REFERENCES EMPLOYEE(id) on DELETE RESTRICT
)


CREATE TABLE OFFICE(
    id INT AUTO_INCREMENT PRIMARY KEY,
    office_code int NOT NULL,
    name VARCHAR(255) NOT NULL,
    employee_id INT NOT NULL,
    country VARCHAR(255) NOT NULL,
    city VARCHAR(255) NOT NULL,
    address VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    foreign Key (employee_id) REFERENCES EMPLOYEE(id) on DELETE CASCADE
)