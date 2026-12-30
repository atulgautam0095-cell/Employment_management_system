-- Embedded Database Initialization Schema
DROP TABLE IF EXISTS employees;

CREATE TABLE IF NOT EXISTS employees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    department VARCHAR(50) NOT NULL,
    salary DOUBLE NOT NULL
);

INSERT INTO employees (name, email, department, salary) VALUES ('Rahul Sharma', 'rahul.sharma@example.com', 'IT', 65000.00);
INSERT INTO employees (name, email, department, salary) VALUES ('Priya Singh', 'priya.singh@example.com', 'HR', 55000.00);
INSERT INTO employees (name, email, department, salary) VALUES ('Amit Kumar', 'amit.kumar@example.com', 'Finance', 72000.00);
INSERT INTO employees (name, email, department, salary) VALUES ('Neha Verma', 'neha.verma@example.com', 'Marketing', 60000.00);
