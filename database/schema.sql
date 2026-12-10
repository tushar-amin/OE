-- Source schema tables; safe non-destructive initializer.

-- =========================================================

CREATE TABLE IF NOT EXISTS DONOR (
    Donor_ID INT PRIMARY KEY,
    Donor_Name VARCHAR(100) NOT NULL,
    Gender ENUM('Male','Female','Other') NOT NULL,
    Age TINYINT UNSIGNED NOT NULL,
    Blood_Group ENUM('A+','A-','B+','B-','AB+','AB-','O+','O-') NOT NULL,
    CONSTRAINT chk_donor_age CHECK (Age BETWEEN 18 AND 65)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS DONOR_PHONE (
    Donor_ID INT NOT NULL,
    Phone_Number VARCHAR(15) NOT NULL,
    PRIMARY KEY (Donor_ID, Phone_Number),
    CONSTRAINT fk_donor_phone_donor
        FOREIGN KEY (Donor_ID) REFERENCES DONOR(Donor_ID)
        ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS BLOOD_BANK (
    Bank_ID INT PRIMARY KEY,
    Bank_Name VARCHAR(120) NOT NULL,
    License_Number VARCHAR(40) NOT NULL UNIQUE,
    Address VARCHAR(255) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS BANK_PHONE (
    Bank_ID INT NOT NULL,
    Phone_Number VARCHAR(15) NOT NULL,
    PRIMARY KEY (Bank_ID, Phone_Number),
    CONSTRAINT fk_bank_phone_bank
        FOREIGN KEY (Bank_ID) REFERENCES BLOOD_BANK(Bank_ID)
        ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS BANK_EMAIL (
    Bank_ID INT NOT NULL,
    Email VARCHAR(120) NOT NULL,
    PRIMARY KEY (Bank_ID, Email),
    CONSTRAINT fk_bank_email_bank
        FOREIGN KEY (Bank_ID) REFERENCES BLOOD_BANK(Bank_ID)
        ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS HOSPITAL (
    Hospital_ID INT PRIMARY KEY,
    Hospital_Name VARCHAR(120) NOT NULL,
    Contact_Person VARCHAR(100) NOT NULL,
    Address VARCHAR(255) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS HOSPITAL_PHONE (
    Hospital_ID INT NOT NULL,
    Phone_Number VARCHAR(15) NOT NULL,
    PRIMARY KEY (Hospital_ID, Phone_Number),
    CONSTRAINT fk_hospital_phone_hospital
        FOREIGN KEY (Hospital_ID) REFERENCES HOSPITAL(Hospital_ID)
        ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS HOSPITAL_EMAIL (
    Hospital_ID INT NOT NULL,
    Email VARCHAR(120) NOT NULL,
    PRIMARY KEY (Hospital_ID, Email),
    CONSTRAINT fk_hospital_email_hospital
        FOREIGN KEY (Hospital_ID) REFERENCES HOSPITAL(Hospital_ID)
        ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS DONATION (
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

CREATE TABLE IF NOT EXISTS BLOOD_UNIT (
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

CREATE TABLE IF NOT EXISTS `REQUEST` (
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
CREATE TABLE IF NOT EXISTS REQUEST_DETAILS (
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
