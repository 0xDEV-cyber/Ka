-- =====================================================================
-- Fundamentals of Database Design: SQL practice script (MySQL / phpMyAdmin)
-- Use: phpMyAdmin > SQL tab > paste a PART and press Go.
-- These use NEW practice databases, so your real assignment databases are not touched.
-- =====================================================================

-- =====================================================================
-- PART A: Kigezi Cooperative (Assignment Two)
-- =====================================================================
CREATE DATABASE IF NOT EXISTS KigeziCoopPractice;
USE KigeziCoopPractice;

DROP TABLE IF EXISTS Deliveries;
DROP TABLE IF EXISTS Farmers;
DROP TABLE IF EXISTS Crops;

CREATE TABLE Crops (
  crop_id INT PRIMARY KEY,
  crop_name VARCHAR(100) NOT NULL,
  price_per_kg DECIMAL(10,2)
);

CREATE TABLE Farmers (
  farmer_id INT PRIMARY KEY,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  gender VARCHAR(10),
  age INT,
  crop_id INT,
  FOREIGN KEY (crop_id) REFERENCES Crops(crop_id)
);

CREATE TABLE Deliveries (
  delivery_id INT PRIMARY KEY,
  farmer_id INT,
  crop_id INT,
  quantity_kg DECIMAL(10,2),
  quality_grade CHAR(1),
  FOREIGN KEY (farmer_id) REFERENCES Farmers(farmer_id),
  FOREIGN KEY (crop_id) REFERENCES Crops(crop_id)
);

INSERT INTO Crops VALUES (1,'Arabica Coffee',7500),(2,'Irish Potatoes',1500),(3,'Beans',3800);

INSERT INTO Farmers (farmer_id, first_name, last_name, gender, age, crop_id) VALUES
(301,'Grace','Kyomuhendo','Female',34,1),
(302,'Robert','Byaruhanga','Male',45,2),
(303,'Annet','Natukunda','Female',29,3),
(304,'Ivan','Turyahikayo','Male',52,1),
(305,'Sarah','Komugisha','Female',41,2),
(306,'Daniel','Ahimbisibwe','Male',27,3);

INSERT INTO Deliveries (delivery_id, farmer_id, crop_id, quantity_kg, quality_grade) VALUES
(1,301,1,250,'A'),(2,302,2,800,'B'),(3,303,3,320,'A'),
(4,304,1,410,'C'),(5,305,2,650,'A'),(6,306,3,180,'B');

-- Q2.7 Farmers older than 40
SELECT first_name, last_name, age FROM Farmers WHERE age > 40;

-- Q2.8 Total quantity delivered
SELECT SUM(quantity_kg) AS Total_quantity FROM Deliveries;

-- Q2.9 Oldest to youngest
SELECT first_name, last_name, gender, age FROM Farmers ORDER BY age DESC;

-- Q2.10 Count and average age per gender
SELECT gender, COUNT(*) AS num_farmers, ROUND(AVG(age),1) AS avg_age FROM Farmers GROUP BY gender;

-- Q2.11 First name starts with A, or age 25 to 30
SELECT first_name, last_name FROM Farmers WHERE first_name LIKE 'A%' OR age BETWEEN 25 AND 30;

-- Q2.12 Highest priced crop (subquery)
SELECT crop_name, price_per_kg FROM Crops WHERE price_per_kg = (SELECT MAX(price_per_kg) FROM Crops);

-- Q2.13 Deliveries with farmer and crop names
SELECT f.first_name, f.last_name, c.crop_name, d.quantity_kg
FROM Deliveries d
INNER JOIN Farmers f ON d.farmer_id = f.farmer_id
INNER JOIN Crops c ON d.crop_id = c.crop_id;

-- Q2.14 Crops with total above 600 kg
SELECT c.crop_name, SUM(d.quantity_kg) AS total_kg
FROM Deliveries d JOIN Crops c ON d.crop_id = c.crop_id
GROUP BY c.crop_name
HAVING SUM(d.quantity_kg) > 600;

-- Q2.15 Value of each delivery
SELECT d.delivery_id, f.first_name, d.quantity_kg * c.price_per_kg AS delivery_value
FROM Deliveries d
JOIN Farmers f ON d.farmer_id = f.farmer_id
JOIN Crops c ON d.crop_id = c.crop_id
ORDER BY delivery_value DESC;

-- Q2.16 Farmers with a Grade A delivery
SELECT first_name, last_name FROM Farmers
WHERE farmer_id IN (SELECT farmer_id FROM Deliveries WHERE quality_grade = 'A');

-- Q2.17 Deliveries above average quantity
SELECT delivery_id, quantity_kg FROM Deliveries
WHERE quantity_kg > (SELECT AVG(quantity_kg) FROM Deliveries);

-- Q2.18 Farmers per crop (LEFT JOIN)
SELECT c.crop_name, COUNT(f.farmer_id) AS farmers
FROM Crops c LEFT JOIN Farmers f ON c.crop_id = f.crop_id
GROUP BY c.crop_name;

-- Q2.19 Deliveries per quality grade
SELECT quality_grade, COUNT(*) AS n, SUM(quantity_kg) AS kg
FROM Deliveries GROUP BY quality_grade ORDER BY quality_grade;

-- Q2.20 Index
CREATE INDEX idx_farmer_lastname ON Farmers(last_name);
DROP INDEX idx_farmer_lastname ON Farmers;

-- Q2.21 View
CREATE VIEW farmer_crops AS
SELECT f.first_name, f.last_name, c.crop_name
FROM Farmers f JOIN Crops c ON f.crop_id = c.crop_id;
SELECT * FROM farmer_crops;

-- Changing data (run these one at a time, then re-run the SELECTs to see the effect)
-- Q2.3
-- ALTER TABLE Farmers ADD phone_number VARCHAR(15);
-- ALTER TABLE Farmers DROP COLUMN phone_number;
-- Q2.5
-- UPDATE Crops SET price_per_kg = 1800 WHERE crop_id = 2;
-- Q2.6
-- DELETE FROM Deliveries WHERE delivery_id = 6;

-- Q7.1 Constraint tests (each of these should FAIL; read the error message)
-- INSERT INTO Deliveries VALUES (1, 302, 2, 100, 'A');      -- duplicate primary key
-- INSERT INTO Deliveries VALUES (7, 999, 2, 100, 'A');      -- foreign key: farmer 999 does not exist
-- DELETE FROM Crops WHERE crop_id = 1;                      -- foreign key: crop still in use


-- =====================================================================
-- PART B: Sunrise Institute (style of Test Two)
-- =====================================================================
CREATE DATABASE IF NOT EXISTS SunrisePractice;
USE SunrisePractice;

DROP TABLE IF EXISTS Assessments;
DROP TABLE IF EXISTS Trainees;
DROP TABLE IF EXISTS Programs;

CREATE TABLE Programs (
  program_id INT PRIMARY KEY,
  program_name VARCHAR(100) NOT NULL,
  duration INT
);

CREATE TABLE Trainees (
  trainee_id INT PRIMARY KEY,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  gender VARCHAR(10),
  age INT,
  program_id INT,
  FOREIGN KEY (program_id) REFERENCES Programs(program_id)
);

CREATE TABLE Assessments (
  assessment_id INT PRIMARY KEY,
  trainee_id INT,
  program_id INT,
  score INT,
  grade CHAR(1),
  FOREIGN KEY (trainee_id) REFERENCES Trainees(trainee_id),
  FOREIGN KEY (program_id) REFERENCES Programs(program_id)
);

-- Q3.2
ALTER TABLE Trainees ADD email VARCHAR(100);

INSERT INTO Programs VALUES (1,'Software Development',12),(2,'Networking',9),(3,'Graphic Design',6);

INSERT INTO Trainees (trainee_id, first_name, last_name, gender, age, program_id) VALUES
(201,'Joan','Atuhaire','Female',21,1),
(202,'Brian','Mugisha','Male',22,2),
(203,'Esther','Nuwagaba','Female',24,1),
(204,'Peter','Tumusiime','Male',20,3),
(205,'Mercy','Akampurira','Female',23,2),
(206,'Allan','Ssebunya','Male',25,1);

INSERT INTO Assessments VALUES
(1,201,1,78,'B'),(2,202,2,65,'C'),(3,203,1,89,'A'),
(4,204,3,54,'D'),(5,205,2,72,'B'),(6,206,1,91,'A');

-- Q3.4 Female trainees
SELECT first_name, last_name FROM Trainees WHERE gender = 'Female';

-- Q3.5 Average score
SELECT AVG(score) AS average_score FROM Assessments;

-- Q3.6 Update age
UPDATE Trainees SET age = 23 WHERE trainee_id = 202;

-- Q3.7 Trainees with program name
SELECT t.first_name, t.last_name, p.program_name
FROM Trainees t JOIN Programs p ON t.program_id = p.program_id;

-- Q3.8 Trainees per program
SELECT p.program_name, COUNT(t.trainee_id) AS trainees
FROM Programs p LEFT JOIN Trainees t ON p.program_id = t.program_id
GROUP BY p.program_name;

-- Q3.9 Highest scorer
SELECT t.first_name, t.last_name, a.score
FROM Trainees t JOIN Assessments a ON t.trainee_id = a.trainee_id
WHERE a.score = (SELECT MAX(score) FROM Assessments);

-- Q3.10 Above-average scorers
SELECT t.first_name, a.score
FROM Trainees t JOIN Assessments a ON t.trainee_id = a.trainee_id
WHERE a.score > (SELECT AVG(score) FROM Assessments)
ORDER BY a.score DESC;

-- Q3.11 Average per program above 70
SELECT p.program_name, ROUND(AVG(a.score),1) AS avg_score
FROM Assessments a JOIN Programs p ON a.program_id = p.program_id
GROUP BY p.program_name
HAVING AVG(a.score) > 70;


-- =====================================================================
-- PART C: Library system (Question 1.2): the ER diagram mapped to tables
-- =====================================================================
CREATE DATABASE IF NOT EXISTS LibraryPractice;
USE LibraryPractice;

CREATE TABLE Publisher (
  PublisherID INT PRIMARY KEY,
  Name VARCHAR(100) NOT NULL,
  Address VARCHAR(150)
);

CREATE TABLE Book (
  ISBN VARCHAR(20) PRIMARY KEY,
  Title VARCHAR(150) NOT NULL,
  Year INT,
  PublisherID INT,
  FOREIGN KEY (PublisherID) REFERENCES Publisher(PublisherID)
);

CREATE TABLE Member (
  MemberID INT PRIMARY KEY,
  Name VARCHAR(100) NOT NULL,
  Email VARCHAR(100),
  Phone VARCHAR(15)
);

CREATE TABLE Loan (
  MemberID INT,
  ISBN VARCHAR(20),
  LoanDate DATE,
  ReturnDate DATE,
  PRIMARY KEY (MemberID, ISBN, LoanDate),
  FOREIGN KEY (MemberID) REFERENCES Member(MemberID),
  FOREIGN KEY (ISBN) REFERENCES Book(ISBN)
);
