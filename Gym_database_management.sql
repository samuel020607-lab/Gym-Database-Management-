Drop DATABASE IF EXISTS gym_database_management;
CREATE DATABASE gym_database_management;
USE gym_database_management;

-- We create the tables that our Database will contain.
CREATE TABLE members (
member_id INT AUTO_INCREMENT PRIMARY KEY,
full_name VARCHAR(100) NOT NULL,
email VARCHAR(100) NOT NULL UNIQUE,
phone VARCHAR(20) NOT NULL,
status ENUM('active','inactive') NOT NULL DEFAULT 'active',
join_date DATE NOT NULL
);

CREATE TABLE plans (
plan_id INT AUTO_INCREMENT PRIMARY KEY,
plan_name VARCHAR(50) NOT NULL,
duration_months INT NOT NULL,
price DECIMAL(10,2) NOT NULL CHECK (price >= 0)
);

CREATE TABLE trainers (
trainer_id INT AUTO_INCREMENT PRIMARY KEY,
full_name VARCHAR(100) NOT NULL,
speciality VARCHAR(100),
email VARCHAR(100) UNIQUE 
);

CREATE TABLE memberships (
membership_id INT AUTO_INCREMENT PRIMARY KEY,
member_id INT NOT NULL,
plan_id INT NOT NULL,
trainer_id INT NULL,
start_date DATE NOT NULL,
end_date DATE NOT NULL,
membership_status ENUM('active', 'inactive', 'cancelled') NOT NULL DEFAULT 'active',
FOREIGN KEY (member_id) REFERENCES members(member_id),
FOREIGN KEY (plan_id) REFERENCES plans(plan_id),
FOREIGN KEY (trainer_id) REFERENCES trainers(trainer_id)
);

CREATE TABLE payments (
payment_id INT AUTO_INCREMENT PRIMARY KEY,
membership_id INT NOT NULL,
amount DECIMAL(10,2) NOT NULL CHECK (amount >= 0),
payment_date DATE NOT NULL,
payment_method VARCHAR(50) NOT NULL,
FOREIGN KEY (membership_id) REFERENCES memberships(membership_id)
);

-- Now that we have our tables we need to insert the data to them.

INSERT INTO members (full_name, email, phone, status, join_date) VALUES
('Samuel Guevara', 'samuel02@gmail.com', '1512954399', 'active', '2026-02-20'),
('Maria Suarez', 'maria3@gmail.com', '1234578962', 'active', '2026-04-12'),
('George Perez', 'georgp3@hotmail.com', '7894561235', 'inactive', '2026-03-01');

INSERT INTO plans (plan_name, duration_months, price) VALUES
('Basic',1, 29.99),
('Gymbro',3, 79.99),
('Gyshark',6, 149.99);

INSERT INTO trainers (full_name, speciality, email) VALUES
('Michael Jord', 'Weight training', 'michaelj@gym.com'),
('Laura Mona', 'Yoga', 'lauram@gym.com');

 
INSERT INTO memberships (member_id, plan_id, trainer_id, start_date, end_date, membership_status) VALUES
 (1, 1, 1, '2026-01-02', '2026-06-30', 'active'),
 (2, 2, 2, '2026-02-14', '2026-05-30', 'inactive'),
 (3, 3, NULL, '2026-03-01', '2026-09-01', 'cancelled');
 
INSERT INTO payments(membership_id, amount, payment_date, payment_method) VALUES
(1, 149.99,'2026-01-02', 'Card'),
(2, 79.99, '2026-02-14', 'Cash'),
(3, 29.99, '2026-03-01', 'Bank Transfer');

 -- WE generate basci selects
 SELECT * FROM members;
 SELECT * FROM plans;
 SELECT * FROM trainers;
 SELECT * FROM memberships;
 SELECT * FROM payments;
 
 -- Update
 Update members
 SET status = 'inactive'
 WHERE member_id = 2;
 
 -- Delete 
 Delete FROM payments
 WHERE payment_id = 3; 
 
 SELECT * FROM payments;
 
 -- Join queries
 SELECT m.full_name, p.plan_name, ms.membership_status
 FROM memberships ms
 JOIN members m ON ms.member_id = m.member_id
 JOIN plans p ON ms.plan_id = p.plan_id;
 
 SELECT m.full_name, t.full_name AS trainer_name
 FROM memberships ms
 JOIN members m ON ms.member_id = m.member_id
 LEFT JOIN trainers t ON ms.trainer_id = t.trainer_id;
 
 -- Now some agregation 
 SELECT p.plan_name, count(ms.membership_id) AS total_members
 FROM plans p
 LEFT JOIN memberships ms ON p.plan_id = ms.plan_id
 GROUP BY p.plan_name;
 
 SELECT payment_method, SUM(amount) AS total_revenue
 FROM payments
 GROUP BY payment_method;
 
 -- Sorting
 SELECT *
FROM payments ORDER BY payment_date DESC;

-- Filtering some data 
SELECT 
    *
FROM
    members
WHERE
    status = 'inactive';
 
 
 
 
 
 

