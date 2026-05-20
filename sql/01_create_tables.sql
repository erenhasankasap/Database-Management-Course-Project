SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

CREATE SCHEMA IF NOT EXISTS `mydb` DEFAULT CHARACTER SET utf8;
USE `mydb`;

-- -----------------------------------------------------
-- Table `mydb`.`Users`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`Users`;
CREATE TABLE IF NOT EXISTS `mydb`.`Users` (
  `UserID`       INT NOT NULL AUTO_INCREMENT,
  `UserName`     VARCHAR(45) NULL,
  `UserEmail`    VARCHAR(45) NULL,
  `UserPassword` VARCHAR(45) NULL,
  `UserRole`     ENUM('patient', 'doctor', 'admin') NULL,
  PRIMARY KEY (`UserID`)
) ENGINE = InnoDB;

CREATE UNIQUE INDEX `UserID_UNIQUE` ON `mydb`.`Users` (`UserID` ASC) VISIBLE;

-- -----------------------------------------------------
-- Table `mydb`.`Admin`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`Admin`;
CREATE TABLE IF NOT EXISTS `mydb`.`Admin` (
  `AdminID`      INT NOT NULL AUTO_INCREMENT,
  `Users_UserID` INT NOT NULL,
  PRIMARY KEY (`AdminID`),
  CONSTRAINT `fk_Admin_Users1`
    FOREIGN KEY (`Users_UserID`) REFERENCES `mydb`.`Users` (`UserID`)
    ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE = InnoDB;

CREATE INDEX `fk_Admin_Users1_idx` ON `mydb`.`Admin` (`Users_UserID` ASC) VISIBLE;

-- -----------------------------------------------------
-- Table `mydb`.`Patients`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`Patients`;
CREATE TABLE IF NOT EXISTS `mydb`.`Patients` (
  `PatientID`     INT NOT NULL AUTO_INCREMENT,
  `PatientName`   VARCHAR(45) NULL,
  `PatientSurname` VARCHAR(45) NULL,
  `Users_UserID`  INT NOT NULL,
  PRIMARY KEY (`PatientID`),
  CONSTRAINT `fk_Patients_Users1`
    FOREIGN KEY (`Users_UserID`) REFERENCES `mydb`.`Users` (`UserID`)
    ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE = InnoDB;

CREATE INDEX `fk_Patients_Users1_idx` ON `mydb`.`Patients` (`Users_UserID` ASC) VISIBLE;

-- -----------------------------------------------------
-- Table `mydb`.`Insurance`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`Insurance`;
CREATE TABLE IF NOT EXISTS `mydb`.`Insurance` (
  `InsuranceID`       INT NOT NULL AUTO_INCREMENT,
  `InsuranceStatus`   ENUM('Valid', 'Expired', 'Non-existence') NULL,
  `Patients_PatientID` INT NOT NULL,
  PRIMARY KEY (`InsuranceID`),
  CONSTRAINT `fk_Insurance_Patients1`
    FOREIGN KEY (`Patients_PatientID`) REFERENCES `mydb`.`Patients` (`PatientID`)
    ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE = InnoDB;

CREATE INDEX `fk_Insurance_Patients1_idx` ON `mydb`.`Insurance` (`Patients_PatientID` ASC) VISIBLE;

-- -----------------------------------------------------
-- Table `mydb`.`Hospitals`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`Hospitals`;
CREATE TABLE IF NOT EXISTS `mydb`.`Hospitals` (
  `HospitalID`      INT NOT NULL AUTO_INCREMENT,
  `HospitalName`    VARCHAR(45) NULL,
  `HospitalPhone`   VARCHAR(45) NULL,
  `HospitalAddress` VARCHAR(45) NULL,
  PRIMARY KEY (`HospitalID`)
) ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table `mydb`.`Departments`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`Departments`;
CREATE TABLE IF NOT EXISTS `mydb`.`Departments` (
  `DepartmentID`        INT NOT NULL AUTO_INCREMENT,
  `DepartmentName`      VARCHAR(45) NULL,
  `Hospitals_HospitalID` INT NOT NULL,
  PRIMARY KEY (`DepartmentID`),
  CONSTRAINT `fk_Departments_Hospitals1`
    FOREIGN KEY (`Hospitals_HospitalID`) REFERENCES `mydb`.`Hospitals` (`HospitalID`)
    ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE = InnoDB;

CREATE INDEX `fk_Departments_Hospitals1_idx` ON `mydb`.`Departments` (`Hospitals_HospitalID` ASC) VISIBLE;

-- -----------------------------------------------------
-- Table `mydb`.`Doctors`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`Doctors`;
CREATE TABLE IF NOT EXISTS `mydb`.`Doctors` (
  `DoctorID`                INT NOT NULL AUTO_INCREMENT,
  `DoctorName`              VARCHAR(45) NULL,
  `DoctorSurname`           VARCHAR(45) NULL,
  `Users_UserID`            INT NOT NULL,
  `Departments_DepartmentID` INT NOT NULL,
  PRIMARY KEY (`DoctorID`),
  CONSTRAINT `fk_Doctors_Users1`
    FOREIGN KEY (`Users_UserID`) REFERENCES `mydb`.`Users` (`UserID`)
    ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_Doctors_Departments1`
    FOREIGN KEY (`Departments_DepartmentID`) REFERENCES `mydb`.`Departments` (`DepartmentID`)
    ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE = InnoDB;

CREATE INDEX `fk_Doctors_Users1_idx` ON `mydb`.`Doctors` (`Users_UserID` ASC) VISIBLE;
CREATE INDEX `fk_Doctors_Departments1_idx` ON `mydb`.`Doctors` (`Departments_DepartmentID` ASC) VISIBLE;

-- -----------------------------------------------------
-- Table `mydb`.`Specialty`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`Specialty`;
CREATE TABLE IF NOT EXISTS `mydb`.`Specialty` (
  `SpecialtyID`   INT NOT NULL AUTO_INCREMENT,
  `SpecialtyName` VARCHAR(45) NULL,
  PRIMARY KEY (`SpecialtyID`)
) ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table `mydb`.`DoctorSpecialty`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`DoctorSpecialty`;
CREATE TABLE IF NOT EXISTS `mydb`.`DoctorSpecialty` (
  `Doctors_DoctorID`     INT NOT NULL,
  `Specialty_SpecialtyID` INT NOT NULL,
  PRIMARY KEY (`Doctors_DoctorID`, `Specialty_SpecialtyID`),
  CONSTRAINT `fk_DoctorSpecialty_Doctors1`
    FOREIGN KEY (`Doctors_DoctorID`) REFERENCES `mydb`.`Doctors` (`DoctorID`)
    ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_DoctorSpecialty_Specialty1`
    FOREIGN KEY (`Specialty_SpecialtyID`) REFERENCES `mydb`.`Specialty` (`SpecialtyID`)
    ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE = InnoDB;

CREATE INDEX `fk_DoctorSpecialty_Specialty1_idx` ON `mydb`.`DoctorSpecialty` (`Specialty_SpecialtyID` ASC) VISIBLE;
CREATE INDEX `fk_DoctorSpecialty_Doctors1_idx`   ON `mydb`.`DoctorSpecialty` (`Doctors_DoctorID` ASC) VISIBLE;

-- -----------------------------------------------------
-- Table `mydb`.`Appointments`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`Appointments`;
CREATE TABLE IF NOT EXISTS `mydb`.`Appointments` (
  `AppointmentID`     INT NOT NULL AUTO_INCREMENT,
  `AppointmentDate`   DATE NULL,
  `AppointmentTime`   TIME NULL,
  `AppointmentStatus` ENUM('scheduled', 'completed', 'cancelled') NULL,
  `Patients_PatientID` INT NOT NULL,
  `Doctors_DoctorID`  INT NOT NULL,
  PRIMARY KEY (`AppointmentID`),
  CONSTRAINT `fk_Appointments_Patients1`
    FOREIGN KEY (`Patients_PatientID`) REFERENCES `mydb`.`Patients` (`PatientID`)
    ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_Appointments_Doctors1`
    FOREIGN KEY (`Doctors_DoctorID`) REFERENCES `mydb`.`Doctors` (`DoctorID`)
    ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE = InnoDB;

CREATE INDEX `fk_Appointments_Patients1_idx` ON `mydb`.`Appointments` (`Patients_PatientID` ASC) VISIBLE;
CREATE INDEX `fk_Appointments_Doctors1_idx`  ON `mydb`.`Appointments` (`Doctors_DoctorID` ASC) VISIBLE;

-- -----------------------------------------------------
-- Table `mydb`.`Prescriptions`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`Prescriptions`;
CREATE TABLE IF NOT EXISTS `mydb`.`Prescriptions` (
  `PrescriptionNo`            INT NOT NULL,
  `Appointments_AppointmentID` INT NOT NULL,
  `PrescriptionContent`       VARCHAR(200) NULL,
  `PrescriptionExpireDate`    DATE NULL,
  PRIMARY KEY (`PrescriptionNo`, `Appointments_AppointmentID`),
  CONSTRAINT `fk_Prescriptions_Appointments1`
    FOREIGN KEY (`Appointments_AppointmentID`) REFERENCES `mydb`.`Appointments` (`AppointmentID`)
    ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table `mydb`.`LabResults`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`LabResults`;
CREATE TABLE IF NOT EXISTS `mydb`.`LabResults` (
  `LabResultNo`               INT NOT NULL,
  `Appointments_AppointmentID` INT NOT NULL,
  `LabResultDate`             DATE NULL,
  `LabResultTestName`         VARCHAR(45) NULL,
  `LabResultResultValue`      VARCHAR(45) NULL,
  PRIMARY KEY (`LabResultNo`, `Appointments_AppointmentID`),
  CONSTRAINT `fk_LabResults_Appointments1`
    FOREIGN KEY (`Appointments_AppointmentID`) REFERENCES `mydb`.`Appointments` (`AppointmentID`)
    ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table `mydb`.`Billing`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`Billing`;
CREATE TABLE IF NOT EXISTS `mydb`.`Billing` (
  `BillingID`                  INT NOT NULL AUTO_INCREMENT,
  `BillingFee`                 FLOAT NULL,
  `BillingDate`                DATETIME NULL,
  `BillingStatus`              ENUM('paid', 'pending', 'cancelled') NULL,
  `Appointments_AppointmentID` INT NOT NULL,
  `Hospitals_HospitalID`       INT NOT NULL,
  PRIMARY KEY (`BillingID`),
  CONSTRAINT `fk_Billing_Appointments1`
    FOREIGN KEY (`Appointments_AppointmentID`) REFERENCES `mydb`.`Appointments` (`AppointmentID`)
    ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_Billing_Hospitals1`
    FOREIGN KEY (`Hospitals_HospitalID`) REFERENCES `mydb`.`Hospitals` (`HospitalID`)
    ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE = InnoDB;

CREATE INDEX `fk_Billing_Appointments1_idx` ON `mydb`.`Billing` (`Appointments_AppointmentID` ASC) VISIBLE;
CREATE INDEX `fk_Billing_Hospitals1_idx`    ON `mydb`.`Billing` (`Hospitals_HospitalID` ASC) VISIBLE;

-- -----------------------------------------------------
-- Table `mydb`.`PatientPhone`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`PatientPhone`;
CREATE TABLE IF NOT EXISTS `mydb`.`PatientPhone` (
  `PatientPhoneNumber` VARCHAR(45) NOT NULL,
  `Patients_PatientID` INT NOT NULL,
  PRIMARY KEY (`PatientPhoneNumber`, `Patients_PatientID`),
  CONSTRAINT `fk_PatientPhone_Patients1`
    FOREIGN KEY (`Patients_PatientID`) REFERENCES `mydb`.`Patients` (`PatientID`)
    ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE = InnoDB;

CREATE INDEX `fk_PatientPhone_Patients1_idx` ON `mydb`.`PatientPhone` (`Patients_PatientID` ASC) VISIBLE;

-- -----------------------------------------------------
-- Table `mydb`.`DoctorPhone`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`DoctorPhone`;
CREATE TABLE IF NOT EXISTS `mydb`.`DoctorPhone` (
  `DoctorPhoneNumber` VARCHAR(45) NOT NULL,
  `Doctors_DoctorID`  INT NOT NULL,
  PRIMARY KEY (`DoctorPhoneNumber`, `Doctors_DoctorID`),
  CONSTRAINT `fk_DoctorPhone_Doctors1`
    FOREIGN KEY (`Doctors_DoctorID`) REFERENCES `mydb`.`Doctors` (`DoctorID`)
    ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE = InnoDB;

CREATE INDEX `fk_DoctorPhone_Doctors1_idx` ON `mydb`.`DoctorPhone` (`Doctors_DoctorID` ASC) VISIBLE;

-- -----------------------------------------------------
-- Table `mydb`.`HospitalPhone`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`HospitalPhone`;
CREATE TABLE IF NOT EXISTS `mydb`.`HospitalPhone` (
  `HospitalPhoneNumber`  VARCHAR(45) NOT NULL,
  `Hospitals_HospitalID` INT NOT NULL,
  PRIMARY KEY (`HospitalPhoneNumber`, `Hospitals_HospitalID`),
  CONSTRAINT `fk_HospitalPhone_Hospitals1`
    FOREIGN KEY (`Hospitals_HospitalID`) REFERENCES `mydb`.`Hospitals` (`HospitalID`)
    ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE = InnoDB;

SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;