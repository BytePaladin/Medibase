-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 29, 2025 at 12:32 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `medibase`
--

-- --------------------------------------------------------

--
-- Table structure for table `diagnostic_report`
--

CREATE TABLE `diagnostic_report` (
  `D_Report_ID` int(10) NOT NULL,
  `Patient_ID` int(10) DEFAULT NULL,
  `Staff_ID` int(10) DEFAULT NULL,
  `Diagnosis_details` varchar(500) DEFAULT NULL,
  `Test_conducted` varchar(500) DEFAULT NULL,
  `Date_of_report` date DEFAULT NULL,
  `Doctor_Notes` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `diagnostic_report`
--

INSERT INTO `diagnostic_report` (`D_Report_ID`, `Patient_ID`, `Staff_ID`, `Diagnosis_details`, `Test_conducted`, `Date_of_report`, `Doctor_Notes`) VALUES
(501, 101, 201, 'Suspected heart murmur', 'Echocardiogram', '2025-04-10', 'Monitor for 6 months'),
(502, 102, 202, 'Migraine', 'MRI', '2025-04-11', 'Prescribe medication'),
(503, 103, 203, 'Fever', 'Blood test', '2025-04-12', 'Viral infection'),
(504, 104, 204, 'Fractured arm', 'X-Ray', '2025-04-13', 'Cast for 6 weeks'),
(505, 105, 205, 'Tumor suspicion', 'Biopsy', '2025-04-14', 'Awaiting results'),
(506, 106, 206, 'Skin rash', 'Allergy test', '2025-04-15', 'Avoid irritants'),
(507, 107, 207, 'Ear infection', 'Otoscopy', '2025-04-16', 'Antibiotics prescribed'),
(508, 108, 208, 'Kidney stones', 'Ultrasound', '2025-04-17', 'Hydration advised'),
(509, 109, 209, 'Pregnancy check', 'Ultrasound', '2025-04-18', 'Healthy pregnancy'),
(510, 110, 210, 'Lung infection', 'Chest X-Ray', '2025-04-19', 'Antibiotics needed'),
(511, 111, 203, 'Common cold', 'Throat swab', '2025-04-20', 'Rest and fluids'),
(512, 112, 201, 'Heart checkup', 'ECG', '2025-04-21', 'Normal rhythm'),
(513, 113, 208, 'Urinary infection', 'Urine test', '2025-04-22', 'Antibiotics prescribed'),
(514, 114, 205, 'Thyroid function test', 'Blood work', '2025-04-23', 'Adjust medication dosage ,take more water ,take more water'),
(515, 101, 201, 'Chest pain', 'ECG and Blood test', '2025-04-24', 'Monitor heart function'),
(516, 101, 202, 'High blood pressure', 'Blood pressure test', '2025-04-25', 'Start antihypertensive medication');

-- --------------------------------------------------------

--
-- Table structure for table `hospital_resource`
--

CREATE TABLE `hospital_resource` (
  `Resource_ID` int(10) NOT NULL,
  `Resource_Type` varchar(500) DEFAULT NULL,
  `Quantity_Available` varchar(500) DEFAULT NULL,
  `Location` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hospital_resource`
--

INSERT INTO `hospital_resource` (`Resource_ID`, `Resource_Type`, `Quantity_Available`, `Location`) VALUES
(301, 'MRI Machine', '2', 'Radiology Dept'),
(302, 'Syringes', '500', 'Pharmacy'),
(303, 'Ventilators', '10', 'ICU'),
(304, 'X-Ray Machine', '3', 'Radiology Dept'),
(305, 'Surgical Kits', '50', 'Operating Theater'),
(306, 'IV Fluids', '1000', 'Pharmacy'),
(307, 'Defibrillators', '5', 'Emergency Room'),
(308, 'Ultrasound Machine', '4', 'Radiology Dept'),
(309, 'Blood Pressure Monitors', '20', 'General Ward'),
(310, 'Gloves', '2000', 'Supply Room');

-- --------------------------------------------------------

--
-- Table structure for table `hospital_treatment`
--

CREATE TABLE `hospital_treatment` (
  `Treatment_ID` int(10) NOT NULL,
  `Resource_ID` int(10) DEFAULT NULL,
  `Patient_ID` int(10) DEFAULT NULL,
  `Staff_ID` int(10) DEFAULT NULL,
  `Type_of_Treatment` varchar(500) DEFAULT NULL,
  `Date_of_Treatment` date DEFAULT NULL,
  `Cost` int(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hospital_treatment`
--

INSERT INTO `hospital_treatment` (`Treatment_ID`, `Resource_ID`, `Patient_ID`, `Staff_ID`, `Type_of_Treatment`, `Date_of_Treatment`, `Cost`) VALUES
(701, 301, 101, 201, 'MRI Scan', '2025-04-10', 1500),
(702, 302, 102, 202, 'Injection', '2025-04-11', 50),
(703, 303, 103, 203, 'Ventilator Support', '2025-04-12', 5000),
(704, 304, 104, 204, 'X-Ray', '2025-04-13', 300),
(705, 305, 105, 205, 'Surgery', '2025-04-14', 10000),
(706, 306, 106, 206, 'IV Therapy', '2025-04-15', 200),
(707, 307, 107, 207, 'Defibrillation', '2025-04-16', 2000),
(708, 308, 108, 208, 'Ultrasound', '2025-04-17', 400),
(709, 309, 109, 209, 'BP Monitoring', '2025-04-18', 100),
(711, 302, 111, 203, 'Vaccination', '2025-04-20', 150),
(712, 301, 112, 201, 'Cardiac MRI', '2025-04-21', 1800),
(713, 306, 113, 208, 'IV Antibiotics', '2025-04-22', 350),
(714, 306, 114, 210, 'Blood draw and analysis', '2025-04-23', 250);

-- --------------------------------------------------------

--
-- Table structure for table `medical_history`
--

CREATE TABLE `medical_history` (
  `M_History_ID` int(10) NOT NULL,
  `Patient_ID` int(10) DEFAULT NULL,
  `Past_illnesses` varchar(500) DEFAULT NULL,
  `Previous_treatments` varchar(500) DEFAULT NULL,
  `Allergies` varchar(500) DEFAULT NULL,
  `Surgeries` varchar(500) DEFAULT NULL,
  `Past_D_reports` varchar(500) DEFAULT NULL,
  `Past_M_reports` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `medical_history`
--

INSERT INTO `medical_history` (`M_History_ID`, `Patient_ID`, `Past_illnesses`, `Previous_treatments`, `Allergies`, `Surgeries`, `Past_D_reports`, `Past_M_reports`) VALUES
(401, 101, 'Asthma', 'Inhaler therapy', 'Peanuts', 'Appendectomy', 'Normal', 'Normal'),
(402, 102, 'Hypertension', 'Medication', 'None', 'None', 'High BP', 'Stable'),
(403, 103, 'Diabetes', 'Insulin', 'Latex', 'None', 'High sugar', 'Controlled'),
(404, 104, 'Diabetes', 'None', 'Pollen', 'Tonsillectomy', 'Normal', 'Normal'),
(405, 105, 'Arthritis', 'Physiotherapy', 'None', 'Knee replacement', 'Joint pain', 'Improving'),
(406, 106, 'Migraine', 'Painkillers', 'Dust', 'None', 'Chronic', 'Stable'),
(407, 107, 'Heart disease', 'Stent placement', 'Shellfish', 'Bypass surgery', 'Critical', 'Monitored'),
(408, 108, 'Thyroid issue', 'Medication', 'None', 'None', 'Hypothyroid', 'Stable'),
(409, 109, 'Anemia', 'Iron supplements', 'Penicillin', 'None', 'Low hemoglobin', 'Improving'),
(410, 110, 'Eczema', 'Topical cream', 'None', 'None', 'Chronic', 'Stable'),
(411, 111, 'None', 'None', 'Dust mites', 'None', 'Normal', 'Normal'),
(412, 112, 'Asthma', 'Inhaler', 'Pollen', 'None', 'Mild condition', 'Stable'),
(413, 113, 'Hypertension', 'Beta blockers', 'None', 'Appendectomy', 'Controlled', 'Regular checkup needed'),
(414, 114, 'Thyroid disorder, Asthma, Asthma', 'Hormone therapy', 'Iodine, Pollen, Pollen', 'Gallbladder removal', 'Fluctuating levels', 'Regular monitoring needed');

-- --------------------------------------------------------

--
-- Table structure for table `medical_report`
--

CREATE TABLE `medical_report` (
  `M_Report_ID` int(10) NOT NULL,
  `Patient_ID` int(10) DEFAULT NULL,
  `Staff_ID` int(10) DEFAULT NULL,
  `Type_of_Report` varchar(500) DEFAULT NULL,
  `Date_of_Report` date DEFAULT NULL,
  `Doctors_Observation` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `medical_report`
--

INSERT INTO `medical_report` (`M_Report_ID`, `Patient_ID`, `Staff_ID`, `Type_of_Report`, `Date_of_Report`, `Doctors_Observation`) VALUES
(601, 101, 201, 'Cardiac Report', '2025-04-10', 'Stable condition'),
(602, 102, 202, 'Neurology Report', '2025-04-11', 'Improving'),
(603, 103, 203, 'Pediatric Report', '2025-04-12', 'Recovering'),
(604, 104, 204, 'Orthopedic Report', '2025-04-13', 'Healing well'),
(605, 105, 205, 'Oncology Report', '2025-04-14', 'Under observation'),
(606, 106, 206, 'Dermatology Report', '2025-04-15', 'Stable'),
(607, 107, 207, 'ENT Report', '2025-04-16', 'Improving'),
(608, 108, 208, 'Urology Report', '2025-04-17', 'Monitor closely'),
(609, 109, 209, 'Gynecology Report', '2025-04-18', 'Normal'),
(610, 110, 210, 'Radiology Report', '2025-04-19', 'Treatment ongoing'),
(611, 111, 203, 'Pediatric Report', '2025-04-20', 'Recovering well'),
(612, 112, 201, 'Cardiac Report', '2025-04-21', 'Normal findings'),
(613, 113, 208, 'Urology Report', '2025-04-22', 'Infection clearing'),
(614, 114, 205, 'Endocrinology Report', '2025-04-23', 'Medication adjustment successful'),
(615, 101, 201, 'X-Ray Report', '2025-04-24', 'Stable, but needs further monitoring'),
(616, 101, 202, 'Neurology Report', '2025-04-25', 'Blood pressure management advised'),
(617, 101, 204, 'Orthopedic Report', '2025-04-26', 'No bone issues, minor muscle strain'),
(618, 101, 203, 'Pediatric Report', '2025-04-27', 'No issues detected, general well-being'),
(619, 101, 202, 'Neurology Report', '2025-04-28', 'Blood pressure under control, no further complications');

-- --------------------------------------------------------

--
-- Table structure for table `medical_staff`
--

CREATE TABLE `medical_staff` (
  `Staff_ID` int(10) NOT NULL,
  `Name` varchar(100) DEFAULT NULL,
  `Specialization` varchar(100) DEFAULT NULL,
  `Phone_NO` varchar(15) DEFAULT NULL,
  `NID` int(10) DEFAULT NULL,
  `Department` varchar(50) DEFAULT NULL,
  `Shift_timing` time DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `medical_staff`
--

INSERT INTO `medical_staff` (`Staff_ID`, `Name`, `Specialization`, `Phone_NO`, `NID`, `Department`, `Shift_timing`) VALUES
(201, 'Dr. Shafiq', 'Cardiology', '5551234567', 789325123, 'Cardiology', '08:00:00'),
(202, 'Dr. Kalam', 'Neurology', '5559876543', 321963487, 'Neurology', '14:00:00'),
(203, 'Dr. Bahar', 'Pediatrics', '5554567890', 654642321, 'Pediatrics', '09:00:00'),
(204, 'Dr. Dinar', 'Orthopedics', '5551237890', 987634654, 'Orthopedics', '10:00:00'),
(205, 'Dr. Elma', 'Oncology', '5557894561', 123775489, 'Oncology', '12:00:00'),
(206, 'Dr. Faruk', 'Dermatology', '5553216547', 456326123, 'Dermatology', '15:00:00'),
(207, 'Dr. Galib', 'ENT', '5556549870', 787349456, 'ENT', '07:00:00'),
(208, 'Dr. Hakim', 'Urology', '5551472583', 258147837, 'Urology', '13:00:00'),
(209, 'Dr. Ivnat', 'Gynecology', '5553698521', 147542963, 'Gynecology', '11:00:00'),
(210, 'Dr. Jalil', 'Radiology', '5558529630', 963563852, 'Radiology', '16:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `patient`
--

CREATE TABLE `patient` (
  `Patient_ID` int(10) NOT NULL,
  `Name` varchar(50) DEFAULT NULL,
  `Age` int(5) DEFAULT NULL,
  `Phone_NO` varchar(15) DEFAULT NULL,
  `NID` int(10) DEFAULT NULL,
  `Address` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `patient`
--

INSERT INTO `patient` (`Patient_ID`, `Name`, `Age`, `Phone_NO`, `NID`, `Address`) VALUES
(101, 'Jashim', 35, '1234567890', 123456789, 'mirpur'),
(102, 'Jabbar', 28, '0987654321', 654321353, 'shantinogor'),
(103, 'Monirul', 45, '1112223333', 789123463, 'rampura'),
(104, 'Ema', 19, '4445556666', 456789745, 'dhanmondi'),
(105, 'kafi', 60, '7778889999', 321654845, 'bashudhara'),
(106, 'Srabon', 32, '3334445555', 987653564, 'mohakhali'),
(107, 'Rafiq', 50, '6667778888', 654987346, 'kuril'),
(108, 'Lina', 41, '9990001111', 147253468, 'tongi'),
(109, 'Jamir', 27, '2223334444', 852963568, 'abdullahpur'),
(110, 'Jamal', 47, '5432334444', 955963568, 'mirpur'),
(111, 'Sriti', 19, '6789334444', 982963568, 'abdullahpur'),
(112, 'Shahid', 25, '4443334444', 993963568, 'rampura'),
(113, 'Jisan', 42, '2223335656', 991963568, 'mirpur'),
(114, 'Mariya', 38, '1234567876', 959852568, 'mirpur');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `diagnostic_report`
--
ALTER TABLE `diagnostic_report`
  ADD PRIMARY KEY (`D_Report_ID`),
  ADD KEY `Patient_ID` (`Patient_ID`),
  ADD KEY `Staff_ID` (`Staff_ID`);

--
-- Indexes for table `hospital_resource`
--
ALTER TABLE `hospital_resource`
  ADD PRIMARY KEY (`Resource_ID`);

--
-- Indexes for table `hospital_treatment`
--
ALTER TABLE `hospital_treatment`
  ADD PRIMARY KEY (`Treatment_ID`),
  ADD KEY `Patient_ID` (`Patient_ID`),
  ADD KEY `Staff_ID` (`Staff_ID`),
  ADD KEY `Resource_ID` (`Resource_ID`);

--
-- Indexes for table `medical_history`
--
ALTER TABLE `medical_history`
  ADD PRIMARY KEY (`M_History_ID`),
  ADD KEY `Patient_ID` (`Patient_ID`);

--
-- Indexes for table `medical_report`
--
ALTER TABLE `medical_report`
  ADD PRIMARY KEY (`M_Report_ID`),
  ADD KEY `Patient_ID` (`Patient_ID`),
  ADD KEY `Staff_ID` (`Staff_ID`);

--
-- Indexes for table `medical_staff`
--
ALTER TABLE `medical_staff`
  ADD PRIMARY KEY (`Staff_ID`);

--
-- Indexes for table `patient`
--
ALTER TABLE `patient`
  ADD PRIMARY KEY (`Patient_ID`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `diagnostic_report`
--
ALTER TABLE `diagnostic_report`
  ADD CONSTRAINT `diagnostic_report_ibfk_1` FOREIGN KEY (`Patient_ID`) REFERENCES `patient` (`Patient_ID`),
  ADD CONSTRAINT `diagnostic_report_ibfk_2` FOREIGN KEY (`Staff_ID`) REFERENCES `medical_staff` (`Staff_ID`);

--
-- Constraints for table `hospital_treatment`
--
ALTER TABLE `hospital_treatment`
  ADD CONSTRAINT `hospital_treatment_ibfk_1` FOREIGN KEY (`Patient_ID`) REFERENCES `patient` (`Patient_ID`),
  ADD CONSTRAINT `hospital_treatment_ibfk_2` FOREIGN KEY (`Staff_ID`) REFERENCES `medical_staff` (`Staff_ID`),
  ADD CONSTRAINT `hospital_treatment_ibfk_3` FOREIGN KEY (`Resource_ID`) REFERENCES `hospital_resource` (`Resource_ID`);

--
-- Constraints for table `medical_history`
--
ALTER TABLE `medical_history`
  ADD CONSTRAINT `medical_history_ibfk_1` FOREIGN KEY (`Patient_ID`) REFERENCES `patient` (`Patient_ID`);

--
-- Constraints for table `medical_report`
--
ALTER TABLE `medical_report`
  ADD CONSTRAINT `medical_report_ibfk_1` FOREIGN KEY (`Patient_ID`) REFERENCES `patient` (`Patient_ID`),
  ADD CONSTRAINT `medical_report_ibfk_2` FOREIGN KEY (`Staff_ID`) REFERENCES `medical_staff` (`Staff_ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
