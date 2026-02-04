-- phpMyAdmin SQL Dump
-- version 5.0.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 07, 2022 at 04:54 AM
-- Server version: 10.4.14-MariaDB
-- PHP Version: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `book_store_distributor`
--

-- --------------------------------------------------------

--
-- Table structure for table `customer_details`
--

CREATE TABLE `customer_details` (
  `customer_id` int(11) NOT NULL,
  `customer_name` varchar(100) NOT NULL,
  `customer_address` varchar(400) NOT NULL,
  `pincode` int(11) NOT NULL,
  `city` varchar(50) NOT NULL,
  `email_id` varchar(100) NOT NULL,
  `contact_no` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `customer_details`
--

INSERT INTO `customer_details` (`customer_id`, `customer_name`, `customer_address`, `pincode`, `city`, `email_id`, `contact_no`) VALUES
(1, 'Santosh k', 'Jayanagar 3rd cross', 586101, 'Bijapura', 'Santosh K', 6361736049),
(2, 'Amaruta N', 'Harijana 3rd cross karkala', 576111, 'Kundapura', 'namaruta08@gmail.com', 8270320979),
(3, 'Sameer Khan', 'Alandi 4th colony, Bhalki TQ ', 585402, 'Bidar', 'sameerk67@gmail.com', 9845672391),
(4, 'K A Prahlad', 'Panchavati Circle Kalidas road, vani vilas ', 570002, 'Mysuru', 'amrutanaragund0979@gmail.com', 9856000235),
(5, 'pratiksha c', 'Daneshwari Nagar Vidyagiri', 580001, 'Dharwad', 'pratikshaumarani123@gmail.com', 761938140),
(6, 'Santosh k', 'Bhaji market ', 591304, 'Athani', 'santoshkusbikala143@gmail.com', 8970403943),
(7, 'pratiksha c', 'Daneshwari nagar vidyagiri', 580001, 'Dharwad', 'pratti2000umarani@gmail.com', 7619381340),
(8, '', '', 0, '', '', 0),
(9, '', '', 0, '', '', 0);

-- --------------------------------------------------------

--
-- Table structure for table `customer_order`
--

CREATE TABLE `customer_order` (
  `cust_order_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `rate` int(11) NOT NULL,
  `order_status` varchar(50) NOT NULL,
  `order_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `customer_order`
--

INSERT INTO `customer_order` (`cust_order_id`, `customer_id`, `product_id`, `quantity`, `rate`, `order_status`, `order_date`) VALUES
(1, 6, 2, 2, 300, 'Dispatched', '2022-08-02'),
(2, 6, 7, 1, 19550, 'Dispatched', '2022-08-02'),
(4, 7, 1, 1, 54735, 'Processing', '2022-08-02'),
(5, 7, 4, 2, 150, 'Processing', '2022-08-03'),
(6, 7, 2, 2, 300, 'Pending', '2022-08-03'),
(7, 7, 1, 1, 54735, 'Pending', '2022-08-03');

-- --------------------------------------------------------

--
-- Table structure for table `customer_payments`
--

CREATE TABLE `customer_payments` (
  `cust_pay_id` int(11) NOT NULL,
  `cust_order_id` int(11) NOT NULL,
  `total_amount` int(11) NOT NULL,
  `status` varchar(20) NOT NULL,
  `date` date NOT NULL,
  `tranc_id` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `customer_payments`
--

INSERT INTO `customer_payments` (`cust_pay_id`, `cust_order_id`, `total_amount`, `status`, `date`, `tranc_id`) VALUES
(1, 1, 300, 'PAID', '2022-08-01', 'pay_K0OiyOq8IXYDBn'),
(2, 2, 19550, 'PAID', '2022-08-02', 'pay_K0OjwqXT6tHlwm'),
(3, 3, 495, 'PAID', '2022-08-02', 'pay_K0Ot0hy35oIWYC'),
(4, 5, 150, 'PAID', '2022-08-03', 'pay_K0n4p3wKAwmzp0'),
(5, 4, 54735, 'PAID', '2022-08-03', 'pay_K0n6BSnrSonjka');

-- --------------------------------------------------------

--
-- Table structure for table `delivery_installation`
--

CREATE TABLE `delivery_installation` (
  `delivery_installation_id` int(11) NOT NULL,
  `cust_order_id` int(11) NOT NULL,
  `delivery_description` varchar(400) NOT NULL,
  `delivery_status` varchar(50) NOT NULL,
  `delivery_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `delivery_installation`
--

INSERT INTO `delivery_installation` (`delivery_installation_id`, `cust_order_id`, `delivery_description`, `delivery_status`, `delivery_date`) VALUES
(1, 1, 'Mouth mirror\r\nseller: unique dental traders', 'Pending', '2022-08-17'),
(2, 2, 'Dental teeth whitening\r\nseller: unique dental traders', 'pending', '2022-08-27');

-- --------------------------------------------------------

--
-- Table structure for table `employee_details`
--

CREATE TABLE `employee_details` (
  `employee_id` int(11) NOT NULL,
  `employee_name` varchar(60) NOT NULL,
  `designation` varchar(100) NOT NULL,
  `date_of_birth` date NOT NULL,
  `gender` varchar(10) NOT NULL,
  `qualification` varchar(100) NOT NULL,
  `date_of_joining` date NOT NULL,
  `basic_salary` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `employee_details`
--

INSERT INTO `employee_details` (`employee_id`, `employee_name`, `designation`, `date_of_birth`, `gender`, `qualification`, `date_of_joining`, `basic_salary`) VALUES
(1, 'Sahana', 'employee', '1999-05-20', 'female', 'puc', '2022-06-08', 15000),
(2, 'vishnu K', 'employee', '1998-11-11', 'male', 'ITI', '2021-05-11', 20000),
(3, 'Rani L', 'employee', '1997-07-06', 'female', 'SSLC', '2000-06-23', 14000),
(4, 'Shantinath k', 'employee', '2001-05-06', 'male', '2nd PUC', '2017-07-20', 21000),
(5, 'Amar  N', 'employee', '1995-06-05', 'male', 'Diploma', '2017-07-02', 18000);

-- --------------------------------------------------------

--
-- Table structure for table `employee_salary_details`
--

CREATE TABLE `employee_salary_details` (
  `employee_salary_id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `da_ta` float NOT NULL,
  `pf` float NOT NULL,
  `year` year(4) NOT NULL,
  `month` varchar(20) NOT NULL,
  `given_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `employee_salary_details`
--

INSERT INTO `employee_salary_details` (`employee_salary_id`, `employee_id`, `da_ta`, `pf`, `year`, `month`, `given_date`) VALUES
(1, 1, 200, 200, 2022, 'July', '2022-07-14'),
(2, 2, 150, 400, 2022, 'May', '2022-06-05'),
(3, 3, 120, 200, 2022, 'August', '2022-08-18'),
(4, 4, 500, 300, 2022, 'May', '2022-06-04');

-- --------------------------------------------------------

--
-- Table structure for table `installation`
--

CREATE TABLE `installation` (
  `installation_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `installation_description` varchar(400) NOT NULL,
  `installation_charges` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `login`
--

CREATE TABLE `login` (
  `login_id` int(11) NOT NULL,
  `user_name` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL,
  `type` varchar(100) NOT NULL,
  `security_que` varchar(100) NOT NULL,
  `security_ans` varchar(100) NOT NULL,
  `status` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `login`
--

INSERT INTO `login` (`login_id`, `user_name`, `password`, `type`, `security_que`, `security_ans`, `status`) VALUES
(1, 'admin', '12356', 'admin', 'Enter Your Contact No', '6361736049', 'Active'),
(6, 'santoshkusbikala143@gmail.com', '083120', 'customer', 'Enter Your Contact No', '8970403943', 'Actie'),
(7, 'pratti2000umarani@gmail.com', '12345', 'customer', 'Enter Your Contact No', '7619381340', 'Actie'),
(8, '', '', 'customer', 'Enter Your Contact No', '', 'Actie'),
(9, '', '', 'customer', 'Enter Your Contact No', '', 'Actie');

-- --------------------------------------------------------

--
-- Table structure for table `product_catalog`
--

CREATE TABLE `product_catalog` (
  `product_id` int(11) NOT NULL,
  `product_name` varchar(100) NOT NULL,
  `product_description` varchar(400) NOT NULL,
  `product_rate` int(11) NOT NULL,
  `product_image` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `product_catalog`
--

INSERT INTO `product_catalog` (`product_id`, `product_name`, `product_description`, `product_rate`, `product_image`) VALUES
(1, ' Dental chair', ' 1)the length of the water pipe is about 1.5 mtrs\r\n2)the gross weight is about 37kgs\r\n3)surface material:artifical leather', 54735, 'dental chair.jpg'),
(2, 'Mouth Mirror', '1)to provide indirect vision\r\n2)To retract lips, cheeks, and tongue\r\ncharacteristics: Accurate image from flat surface mirrors, images magnified with  concave mirror', 300, 'mouth mirror.jpg'),
(3, ' Explorers', ' To examine teeth for decay, calculus, furcation, or canals and other anomalies\r\n1)Pointed tips: sharp, thin and flexible.\r\n2)it is shepherds ', 200, 'explorers.jpg'),
(4, 'Perioprobe', 'An instrument with incremental marks on the tip to measure the periodontal pockets\r\nCharacteristics: designed with different increments, e.g. 1mm, 3mm, PSR probe', 150, 'perioprobe.jpg'),
(5, 'Dental chair', 'programmable dental chair. unit fitted with Floor Mouth light with LED\r\nMonitor mounting arm\r\nAirotor points-2 Nos', 67000, 'dental chair (2).jpg'),
(6, ' Three Way Syrinde', ' 1)Highly harm-free aircraft grade alumimum\r\n2)Valve core style button operation\r\n3)Precise control of air\r\nSpecification\r\n1)left abd right button controls the water flow and air flow volume respectively \r\n2) Available nozzle is full autoclavable up to 134 AC/273 AF', 495, '1659153177248.jpg'),
(7, ' Dental Teeth Whitening Machine', ' 1)Universal rotation arm, movable base\r\n2)Touch screen power unit\r\n3)Blue light emitting\r\n4)8 led buld, more powerfull treatmeat Floor stand model\r\nSpecification: input:AC 100-240V\r\nPower: 40W\r\nWave length: 460-490nm\r\n', 19550, '1659153177242.jpg'),
(8, ' Dental Pneumatic Elevator', ' (1)Flush the outside under flowing water to remove surface dirt\r\n(2) Wipe with sterilized alcohol cotton balls\r\n(3) Select suitable tips according to the different tooth extraction parts, and will have five A1; A2; A3; A4; A5 models ', 19900, '1659153177237.jpeg'),
(9, ' Bonart Electrocautery Machine', ' 3 operating modes: cut, coag1, coag2\r\n(1) Maximum power output: 50w\r\n(2) Power supply :115VA+-5%\r\n(3) hand piece cable length: 180cm', 47999, '1659153177232.jpeg'),
(10, ' Dental Pulp Tester RD c Pluse', ' battery operated, standard 9 volt batteries extremly economical\r\nThe device turn off in three minute after operation\r\nSpecificatiom:\r\nInput: DC 9.0v\r\nCurrent: 90MA', 3050, '1659153177226.jpg'),
(11, ' Ulatrasurgery Unit', ' 1)Easy operation: Bone function, Root function, Clean function\r\n2)The handpiece insure better vision \r\n3) The function of bone is mainly used for dental surgery', 164830, '1659153177216.jpg'),
(12, ' Endoking Cordless Endomotor LED', ' 1) High brightness LED to provide better illumination during RCT\r\n2)Reliability with long-life LI-ion battery\r\n3)Wide torque & speed range make it adapt to various file systems such as FKG, XP-endo, and Shaper in the market', 7500, '1659155095915.jpg'),
(13, '  Dental Conservative kit ', '  a) Ergonomic design\r\n1) light in weight\r\n2) Esay to Grip\r\n3) Less stress on fingers\r\nb)Material-----made up of Stainless Steel helps in retaining their shape\r\nc) Tip--- sharp working ends\r\nd) Disinfection---Autoclavable\r\n', 2400, '1659155095909.jpeg'),
(14, ' API Dental MIcromotor complete set and parts', ' Max speed: 35000 rpm\r\nTorque: 2.9 Ncm\r\nCompact size\r\n45w\r\nIt is a clinical type micromotor', 1450, '1659155095903.jpg'),
(15, '  Head Wearing  Magnifier with light', '  1)multi power LED illuminated magnifier\r\n2) Free operation with two hands\r\n3) Main lens: 2x\r\n4) Multiplying power of lens: 1.5x, 2, 5x, 3 ,5x\r\n4) Interesting work such as carving, handcraft and sewing', 2500, 'ProductColor-1553359309.jpeg');

-- --------------------------------------------------------

--
-- Table structure for table `stock_details`
--

CREATE TABLE `stock_details` (
  `stock_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `stock` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `stock_details`
--

INSERT INTO `stock_details` (`stock_id`, `product_id`, `stock`) VALUES
(1, 1, '30'),
(2, 7, '50'),
(3, 11, '2'),
(4, 13, '75'),
(5, 3, '50'),
(6, 4, '60'),
(7, 9, '10'),
(8, 2, '40');

-- --------------------------------------------------------

--
-- Table structure for table `vendor_details`
--

CREATE TABLE `vendor_details` (
  `vendor_id` int(11) NOT NULL,
  `vendor_name` varchar(60) NOT NULL,
  `vendor_city` varchar(100) NOT NULL,
  `vendor_address` varchar(200) NOT NULL,
  `vendor_contact_no` bigint(20) NOT NULL,
  `email_id` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `vendor_details`
--

INSERT INTO `vendor_details` (`vendor_id`, `vendor_name`, `vendor_city`, `vendor_address`, `vendor_contact_no`, `email_id`) VALUES
(1, 'Aaman M', 'Kolkata', 'Tollygunge 3rd cross', 9045600023, 'Aamanm@gmail.com'),
(2, 'Aadil Shah', 'Mumbai', 'Bandra main road near kurla complex', 6547890035, 'shahaadil7@gmail.com'),
(3, 'V Adavik', 'Delhi', 'Rajendar nagar near SBI atm', 6300256780, 'advikdelhi345@gamil.com'),
(4, 'Aarushi', 'Bengaluru', 'Hebbala main road 4th cross', 9632574414, 'aarushij3@gmail.com'),
(5, 'James Fernandez', 'Mumbai', 'Kurla ,Netaji colony', 6362570035, 'fjames06@gamil.com');

-- --------------------------------------------------------

--
-- Table structure for table `vendor_payments`
--

CREATE TABLE `vendor_payments` (
  `vendor_payment_id` int(11) NOT NULL,
  `vendor_id` int(11) NOT NULL,
  `payment_no` int(11) NOT NULL,
  `amount` int(11) NOT NULL,
  `mode_of_payment` varchar(20) NOT NULL,
  `bank_name` varchar(100) NOT NULL,
  `cheque_dd_no` varchar(60) NOT NULL,
  `given_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `vendor_payments`
--

INSERT INTO `vendor_payments` (`vendor_payment_id`, `vendor_id`, `payment_no`, `amount`, `mode_of_payment`, `bank_name`, `cheque_dd_no`, `given_date`) VALUES
(1, 1, 1257, 550000, 'cheque', 'SBI ', '423018', '2022-07-20'),
(2, 2, 459624, 500000, 'cheque', 'CANARA', '478365', '2022-07-12'),
(3, 3, 456239, 50000, 'cheque', 'HDFC', '521364', '2022-07-14'),
(4, 4, 45230, 250000, 'Cheque', 'IDFC', '523605', '2022-06-09'),
(5, 5, 469021, 450000, 'cheque', 'SBI', '452300', '2022-07-01');

-- --------------------------------------------------------

--
-- Table structure for table `vendor_supply_details`
--

CREATE TABLE `vendor_supply_details` (
  `vendor_supply_id` int(11) NOT NULL,
  `vendor_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `purchase_rate` int(11) NOT NULL,
  `supply_date` date NOT NULL,
  `status` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `vendor_supply_details`
--

INSERT INTO `vendor_supply_details` (`vendor_supply_id`, `vendor_id`, `product_id`, `quantity`, `purchase_rate`, `supply_date`, `status`) VALUES
(3, 1, 1, 10, 54735, '2022-06-29', 'Supply'),
(4, 2, 11, 2, 154830, '2022-07-05', 'Supply'),
(5, 3, 13, 50, 2000, '2022-05-13', 'Supply'),
(6, 4, 3, 50, 150, '2022-07-01', 'Supply'),
(7, 5, 13, 25, 2100, '2022-07-04', 'Supply'),
(8, 1, 4, 60, 200, '2022-05-11', 'Supply'),
(9, 3, 9, 10, 16000, '2022-07-05', 'Supply'),
(10, 5, 2, 40, 220, '2022-07-09', 'Supply');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `customer_details`
--
ALTER TABLE `customer_details`
  ADD PRIMARY KEY (`customer_id`);

--
-- Indexes for table `customer_order`
--
ALTER TABLE `customer_order`
  ADD PRIMARY KEY (`cust_order_id`);

--
-- Indexes for table `customer_payments`
--
ALTER TABLE `customer_payments`
  ADD PRIMARY KEY (`cust_pay_id`);

--
-- Indexes for table `delivery_installation`
--
ALTER TABLE `delivery_installation`
  ADD PRIMARY KEY (`delivery_installation_id`);

--
-- Indexes for table `employee_details`
--
ALTER TABLE `employee_details`
  ADD PRIMARY KEY (`employee_id`);

--
-- Indexes for table `employee_salary_details`
--
ALTER TABLE `employee_salary_details`
  ADD PRIMARY KEY (`employee_salary_id`);

--
-- Indexes for table `installation`
--
ALTER TABLE `installation`
  ADD PRIMARY KEY (`installation_id`);

--
-- Indexes for table `login`
--
ALTER TABLE `login`
  ADD PRIMARY KEY (`login_id`);

--
-- Indexes for table `product_catalog`
--
ALTER TABLE `product_catalog`
  ADD PRIMARY KEY (`product_id`);

--
-- Indexes for table `stock_details`
--
ALTER TABLE `stock_details`
  ADD PRIMARY KEY (`stock_id`);

--
-- Indexes for table `vendor_details`
--
ALTER TABLE `vendor_details`
  ADD PRIMARY KEY (`vendor_id`);

--
-- Indexes for table `vendor_payments`
--
ALTER TABLE `vendor_payments`
  ADD PRIMARY KEY (`vendor_payment_id`);

--
-- Indexes for table `vendor_supply_details`
--
ALTER TABLE `vendor_supply_details`
  ADD PRIMARY KEY (`vendor_supply_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `customer_details`
--
ALTER TABLE `customer_details`
  MODIFY `customer_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `customer_order`
--
ALTER TABLE `customer_order`
  MODIFY `cust_order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `customer_payments`
--
ALTER TABLE `customer_payments`
  MODIFY `cust_pay_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `delivery_installation`
--
ALTER TABLE `delivery_installation`
  MODIFY `delivery_installation_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `employee_details`
--
ALTER TABLE `employee_details`
  MODIFY `employee_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `employee_salary_details`
--
ALTER TABLE `employee_salary_details`
  MODIFY `employee_salary_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `installation`
--
ALTER TABLE `installation`
  MODIFY `installation_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `login`
--
ALTER TABLE `login`
  MODIFY `login_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `product_catalog`
--
ALTER TABLE `product_catalog`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `stock_details`
--
ALTER TABLE `stock_details`
  MODIFY `stock_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `vendor_details`
--
ALTER TABLE `vendor_details`
  MODIFY `vendor_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `vendor_payments`
--
ALTER TABLE `vendor_payments`
  MODIFY `vendor_payment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `vendor_supply_details`
--
ALTER TABLE `vendor_supply_details`
  MODIFY `vendor_supply_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
