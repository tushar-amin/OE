DROP DATABASE IF EXISTS BloodBankDB;
CREATE DATABASE BloodBankDB;
USE BloodBankDB;

-- =========================================================
-- 1. TABLE CREATION
-- =========================================================

CREATE TABLE DONOR (
    Donor_ID INT PRIMARY KEY,
    Donor_Name VARCHAR(100) NOT NULL,
    Gender ENUM('Male','Female','Other') NOT NULL,
    Age TINYINT UNSIGNED NOT NULL,
    Blood_Group ENUM('A+','A-','B+','B-','AB+','AB-','O+','O-') NOT NULL,
    CONSTRAINT chk_donor_age CHECK (Age BETWEEN 18 AND 65)
) ENGINE=InnoDB;

CREATE TABLE DONOR_PHONE (
    Donor_ID INT NOT NULL,
    Phone_Number VARCHAR(15) NOT NULL,
    PRIMARY KEY (Donor_ID, Phone_Number),
    CONSTRAINT fk_donor_phone_donor
        FOREIGN KEY (Donor_ID) REFERENCES DONOR(Donor_ID)
        ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE BLOOD_BANK (
    Bank_ID INT PRIMARY KEY,
    Bank_Name VARCHAR(120) NOT NULL,
    License_Number VARCHAR(40) NOT NULL UNIQUE,
    Address VARCHAR(255) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE BANK_PHONE (
    Bank_ID INT NOT NULL,
    Phone_Number VARCHAR(15) NOT NULL,
    PRIMARY KEY (Bank_ID, Phone_Number),
    CONSTRAINT fk_bank_phone_bank
        FOREIGN KEY (Bank_ID) REFERENCES BLOOD_BANK(Bank_ID)
        ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE BANK_EMAIL (
    Bank_ID INT NOT NULL,
    Email VARCHAR(120) NOT NULL,
    PRIMARY KEY (Bank_ID, Email),
    CONSTRAINT fk_bank_email_bank
        FOREIGN KEY (Bank_ID) REFERENCES BLOOD_BANK(Bank_ID)
        ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE HOSPITAL (
    Hospital_ID INT PRIMARY KEY,
    Hospital_Name VARCHAR(120) NOT NULL,
    Contact_Person VARCHAR(100) NOT NULL,
    Address VARCHAR(255) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE HOSPITAL_PHONE (
    Hospital_ID INT NOT NULL,
    Phone_Number VARCHAR(15) NOT NULL,
    PRIMARY KEY (Hospital_ID, Phone_Number),
    CONSTRAINT fk_hospital_phone_hospital
        FOREIGN KEY (Hospital_ID) REFERENCES HOSPITAL(Hospital_ID)
        ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE HOSPITAL_EMAIL (
    Hospital_ID INT NOT NULL,
    Email VARCHAR(120) NOT NULL,
    PRIMARY KEY (Hospital_ID, Email),
    CONSTRAINT fk_hospital_email_hospital
        FOREIGN KEY (Hospital_ID) REFERENCES HOSPITAL(Hospital_ID)
        ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE DONATION (
    Donation_ID INT PRIMARY KEY,
    Donor_ID INT NOT NULL,
    Bank_ID INT NOT NULL,
    Donation_Date DATE NOT NULL,
    Volume INT NOT NULL,
    Screening_Status ENUM('Pending','Approved','Rejected') NOT NULL DEFAULT 'Pending',
    CONSTRAINT chk_donation_volume CHECK (Volume > 0),
    CONSTRAINT fk_donation_donor
        FOREIGN KEY (Donor_ID) REFERENCES DONOR(Donor_ID)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_donation_bank
        FOREIGN KEY (Bank_ID) REFERENCES BLOOD_BANK(Bank_ID)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE BLOOD_UNIT (
    Unit_ID INT PRIMARY KEY,
    Donation_ID INT NOT NULL,
    Bank_ID INT NOT NULL,
    Blood_Group ENUM('A+','A-','B+','B-','AB+','AB-','O+','O-') NOT NULL,
    Expiry_Date DATE NOT NULL,
    Status ENUM('Available','Reserved','Issued','Expired') NOT NULL DEFAULT 'Available',
    CONSTRAINT fk_blood_unit_donation
        FOREIGN KEY (Donation_ID) REFERENCES DONATION(Donation_ID)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_blood_unit_bank
        FOREIGN KEY (Bank_ID) REFERENCES BLOOD_BANK(Bank_ID)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE `REQUEST` (
    Request_ID INT PRIMARY KEY,
    Hospital_ID INT NOT NULL,
    Blood_Group ENUM('A+','A-','B+','B-','AB+','AB-','O+','O-') NOT NULL,
    Units_Required INT NOT NULL,
    Request_Date DATE NOT NULL,
    Request_Status ENUM('Pending','Approved','Partially_Fulfilled','Fulfilled','Cancelled')
        NOT NULL DEFAULT 'Pending',
    CONSTRAINT chk_units_required CHECK (Units_Required > 0),
    CONSTRAINT fk_request_hospital
        FOREIGN KEY (Hospital_ID) REFERENCES HOSPITAL(Hospital_ID)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- REQUEST_DETAILS is a WEAK ENTITY owned by REQUEST (identifying relationship
-- "Requires"): Unit_ID is the partial key and Request_ID is the owner's key,
-- so details are deleted automatically when their request is deleted.
CREATE TABLE REQUEST_DETAILS (
    Request_ID INT NOT NULL,
    Unit_ID INT NOT NULL,
    PRIMARY KEY (Request_ID, Unit_ID),
    CONSTRAINT uq_request_details_unit UNIQUE (Unit_ID),
    CONSTRAINT fk_request_details_request
        FOREIGN KEY (Request_ID) REFERENCES `REQUEST`(Request_ID)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_request_details_unit
        FOREIGN KEY (Unit_ID) REFERENCES BLOOD_UNIT(Unit_ID)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- =========================================================
-- 2. SAMPLE DATA
-- Main tables contain at least 10 records each.
-- =========================================================

INSERT INTO DONOR VALUES
(1,'Aarav Sharma','Male',25,'O+'),
(2,'Ananya Rao','Female',22,'A+'),
(3,'Rohan Kumar','Male',29,'B+'),
(4,'Diya Nair','Female',24,'AB+'),
(5,'Kiran Patel','Male',31,'O-'),
(6,'Meera Iyer','Female',27,'A-'),
(7,'Arjun Reddy','Male',35,'B-'),
(8,'Sneha Das','Female',23,'O+'),
(9,'Vikram Singh','Male',40,'AB-'),
(10,'Pooja Shetty','Female',26,'B+'),
(11,'Rahul Verma','Male',33,'A+'),
(12,'Nisha Gupta','Female',28,'O-'),
(13,'Sanjay Rao','Male',37,'A-'),
(14,'Kavya Menon','Female',21,'AB+'),
(15,'Manoj Kumar','Male',30,'O+');

INSERT INTO DONOR_PHONE VALUES
(1,'9000000001'),(2,'9000000002'),(3,'9000000003'),
(4,'9000000004'),(5,'9000000005'),(6,'9000000006'),
(7,'9000000007'),(8,'9000000008'),(9,'9000000009'),
(10,'9000000010'),(11,'9000000011'),(12,'9000000012'),
(13,'9000000013'),(14,'9000000014'),(15,'9000000015'),
(1,'9100000001'),(5,'9100000005');

INSERT INTO BLOOD_BANK VALUES
(1,'City Blood Bank','LIC-BB-001','MG Road, Bengaluru'),
(2,'Lifeline Blood Centre','LIC-BB-002','Jayanagar, Bengaluru'),
(3,'Red Cross Blood Bank','LIC-BB-003','Indiranagar, Bengaluru'),
(4,'Hope Blood Bank','LIC-BB-004','Rajajinagar, Bengaluru'),
(5,'Care Blood Centre','LIC-BB-005','Whitefield, Bengaluru'),
(6,'Unity Blood Bank','LIC-BB-006','Malleshwaram, Bengaluru'),
(7,'LifeSaver Blood Bank','LIC-BB-007','Banashankari, Bengaluru'),
(8,'Sanjeevani Blood Centre','LIC-BB-008','Hebbal, Bengaluru'),
(9,'People Blood Bank','LIC-BB-009','Yelahanka, Bengaluru'),
(10,'Trust Blood Centre','LIC-BB-010','Electronic City, Bengaluru');

INSERT INTO BANK_PHONE VALUES
(1,'08040000001'),(2,'08040000002'),(3,'08040000003'),
(4,'08040000004'),(5,'08040000005'),(6,'08040000006'),
(7,'08040000007'),(8,'08040000008'),(9,'08040000009'),
(10,'08040000010');

INSERT INTO BANK_EMAIL VALUES
(1,'citybb@example.org'),(2,'lifeline@example.org'),
(3,'redcross@example.org'),(4,'hope@example.org'),
(5,'care@example.org'),(6,'unity@example.org'),
(7,'lifesaver@example.org'),(8,'sanjeevani@example.org'),
(9,'peoplebb@example.org'),(10,'trust@example.org');

INSERT INTO HOSPITAL VALUES
(1,'Bengaluru City Hospital','Dr. Kavitha','Shivajinagar, Bengaluru'),
(2,'Northside Medical Centre','Dr. Prakash','Hebbal, Bengaluru'),
(3,'Green Valley Hospital','Dr. Anil','Jayanagar, Bengaluru'),
(4,'Sunrise Multispeciality','Dr. Farah','Whitefield, Bengaluru'),
(5,'People Care Hospital','Dr. Ramesh','Rajajinagar, Bengaluru'),
(6,'Unity Health Hospital','Dr. Snehal','Malleshwaram, Bengaluru'),
(7,'Starlight Hospital','Dr. Joseph','Indiranagar, Bengaluru'),
(8,'Metro Medical Institute','Dr. Divya','Electronic City, Bengaluru'),
(9,'Hopewell Hospital','Dr. Naveen','Banashankari, Bengaluru'),
(10,'Sanjeevani Hospital','Dr. Asha','Yelahanka, Bengaluru');

INSERT INTO HOSPITAL_PHONE VALUES
(1,'08050000001'),(2,'08050000002'),(3,'08050000003'),
(4,'08050000004'),(5,'08050000005'),(6,'08050000006'),
(7,'08050000007'),(8,'08050000008'),(9,'08050000009'),
(10,'08050000010');

INSERT INTO HOSPITAL_EMAIL VALUES
(1,'cityhospital@example.org'),(2,'northside@example.org'),
(3,'greenvalley@example.org'),(4,'sunrise@example.org'),
(5,'peoplecare@example.org'),(6,'unityhealth@example.org'),
(7,'starlight@example.org'),(8,'metro@example.org'),
(9,'hopewell@example.org'),(10,'sanjeevanihospital@example.org');

INSERT INTO DONATION VALUES
(1001,1,1,'2026-01-05',450,'Approved'),
(1002,2,2,'2026-01-08',400,'Approved'),
(1003,3,3,'2026-01-12',450,'Approved'),
(1004,4,4,'2026-01-15',350,'Approved'),
(1005,5,5,'2026-01-18',450,'Approved'),
(1006,6,6,'2026-01-20',400,'Approved'),
(1007,7,7,'2026-01-22',450,'Approved'),
(1008,8,8,'2026-01-25',450,'Approved'),
(1009,9,9,'2026-01-27',400,'Approved'),
(1010,10,10,'2026-02-01',450,'Approved'),
(1011,11,1,'2026-02-04',450,'Approved'),
(1012,12,2,'2026-02-07',400,'Approved'),
(1013,13,3,'2026-02-10',450,'Approved'),
(1014,14,4,'2026-02-13',350,'Approved'),
(1015,15,5,'2026-02-16',450,'Approved');

INSERT INTO BLOOD_UNIT VALUES
(2001,1001,1,'O+','2027-02-04','Reserved'),
(2002,1002,2,'A+','2027-02-07','Issued'),
(2003,1003,3,'B+','2027-02-11','Reserved'),
(2004,1004,4,'AB+','2027-02-14','Reserved'),
(2005,1005,5,'O-','2027-02-17','Available'),
(2006,1006,6,'A-','2027-02-19','Issued'),
(2007,1007,7,'B-','2027-02-21','Reserved'),
(2008,1008,8,'O+','2027-02-24','Issued'),
(2009,1009,9,'AB-','2026-02-26','Expired'),
(2010,1010,10,'B+','2027-03-03','Available'),
(2011,1011,1,'A+','2027-03-06','Available'),
(2012,1012,2,'O-','2027-03-09','Reserved'),
(2013,1013,3,'A-','2027-03-12','Available'),
(2014,1014,4,'AB+','2027-03-15','Available'),
(2015,1015,5,'O+','2027-03-18','Available');

INSERT INTO `REQUEST` VALUES
(3001,1,'O+',2,'2026-02-02','Approved'),
(3002,2,'A+',1,'2026-02-03','Fulfilled'),
(3003,3,'B+',2,'2026-02-04','Partially_Fulfilled'),
(3004,4,'AB+',1,'2026-02-05','Approved'),
(3005,5,'O-',3,'2026-02-06','Pending'),
(3006,6,'A-',1,'2026-02-07','Fulfilled'),
(3007,7,'B-',2,'2026-02-08','Pending'),
(3008,8,'O+',1,'2026-02-09','Fulfilled'),
(3009,9,'AB-',1,'2026-02-10','Cancelled'),
(3010,10,'B+',2,'2026-02-11','Approved');

INSERT INTO REQUEST_DETAILS VALUES
(3001,2001),(3002,2002),(3003,2003),(3004,2004),
(3006,2006),(3007,2007),(3008,2008),(3009,2009);

-- =========================================================
-- HOW TO TAKE SCREENSHOTS
-- Every query is numbered (Query 1 to Query 16). Each result
-- grid starts with a column named Output (for example Q3-B)
-- so the screenshot number matches the query number.
-- Run the script in order from this point.
-- =========================================================

-- =========================================================
-- 3. DATA MANIPULATION: INSERT, UPDATE, DELETE
-- =========================================================

-- Query 1: INSERT a new donor (before and after output shown).
SELECT  DONOR.*
FROM DONOR WHERE Donor_ID = 16;

INSERT INTO DONOR (Donor_ID, Donor_Name, Gender, Age, Blood_Group)
VALUES (16,'Ishita Rao','Female',24,'A+');

SELECT 'Q1' AS Output, DONOR.*
FROM DONOR WHERE Donor_ID = 16;

-- Query 2: UPDATE the newly inserted donor's age (before and after).
UPDATE DONOR
SET Age = 25
WHERE Donor_ID = 16;

SELECT 'Q2' AS Output, Donor_ID, Donor_Name, Age
FROM DONOR WHERE Donor_ID = 16;

-- Query 3: DELETE one donor phone number (the donor record remains).
-- LEFT JOIN is used so the donor is still displayed after the
-- phone number is deleted (Phone_Number shows NULL).

DELETE FROM DONOR_PHONE
WHERE Donor_ID = 15 AND Phone_Number = '9000000015';

SELECT 'Q3' AS Output,
       dn.Donor_ID, dn.Donor_Name, dp.Phone_Number
FROM DONOR dn
LEFT JOIN DONOR_PHONE dp ON dn.Donor_ID = dp.Donor_ID
WHERE dn.Donor_ID = 15;

-- =========================================================
-- 4. JOIN QUERIES
-- =========================================================

-- Query 4: Donor donation history with blood bank details.
SELECT 'Q4' AS Output, d.Donation_ID, dn.Donor_Name, dn.Blood_Group,
       b.Bank_Name, d.Donation_Date, d.Volume, d.Screening_Status
FROM DONATION AS d
JOIN DONOR AS dn ON d.Donor_ID = dn.Donor_ID
JOIN BLOOD_BANK AS b ON d.Bank_ID = b.Bank_ID
ORDER BY d.Donation_ID;

-- Query 5: Hospital requests and allocated blood unit details.
SELECT 'Q5' AS Output, r.Request_ID, h.Hospital_Name, r.Blood_Group,
       r.Units_Required, r.Request_Status,
       bu.Unit_ID, bu.Status AS Unit_Status
FROM `REQUEST` AS r
JOIN HOSPITAL AS h ON r.Hospital_ID = h.Hospital_ID
LEFT JOIN REQUEST_DETAILS AS rd ON r.Request_ID = rd.Request_ID
LEFT JOIN BLOOD_UNIT AS bu ON rd.Unit_ID = bu.Unit_ID
ORDER BY r.Request_ID, bu.Unit_ID;

-- =========================================================
-- 5. SUBQUERY QUERIES
-- =========================================================

-- Query 6: Donors whose total donated volume is above the
-- average total donated volume per donor.
SELECT 'Q6' AS Output, dn.Donor_ID, dn.Donor_Name, SUM(d.Volume) AS Total_Volume
FROM DONOR AS dn
JOIN DONATION AS d ON dn.Donor_ID = d.Donor_ID
GROUP BY dn.Donor_ID, dn.Donor_Name
HAVING SUM(d.Volume) > (
    SELECT AVG(donor_total)
    FROM (
        SELECT SUM(Volume) AS donor_total
        FROM DONATION
        GROUP BY Donor_ID
    ) AS donor_totals
)
ORDER BY Total_Volume DESC;

-- Query 7: Blood banks that currently have more available
-- blood units than the average available-unit count per bank.
SELECT 'Q7' AS Output, b.Bank_ID, b.Bank_Name,
       (SELECT COUNT(*)
        FROM BLOOD_UNIT bu
        WHERE bu.Bank_ID = b.Bank_ID
          AND bu.Status = 'Available') AS Available_Units
FROM BLOOD_BANK b
WHERE (SELECT COUNT(*)
       FROM BLOOD_UNIT bu
       WHERE bu.Bank_ID = b.Bank_ID
         AND bu.Status = 'Available')
      >
      (SELECT AVG(bank_count)
       FROM (
           SELECT COUNT(*) AS bank_count
           FROM BLOOD_UNIT
           WHERE Status = 'Available'
           GROUP BY Bank_ID
       ) AS bank_totals)
ORDER BY Available_Units DESC;

-- =========================================================
-- 6. AGGREGATE FUNCTION, GROUP BY AND HAVING
-- =========================================================

-- Query 8: Total donations and total blood volume per bank.
-- Display only banks with at least 800 ml donated.
SELECT 'Q8' AS Output, b.Bank_ID, b.Bank_Name,
       COUNT(d.Donation_ID) AS Total_Donations,
       COALESCE(SUM(d.Volume), 0) AS Total_Volume_ML,
       ROUND(AVG(d.Volume), 2) AS Average_Volume_ML
FROM BLOOD_BANK b
JOIN DONATION d ON b.Bank_ID = d.Bank_ID
GROUP BY b.Bank_ID, b.Bank_Name
HAVING SUM(d.Volume) >= 800
ORDER BY Total_Volume_ML DESC;

-- =========================================================
-- 7. INDEXING AND QUERY OPTIMIZATION
-- =========================================================

-- Query 9: Create indexes, then display the indexes of BLOOD_UNIT.
CREATE INDEX idx_donor_blood_group
    ON DONOR(Blood_Group);

CREATE INDEX idx_donation_donor_date
    ON DONATION(Donor_ID, Donation_Date);

CREATE INDEX idx_blood_unit_bank_group_status
    ON BLOOD_UNIT(Bank_ID, Blood_Group, Status);

CREATE INDEX idx_request_hospital_status_date
    ON `REQUEST`(Hospital_ID, Request_Status, Request_Date);

SELECT 'Q9: indexes on BLOOD_UNIT' AS Output;
SHOW INDEX FROM BLOOD_UNIT;

-- Query 10: EXPLAIN - check whether MySQL uses the composite index
-- idx_blood_unit_bank_group_status.
SELECT 'Q10: EXPLAIN blood unit search' AS Output;
EXPLAIN
SELECT Unit_ID, Expiry_Date, Status
FROM BLOOD_UNIT FORCE INDEX (idx_blood_unit_bank_group_status)
WHERE Bank_ID = 1
  AND Blood_Group = 'A+'
  AND Status = 'Available';

-- Query 11: EXPLAIN - donation history search using the composite index
-- idx_donation_donor_date.
SELECT 'Q11: EXPLAIN donation history search' AS Output;
EXPLAIN
SELECT Donation_ID, Donation_Date, Volume
FROM DONATION
WHERE Donor_ID = 1
ORDER BY Donation_Date;

-- =========================================================
-- 8. TRANSACTIONS: ROLLBACK AND COMMIT
-- =========================================================

-- Query 12: ROLLBACK - the change is cancelled.
START TRANSACTION;
UPDATE BLOOD_UNIT
SET Status = 'Reserved'
WHERE Unit_ID = 2010;

SELECT 'Q12-A (inside transaction, before ROLLBACK)' AS Output, Unit_ID, Status
FROM BLOOD_UNIT WHERE Unit_ID = 2010;

ROLLBACK;

SELECT 'Q12-B (after ROLLBACK: back to Available)' AS Output, Unit_ID, Status
FROM BLOOD_UNIT WHERE Unit_ID = 2010;

-- Query 13: COMMIT - the change is saved permanently.
START TRANSACTION;
UPDATE BLOOD_UNIT
SET Status = 'Reserved'
WHERE Unit_ID = 2010;
COMMIT;

SELECT 'Q13 (after COMMIT: Reserved)' AS Output, Unit_ID, Status
FROM BLOOD_UNIT WHERE Unit_ID = 2010;

-- =========================================================
-- 9. TRIGGER
-- When a blood unit is allocated to a request (row inserted into
-- REQUEST_DETAILS), the trigger automatically changes the status
-- of that unit from Available to Reserved.
-- =========================================================

DROP TRIGGER IF EXISTS trg_reserve_unit_after_allocation;

DELIMITER $$
CREATE TRIGGER trg_reserve_unit_after_allocation
AFTER INSERT ON REQUEST_DETAILS
FOR EACH ROW
BEGIN
    UPDATE BLOOD_UNIT
    SET Status = 'Reserved'
    WHERE Unit_ID = NEW.Unit_ID
      AND Status = 'Available';
END$$
DELIMITER ;

-- Query 14: Test the trigger (unit 2005 is Available, group O-,
-- and request 3005 asks for O- blood).
SELECT 'Q14-A (before allocation)' AS Output, Unit_ID, Blood_Group, Status
FROM BLOOD_UNIT WHERE Unit_ID = 2005;

INSERT INTO REQUEST_DETAILS (Request_ID, Unit_ID)
VALUES (3005, 2005);

SELECT 'Q14-B (after allocation: trigger fired)' AS Output, Unit_ID, Blood_Group, Status
FROM BLOOD_UNIT WHERE Unit_ID = 2005;

-- =========================================================
-- 10. CURSOR (inside a stored procedure)
-- The cursor reads each blood bank one by one, counts its available
-- units and stores a stock level (EMPTY, LOW or OK) in a temporary
-- table, which is then displayed as a stock report.
-- =========================================================

DROP PROCEDURE IF EXISTS sp_bank_stock_report;

DELIMITER $$
CREATE PROCEDURE sp_bank_stock_report()
BEGIN
    DECLARE v_done INT DEFAULT 0;
    DECLARE v_bank_id INT;
    DECLARE v_bank_name VARCHAR(120);
    DECLARE v_available INT;
    DECLARE cur_bank CURSOR FOR
        SELECT Bank_ID, Bank_Name FROM BLOOD_BANK ORDER BY Bank_ID;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_done = 1;

    DROP TEMPORARY TABLE IF EXISTS tmp_bank_stock;
    CREATE TEMPORARY TABLE tmp_bank_stock (
        Bank_ID INT,
        Bank_Name VARCHAR(120),
        Available_Units INT,
        Stock_Level VARCHAR(10)
    );

    OPEN cur_bank;
    read_loop: LOOP
        FETCH cur_bank INTO v_bank_id, v_bank_name;
        IF v_done = 1 THEN
            LEAVE read_loop;
        END IF;

        SELECT COUNT(*) INTO v_available
        FROM BLOOD_UNIT
        WHERE Bank_ID = v_bank_id AND Status = 'Available';

        INSERT INTO tmp_bank_stock
        VALUES (v_bank_id, v_bank_name, v_available,
                CASE WHEN v_available = 0 THEN 'EMPTY'
                     WHEN v_available = 1 THEN 'LOW'
                     ELSE 'OK' END);
    END LOOP;
    CLOSE cur_bank;

    SELECT 'Q15' AS Output, Bank_ID, Bank_Name, Available_Units, Stock_Level
    FROM tmp_bank_stock
    ORDER BY Bank_ID;
END$$
DELIMITER ;

-- Query 15: Run the cursor procedure.
CALL sp_bank_stock_report();

-- =========================================================
-- 11. FINAL ROW COUNT CHECK
-- =========================================================

-- Query 16: Row count of every table after all operations.
SELECT 'Q16: row count of every table' AS Output;
SELECT 'DONOR' AS Table_Name, COUNT(*) AS Row_Count FROM DONOR
UNION ALL SELECT 'BLOOD_BANK', COUNT(*) FROM BLOOD_BANK
UNION ALL SELECT 'HOSPITAL', COUNT(*) FROM HOSPITAL
UNION ALL SELECT 'DONATION', COUNT(*) FROM DONATION
UNION ALL SELECT 'BLOOD_UNIT', COUNT(*) FROM BLOOD_UNIT
UNION ALL SELECT 'REQUEST', COUNT(*) FROM `REQUEST`
UNION ALL SELECT 'REQUEST_DETAILS', COUNT(*) FROM REQUEST_DETAILS
UNION ALL SELECT 'DONOR_PHONE', COUNT(*) FROM DONOR_PHONE
UNION ALL SELECT 'BANK_PHONE', COUNT(*) FROM BANK_PHONE
UNION ALL SELECT 'BANK_EMAIL', COUNT(*) FROM BANK_EMAIL
UNION ALL SELECT 'HOSPITAL_PHONE', COUNT(*) FROM HOSPITAL_PHONE
UNION ALL SELECT 'HOSPITAL_EMAIL', COUNT(*) FROM HOSPITAL_EMAIL;
