
CREATE TABLE Patient(
  patient_id INT PRIMARY KEY,
  name VARCHAR(50),
  age INT,
  gender VARCHAR(10),
  phone VARCHAR(15)
);

CREATE TABLE Doctor(
  doctor_id INT PRIMARY KEY,
  name VARCHAR(50),
  specialization VARCHAR(50),
  phone VARCHAR(15)
);

CREATE TABLE Appointment(
  appointment_id INT PRIMARY KEY,
  patient_id INT,
  doctor_id INT,
  appointment_date DATE,
  FOREIGN KEY(patient_id) REFERENCES Patient(patient_id),
  FOREIGN KEY(doctor_id) REFERENCES Doctor(doctor_id)
);

CREATE TABLE Treatment(
  treatment_id INT PRIMARY KEY,
  appointment_id INT,
  diagnosis VARCHAR(100),
  medicines VARCHAR(100),
  FOREIGN KEY(appointment_id) REFERENCES Appointment(appointment_id)
);

CREATE TABLE Bill(
  bill_id INT PRIMARY KEY,
  patient_id INT,
  amount DECIMAL(10,2),
  payment_date DATE,
  FOREIGN KEY(patient_id) REFERENCES Patient(patient_id)
);


INSERT INTO Patient VALUES
(1,'Ram Thapa',30,'Male','9800000001'),
(2,'Sita Rai',25,'Female','9800000002');

INSERT INTO Doctor VALUES
(1,'Dr Sharma','Cardiologist','9811111111'),
(2,'Dr Karki','Neurologist','9811111112');

INSERT INTO Appointment VALUES
(1,1,1,'2026-03-01'),
(2,2,2,'2026-03-02');

INSERT INTO Treatment VALUES
(1,1,'Heart Issue','Medicine A'),
(2,2,'Migraine','Medicine B');

INSERT INTO Bill VALUES
(1,1,5000,'2026-03-01'),
(2,2,3000,'2026-03-02');


--  JOIN Query
SELECT p.name, d.name AS doctor, a.appointment_date
FROM Patient p
INNER JOIN Appointment a ON p.patient_id = a.patient_id
INNER JOIN Doctor d ON a.doctor_id = d.doctor_id;
--  Aggregate Query
SELECT patient_id, SUM(amount) AS total_bill
FROM Bill
GROUP BY patient_id;
--  Subquery
SELECT name
FROM Patient
WHERE patient_id IN
(SELECT patient_id FROM Bill WHERE amount > 4000);
-- View
CREATE VIEW PatientBills AS
SELECT p.name, b.amount, b.payment_date
FROM Patient p
JOIN Bill b ON p.patient_id = b.patient_id;
--   transaction
START TRANSACTION;
INSERT INTO Bill VALUES (3,1,2000,'2026-03-03');
COMMIT;
