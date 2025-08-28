CREATE TABLE departments(
Num_S INT PRIMARY KEY,      -Unique department number
LABEL VARCHAR(255) NOT NULL, - Department name/label must be provided
Manager_Name VARCHAR(255)       - Manager must have a name
);

SELECT * FROM departments;

CREATE TABLE employee(
Num_E INT PRIMARY KEY,
NAME VARCHAR(255) NOT NULL,
Position VARCHAR(255) DEFAULT 'Employee',
Salary Numeric(10,2) CHECK (Salary >= 0),
Num_S INT NOT NULL,
FOREIGN KEY (Num_S) REFERENCES departments(Num_S)
);

SELECT * FROM employee;

CREATE TABLE project(
Num_P INT Primary Key,
Title VARCHAR(255) NOT NULL,
Start_Date Date NOT NULL,
End_Date Date,
Num_S INT NOT NULL,
FOREIGN KEY (Num_S) REFERENCES departments(Num_S)
ON DELETE CASCADE
ON UPDATE CASCADE
);

SELECT * FROM project;

CREATE TABLE Employee_Project(
ROLE VARCHAR(255) NOT NULL,
PRIMARY KEY (Num_E, Num_P),
Num_E INT,
FOREIGN KEY (Num_E) REFERENCES employee
ON DELETE CASCADE
ON UPDATE CASCADE,
Num_P INT,
FOREIGN KEY (Num_P) REFERENCES project(Num_P)
ON DELETE CASCADE
ON UPDATE CASCADE
);