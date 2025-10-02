CREATE DATABASE Employee_Analytics;
USE Employee_Analytics;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    department VARCHAR(50),
    joining_date DATE,
    exit_date DATE NULL
);

CREATE TABLE attendance (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_id INT,
    work_date DATE,
    check_in TIME,
    check_out TIME,
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);


CREATE TABLE performance_reviews (
    review_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_id INT,
    review_date DATE,
    performance_score INT,   -- 1 to 10 scale
    reviewer VARCHAR(50),
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_id INT,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    project_rating INT,   -- rating 1–10
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);

INSERT INTO employees (first_name, last_name, department, joining_date, exit_date) VALUES
('Alice', 'Johnson', 'HR', '2022-01-15', NULL),
('Bob', 'Smith', 'IT', '2021-03-10', NULL),
('Charlie', 'Brown', 'Finance', '2020-07-20', '2023-05-15'),
('Diana', 'Miller', 'IT', '2022-05-01', NULL),
('Ethan', 'Clark', 'Sales', '2021-11-11', NULL),

('Fiona', 'Davis', 'Accounts', '2022-02-18', NULL),
('George', 'Wilson', 'Admin', '2021-06-22', NULL),
('Hannah', 'Moore', 'Operations', '2023-01-05', NULL),
('Ian', 'Taylor', 'Dispatch', '2022-08-14', NULL),
('Julia', 'Anderson', 'Finance', '2020-09-30', NULL),

('Kevin', 'Thomas', 'IT', '2021-04-12', NULL),
('Laura', 'Martin', 'Accounts', '2022-11-10', NULL),
('Michael', 'Lee', 'Admin', '2023-03-01', NULL),
('Nina', 'Perez', 'Operations', '2021-07-19', NULL),
('Oscar', 'Harris', 'Dispatch', '2022-12-01', NULL),

('Paula', 'Clarkson', 'Sales', '2020-02-25', '2022-09-15'),
('Quentin', 'Scott', 'Finance', '2021-08-08', NULL),
('Rachel', 'Young', 'HR', '2022-04-11', NULL),
('Sam', 'Walker', 'Operations', '2023-02-14', NULL),
('Tina', 'Hall', 'Accounts', '2020-06-17', NULL),

('Uma', 'Allen', 'Admin', '2021-01-09', '2023-03-20'),
('Victor', 'Baker', 'IT', '2022-10-30', NULL),
('Wendy', 'Lopez', 'Sales', '2021-05-05', NULL),
('Xavier', 'King', 'Dispatch', '2020-11-22', NULL),
('Yara', 'Evans', 'Operations', '2022-03-28', NULL),
('Zack', 'Green', 'Accounts', '2023-06-15', NULL);

INSERT INTO attendance (emp_id, work_date, check_in, check_out) VALUES
(1,'2023-09-01','09:00:00','17:00:00'), (1,'2023-09-02','09:15:00','17:30:00'),
(2,'2023-09-01','10:00:00','18:30:00'), (2,'2023-09-02','09:45:00','18:00:00'),
(3,'2023-04-01','09:10:00','16:45:00'),

(4,'2023-09-01','09:30:00','18:30:00'), (5,'2023-09-01','08:45:00','17:00:00'),
(6,'2023-09-01','09:00:00','17:30:00'), (7,'2023-09-01','09:15:00','18:00:00'),
(8,'2023-09-01','09:05:00','17:45:00'), (9,'2023-09-01','09:30:00','18:20:00'),
(10,'2023-09-01','08:50:00','17:00:00'),

(11,'2023-09-02','09:25:00','18:15:00'), (12,'2023-09-02','09:00:00','17:10:00'),
(13,'2023-09-02','09:10:00','17:55:00'), (14,'2023-09-02','09:05:00','18:05:00'),
(15,'2023-09-02','09:35:00','18:30:00'),

(16,'2022-07-01','09:00:00','16:45:00'), (17,'2023-09-02','09:20:00','17:50:00'),
(18,'2023-09-02','09:00:00','17:25:00'), (19,'2023-09-02','09:10:00','18:00:00'),
(20,'2023-09-02','08:45:00','17:00:00'),

(21,'2022-08-10','09:15:00','17:15:00'), (22,'2023-09-02','09:05:00','18:20:00'),
(23,'2023-09-02','09:30:00','18:10:00'), (24,'2023-09-02','08:50:00','17:05:00'),
(25,'2023-09-02','09:25:00','18:00:00');

INSERT INTO performance_reviews (emp_id, review_date, performance_score, reviewer) VALUES
(1,'2023-06-01',8,'Manager A'), (2,'2023-06-01',6,'Manager B'),
(3,'2023-04-01',5,'Manager C'), (4,'2023-06-01',9,'Manager B'),
(5,'2023-06-01',7,'Manager D'),

(6,'2023-06-01',7,'Manager E'), (7,'2023-06-01',6,'Manager F'),
(8,'2023-06-01',8,'Manager G'), (9,'2023-06-01',7,'Manager H'),
(10,'2023-06-01',6,'Manager I'),

(11,'2023-06-01',9,'Manager J'), (12,'2023-06-01',7,'Manager K'),
(13,'2023-06-01',8,'Manager L'), (14,'2023-06-01',9,'Manager M'),
(15,'2023-06-01',7,'Manager N'),

(16,'2022-06-01',5,'Manager O'), (17,'2023-06-01',6,'Manager P'),
(18,'2023-06-01',8,'Manager Q'), (19,'2023-06-01',7,'Manager R'),
(20,'2023-06-01',9,'Manager S'),

(21,'2022-06-01',4,'Manager T'), (22,'2023-06-01',8,'Manager U'),
(23,'2023-06-01',7,'Manager V'), (24,'2023-06-01',6,'Manager W'),
(25,'2023-06-01',8,'Manager X');


INSERT INTO projects (emp_id, project_name, start_date, end_date, project_rating) VALUES
(1,'HR Dashboard','2023-01-01','2023-03-15',9),
(2,'Cloud Migration','2023-02-01','2023-05-30',7),
(3,'Budget Planning','2023-01-15','2023-04-10',6),
(4,'AI Chatbot','2023-03-01','2023-08-01',10),
(5,'Sales Campaign','2023-02-10','2023-06-20',8),

(6,'Payroll Automation','2023-01-05','2023-03-20',8),
(7,'Office Renovation','2023-02-01','2023-05-10',7),
(8,'Logistics Dashboard','2023-03-01','2023-06-15',9),
(9,'Dispatch Tracker','2023-01-20','2023-04-30',8),
(10,'Tax Compliance','2022-12-01','2023-03-01',7),

(11,'Cybersecurity Upgrade','2023-01-15','2023-06-01',9),
(12,'Invoicing System','2023-02-10','2023-05-15',8),
(13,'Vendor Management','2023-03-01','2023-06-20',7),
(14,'Inventory Optimization','2023-02-01','2023-07-01',9),
(15,'Warehouse Setup','2023-01-10','2023-04-15',8),

(16,'Customer Retention','2021-09-01','2022-01-15',6),
(17,'Audit Reporting','2022-07-15','2022-11-20',7),
(18,'Recruitment Drive','2023-01-05','2023-04-15',8),
(19,'Operational KPIs','2023-02-01','2023-06-01',7),
(20,'Financial Dashboard','2020-07-01','2021-01-20',9),

(21,'Document Archival','2020-01-01','2020-06-30',5),
(22,'Cloud Infrastructure','2022-11-01','2023-05-01',9),
(23,'Marketing Campaign','2023-02-01','2023-06-15',8),
(24,'Fleet Tracking','2022-08-01','2023-01-15',7),
(25,'Internal Audit Tool','2023-05-01','2023-08-01',9);





Analysis Queries
a) Average working hours per employee
SELECT e.first_name, e.last_name,
       ROUND(AVG(TIMESTAMPDIFF(MINUTE,a.check_in,a.check_out))/60,2) AS avg_hours
FROM attendance a
JOIN employees e ON a.emp_id = e.emp_id
GROUP BY e.emp_id;

b) Top & bottom performers
SELECT e.first_name, e.last_name,
       ROUND(AVG(pr.performance_score),2) AS avg_review_score,
       ROUND(AVG(p.project_rating),2) AS avg_project_score,
       ROUND((AVG(pr.performance_score)+AVG(p.project_rating))/2,2) AS overall_score
FROM employees e
LEFT JOIN performance_reviews pr ON e.emp_id = pr.emp_id
LEFT JOIN projects p ON e.emp_id = p.emp_id
GROUP BY e.emp_id
ORDER BY overall_score DESC;

Attrition rate analysis
SELECT YEAR(joining_date) AS year,
       COUNT(CASE WHEN exit_date IS NOT NULL THEN 1 END) AS exited_employees,
       COUNT(*) AS total_employees,
       ROUND((COUNT(CASE WHEN exit_date IS NOT NULL THEN 1 END)/COUNT(*))*100,2) AS attrition_rate_percent
FROM employees
GROUP BY YEAR(joining_date)
ORDER BY year;


