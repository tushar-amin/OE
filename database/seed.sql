-- Original source sample rows only; demo mutations are intentionally omitted.

-- Main tables contain at least 10 records each.
-- =========================================================

INSERT IGNORE INTO DONOR VALUES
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

INSERT IGNORE INTO DONOR_PHONE VALUES
(1,'9000000001'),(2,'9000000002'),(3,'9000000003'),
(4,'9000000004'),(5,'9000000005'),(6,'9000000006'),
(7,'9000000007'),(8,'9000000008'),(9,'9000000009'),
(10,'9000000010'),(11,'9000000011'),(12,'9000000012'),
(13,'9000000013'),(14,'9000000014'),(15,'9000000015'),
(1,'9100000001'),(5,'9100000005');

INSERT IGNORE INTO BLOOD_BANK VALUES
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

INSERT IGNORE INTO BANK_PHONE VALUES
(1,'08040000001'),(2,'08040000002'),(3,'08040000003'),
(4,'08040000004'),(5,'08040000005'),(6,'08040000006'),
(7,'08040000007'),(8,'08040000008'),(9,'08040000009'),
(10,'08040000010');

INSERT IGNORE INTO BANK_EMAIL VALUES
(1,'citybb@example.org'),(2,'lifeline@example.org'),
(3,'redcross@example.org'),(4,'hope@example.org'),
(5,'care@example.org'),(6,'unity@example.org'),
(7,'lifesaver@example.org'),(8,'sanjeevani@example.org'),
(9,'peoplebb@example.org'),(10,'trust@example.org');

INSERT IGNORE INTO HOSPITAL VALUES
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

INSERT IGNORE INTO HOSPITAL_PHONE VALUES
(1,'08050000001'),(2,'08050000002'),(3,'08050000003'),
(4,'08050000004'),(5,'08050000005'),(6,'08050000006'),
(7,'08050000007'),(8,'08050000008'),(9,'08050000009'),
(10,'08050000010');

INSERT IGNORE INTO HOSPITAL_EMAIL VALUES
(1,'cityhospital@example.org'),(2,'northside@example.org'),
(3,'greenvalley@example.org'),(4,'sunrise@example.org'),
(5,'peoplecare@example.org'),(6,'unityhealth@example.org'),
(7,'starlight@example.org'),(8,'metro@example.org'),
(9,'hopewell@example.org'),(10,'sanjeevanihospital@example.org');

INSERT IGNORE INTO DONATION VALUES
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

INSERT IGNORE INTO BLOOD_UNIT VALUES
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

INSERT IGNORE INTO `REQUEST` VALUES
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

INSERT IGNORE INTO REQUEST_DETAILS VALUES
(3001,2001),(3002,2002),(3003,2003),(3004,2004),
(3006,2006),(3007,2007),(3008,2008),(3009,2009);

-- =========================================================
