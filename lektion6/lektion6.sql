SELECT fldRegNo, MAX(fldBuyDate) FROM tblOwner GROUP BY fldRegNo;

SELECT fldCourse,
       YEAR(fldDate),
       COUNT(DISTINCT fldStudent)
FROM tblAttendance
GROUP BY fldCourse, YEAR(fldDate)
HAVING fldCourse = 'OOP';

SELECT fldCourse,
       YEAR(fldDate),
       COUNT(DISTINCT fldStudent)
FROM tblAttendance
WHERE fldCourse = 'OOP'
GROUP BY fldCourse, YEAR(fldDate);


SELECT *
FROM tblOrder;

SELECT *
FROM tblOrder
WHERE DATE_FORMAT(fldDate, '%m') = 10;

SELECT *
FROM tblOrder
WHERE DATE_FORMAT(fldDate, '%D') = 12;

SELECT DISTINCT DAYNAME(fldDate)
FROM tblOrder;

SELECT COUNT(DISTINCT DAYNAME(fldDate))
FROM tblOrder;

INSERT INTO tblOrder
VALUES (0, NOW(), DATE_ADD(NOW(), INTERVAL 2 DAY), 1);

SELECT *
FROM tblOrder
ORDER BY fldDate DESC
LIMIT 1;

SELECT *
FROM tblCustomer
WHERE CHAR_LENGTH(fldName) < 8;

SELECT CONCAT('Dear ', fldName)
FROM tblCustomer;

SELECT LEFT(fldName, LOCATE(" ", fldName))
FROM tblCustomer;

SELECT UCASE(fldName)
FROM tblCustomer;

SELECT *
FROM tblOwner;

SELECT fldRegNo, COUNT(*)
FROM tblOwner
WHERE fldBuyDate < '2009-01-01'
GROUP BY fldRegNo
HAVING COUNT(*) > 1;

SELECT fldCourse,
       YEAR(fldDate),
       COUNT(DISTINCT fldStudent) AS count
FROM tblAttendance
GROUP BY fldCourse, YEAR(fldDate);

SELECT YEAR(fldDate), COUNT(DISTINCT fldStudent)
FROM tblAttendance
GROUP BY YEAR(fldDate)
HAVING COUNT(fldStudent) > 1400;