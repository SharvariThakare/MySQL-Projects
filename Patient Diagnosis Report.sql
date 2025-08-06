CREATE DATABASE Diagnosis_Report;
USE Diagnosis_Report;
/* Write a query to create a patients table with the date, patient ID, patient name, age, weight, gender, location, phone number,
 disease, doctor name, and doctor ID fields */
CREATE TABLE patients_datasets(date DATE NOT NULL, pid varchar(45) NOT NULL, p_name VARCHAR(45) NOT NULL, age INT NOT NULL, weight INT NOT NULL, 
gender VARCHAR(45) NOT NULL, location VARCHAR(45) NOT NULL, phone_no INT NOT NULL, disease varchar(45) NOT NULL, doctor_name varchar(45) NOT NULL,
doctor_id INT NOT NULL, PRIMARY KEY(pid));
/* Write a query to insert values into the patients table */
INSERT INTO patients_datasets (date, pid, p_name, age, weight, gender, location, phone_no, disease, doctor_name, doctor_id) VALUES ('2019-06-16',
'AP2029','Suraj','62','71','Male','Pune','5462564','Cardiac','Mohan','21');
/* Write a query to display the total number of patients in the table */
SELECT COUNT(*) AS total_patients FROM patients_datasets;
/* Write a query to display the patient ID, patient name, gender, and disease of the oldest (age) patient  */
SELECT pid, p_name, gender, disease, age FROM patients_datasets WHERE age=(SELECT MAX(age) FROM patients_datasets);
/* Write a query to display patient id and patient name with the current date. */
SELECT pid, p_name, NOW() as CurrentDate FROM patients_datasets;
/*  Write a query to display the old patient name and new patient name in uppercase  */
SELECT UPPER(p_name) as old_patient_name FROM patients_datasets WHERE age>60;
SELECT UPPER(p_name) as new_patient_name FROM patients_datasets WHERE age<=60;
/* Write a query to display the patients' names along with the total number of characters in their name */
SELECT p_name, length(p_name) as lengthofpname FROM patients_datasets;
/* Write a query to display the gender of the patient as M or F along with the patient's name  */
SELECT p_name, MID(GENDER,1,1) as Gender from patients_datasets;
/* Write a query to combine the patient's name and doctor's name in a new column */
SELECT p_name, doctor_name, CONCAT(p_name, doctor_name) as patient_doctor_name FROM patients_datasets;
/*  Write a query to display the patients’ age along with the logarithmic value (base 10) of their age  */
SELECT p_name, age, LOG(age) as LOG_Age from patients_datasets;
/*  Write a query to extract the year for a given date and place it in a separate column  */
SELECT*, YEAR(date) as Yr FROM patients_datasets;
/*  Write a query to check the patient’s name and doctor’s name are similar and display NULL, else return the patient’s name */
SELECT NULLIF(p_name, doctor_name) FROM patients_datasets;
/* Write a query to check if a patient’s age is greater than 40 and display Yes if it is and No if it isn't  */
SELECT age, IF(age>40, 'Yes', 'No') AS Age_above_40 FROM patients_datasets;
/*  Write a query to display duplicate entries in the doctor name column  */
SELECT doctor_name, COUNT(*) as Occurences FROM patients_datasets GROUP BY doctor_name HAVING COUNT(*)>1;