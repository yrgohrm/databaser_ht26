USE mysql;

DROP DATABASE IF EXISTS dbLecture6;

CREATE DATABASE dbLecture6;

USE dbLecture6;

-- Skapa tabellen för kunder
CREATE TABLE tblCustomer
(
    fldCustomerID INT AUTO_INCREMENT PRIMARY KEY,
    fldName       VARCHAR(100) NOT NULL,
    fldEmail      VARCHAR(100)
);

-- Skapa tabellen för ordrar
CREATE TABLE tblOrder
(
    fldOrderID      INT AUTO_INCREMENT PRIMARY KEY,
    fldDate         DATETIME NOT NULL,
    fldDeliveryDate DATETIME,
    fldCustomerID   INT,
    FOREIGN KEY (fldCustomerID) REFERENCES tblCustomer (fldCustomerID)
);

-- Lägg in testdata i tblCustomer
-- Innehåller både korta och långa namn (över/under 5 tecken) samt mellanslag för LOCATE
INSERT INTO tblCustomer (fldName, fldEmail)
VALUES ('Anna Andersson', 'anna@example.com'),
       ('Bo Ek', 'bo@example.com'),
       ('Carl-Johan Lindqvist', 'cj@example.com'),
       ('Eva', 'eva@example.com'),
       ('David Svensson', 'david@example.com'),
       ('Frida Holm', 'frida.holm@example.com'),
       ('Gustav', 'gustav@example.com'),
       ('Hanna Bergström', 'hanna.b@example.com'),
       ('Isak Ny', 'isak@example.com'),
       ('Johanna af Ugglas', 'johanna@example.com'),
       ('Karl', 'karl@example.com'),
       ('Linnéa Sjöberg', 'linnea@example.com'),
       ('Maja Li', 'maja@example.com'),
       ('Niklas Östlund', 'niklas@example.com'),
       ('Olivia von Sydow', 'olivia@example.com');

-- Lägg in testdata i tblOrder
-- Innehåller ordrar i oktober (månad 10) och på den 12:e dagen i månaden
INSERT INTO tblOrder (fldDate, fldDeliveryDate, fldCustomerID)
VALUES ('2026-10-12 10:30:00', '2026-10-14 10:30:00', 1),
       ('2026-10-25 14:15:00', '2026-10-27 14:15:00', 2),
       ('2026-05-12 09:00:00', '2026-05-14 09:00:00', 3),
       ('2026-11-01 16:45:00', '2026-11-03 16:45:00', 4),
       ('2026-08-19 11:20:00', '2026-08-21 11:20:00', 5),
       ('2026-01-12 08:15:00', '2026-01-14 08:15:00', 6),
       ('2026-02-14 12:30:00', '2026-02-16 12:30:00', 7),
       ('2026-03-22 17:45:00', '2026-03-24 17:45:00', 8),
       ('2026-04-12 11:00:00', '2026-04-14 11:00:00', 9),
       ('2026-06-06 15:20:00', '2026-06-08 15:20:00', 10),
       ('2026-07-19 09:40:00', '2026-07-21 09:40:00', 11),
       ('2026-09-12 13:10:00', '2026-09-14 13:10:00', 12),
       ('2026-10-03 10:05:00', '2026-10-05 10:05:00', 13),
       ('2026-10-12 18:50:00', '2026-10-14 18:50:00', 14),
       ('2026-10-31 20:15:00', '2026-11-02 20:15:00', 15),
       ('2026-11-15 14:00:00', '2026-11-17 14:00:00', 1),
       ('2026-12-12 07:30:00', '2026-12-14 07:30:00', 3),
       ('2026-12-24 11:11:00', '2026-12-26 11:11:00', 6),
       ('2026-10-18 16:00:00', '2026-10-20 16:00:00', 8),
       ('2026-05-29 19:25:00', '2026-05-31 19:25:00', 10);

-- Skapa tabellen tblOwner
CREATE TABLE tblOwner (
    fldId INT AUTO_INCREMENT PRIMARY KEY,
    fldRegNo VARCHAR(10) NOT NULL,
    fldBuyDate DATE NOT NULL,
    fldMeterCount INT NOT NULL,
    fldPrice INT NOT NULL
);

-- Lägg in datan i tblOwner
INSERT INTO tblOwner (fldId, fldRegNo, fldBuyDate, fldMeterCount, fldPrice) VALUES
(1, 'ABC 123', '2008-08-20', 12063, 58000),
(2, 'CDA 123', '2008-08-23', 127852, 160000),
(3, 'ABC 123', '2008-08-26', 12890, 56000),
(4, 'CDE 456', '2008-08-21', 89508, 20000),
(5, 'BCD 789', '2008-08-26', 296000, 120000),
(6, 'ABC 123', '2010-09-23', 12378, 12345);

-- Skapa tabellen tblAttendance
CREATE TABLE tblAttendance (
    fldId INT AUTO_INCREMENT PRIMARY KEY,
    fldCourse VARCHAR(50) NOT NULL,
    fldStudent VARCHAR(50) NOT NULL,
    fldDate DATE NOT NULL
);

-- Lägg in testdata som uppfyller alla tre grupperingar
INSERT INTO tblAttendance (fldCourse, fldStudent, fldDate) VALUES
-- Databaser (totalt 3 närvarotillfällen, 2 unika studenter: Anna och Bo)
('Databaser', 'Anna', '2020-09-10'),
('Databaser', 'Bo',   '2020-09-17'),
('Databaser', 'Anna', '2021-01-15'),

-- OOP (totalt 7 närvarotillfällen, 3 unika studenter: Calle, David och Eva)
('OOP', 'Calle', '2020-10-05'),
('OOP', 'David', '2020-10-05'),
('OOP', 'Eva',   '2020-10-12'),
('OOP', 'Calle', '2020-10-19'),
('OOP', 'David', '2021-02-10'),
('OOP', 'Eva',   '2021-02-17'),
('OOP', 'Eva',   '2021-02-24');

-- Byt delimiter så att MySQL kan tolka hela proceduren som ett block
DELIMITER $$

CREATE PROCEDURE GenerateAttendanceData()
BEGIN
    DECLARE i INT DEFAULT 1;
    DECLARE v_course VARCHAR(50);
    DECLARE v_student VARCHAR(50);
    DECLARE v_date DATE;

    -- Stäng av autocommit under loopen för att insättningen ska gå på under en sekund
    SET autocommit = 0;

    WHILE i <= 10000 DO
        -- Slumpa fram en av 8 datorrelaterade kurser (ej OOP eller Databaser)
        SET v_course = ELT(FLOOR(1 + RAND() * 8),
            'Webbutveckling',
            'Operativsystem',
            'Datornätverk',
            'Cybersäkerhet',
            'Algoritmer och datastrukturer',
            'Artificiell intelligens',
            'OOP',
            'Mjukvarutestning'
        );

        -- Slumpa fram en av 20 studenter
        SET v_student = ELT(FLOOR(1 + RAND() * 20),
            'Alex', 'Bella', 'Casper', 'Daniella', 'Elias',
            'Filippa', 'Gabriel', 'Hedda', 'Isak', 'Julia',
            'Kevin', 'Lina', 'Marcus', 'Nora', 'Oscar',
            'Petra', 'Rasmus', 'Sara', 'Tobias', 'Viktor'
        );

        -- Slumpa fram ett datum mellan 2020-01-01 och 2026-12-31 (ca 2556 dagar)
        SET v_date = DATE_ADD('2020-01-01', INTERVAL FLOOR(RAND() * 2557) DAY);

        -- Infoga raden
        INSERT INTO tblAttendance (fldCourse, fldStudent, fldDate)
        VALUES (v_course, v_student, v_date);

        SET i = i + 1;
    END WHILE;

    -- Spara alla 10 000 rader och återställ autocommit
    COMMIT;
    SET autocommit = 1;
END$$

-- Återställ standard-delimiter
DELIMITER ;

-- Kör proceduren för att generera datan
CALL GenerateAttendanceData();

-- Städa bort proceduren när datan är genererad (valfritt)
DROP PROCEDURE GenerateAttendanceData;

-- index som gör skillnaden mellan de två prestandamätningarna större
CREATE INDEX idx_attendance_course_date_student
ON tblAttendance (fldCourse, fldDate, fldStudent);