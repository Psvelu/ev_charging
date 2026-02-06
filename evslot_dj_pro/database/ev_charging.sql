
--
-- Database: `ev_charging`
--

-- --------------------------------------------------------

--
-- Table structure for table `ev_admin`
--

CREATE TABLE `ev_admin` (
  `username` varchar(20) NOT NULL,
  `password` varchar(20) NOT NULL,

  PRIMARY KEY (`uname`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `ev_admin`
--

INSERT INTO `ev_admin` (`username`, `password`) VALUES
('admin', 'admin@');


-- --------------------------------------------------------

--
-- Table structure for table `ev_register`
--

CREATE TABLE `ev_register` (
  `id` int(11) NOT NULL,
  `name` varchar(20) NOT NULL,
  `address` varchar(40) NOT NULL,
  `mobile` bigint(20) NOT NULL,
  `email` varchar(40) NOT NULL,
  `account` varchar(20) NOT NULL,
  `card` varchar(20) NOT NULL,
  `bank` varchar(20) NOT NULL,
  `amount` double NOT NULL DEFAULT 10000,
  `uname` varchar(20) NOT NULL,
  `passw` varchar(20) NOT NULL,
  `latitude` varchar(20) DEFAULT NULL,
  `longitude` varchar(20) DEFAULT NULL,

  PRIMARY KEY (`uname`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `ev_register`
--

INSERT INTO `ev_register` (`id`, `name`, `address`, `mobile`, `email`, `account`, `card`, `bank`, `amount`, `uname`, `passw`, `latitude`, `longitude`) VALUES
(1, 'manu', 'perambalur', 9384432004, 'manuvelu@gmail.com', '928347562637', '2846385926474768', 'Indian Bank', 10000, 'manuvelu', 'manuvelu@', '', ''),
(2, 'sachin', 'trichy', 9894442716, 'sachin234@gmail.com', '123434564567', '1234345645676789', 'SBI', 10000, 'sachin', 'sachin@', '', ''),
(3, 'Mohammed safaq', 'vellore', 9894442716 , 'Safaq94273@gmail.com', '928347562637', '2846385926474768', 'SBI', 10000, 'safaq', 'safaq@', '', '');


-- --------------------------------------------------------


--
-- Table structure for table `ev_station`
--

CREATE TABLE `ev_station` (
  `id` int(11) NOT NULL,
  `name` varchar(20) NOT NULL,
  `stype` varchar(20) NOT NULL,
  `numcharger` int(11) NOT NULL DEFAULT 0,
  `area` varchar(30) NOT NULL,
  `city` varchar(30) NOT NULL,
  `lat` varchar(20) NOT NULL,
  `lon` varchar(20) NOT NULL,
  `uname` varchar(20) NOT NULL,
  `passw` varchar(20) NOT NULL,
  `status` int(11) NOT NULL DEFAULT 0,
  `landmark` varchar(30) NOT NULL,
  `mobile` bigint(20) NOT NULL,
  `email` varchar(40) NOT NULL,
  `distance` double NOT NULL DEFAULT 0.0,
  `is_active` TINYINT(1) NOT NULL DEFAULT 0,
  `last_seen` DATETIME NULL,

  PRIMARY KEY (`uname`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `ev_station`
--

INSERT INTO `ev_station` (id, name, stype, numcharger, area, city, lat, lon, uname, passw, status, landmark, mobile, email, distance, is_active, last_seen) VALUES
(1, 'Auto_LPG', 'Private', 6, 'NH 38', 'Perambalur', '11.201109', '78.878258', 'Auto_LPG_ST', 'Auto_LPG@', 1, 'near Sri Ramakrishna College', 6398765432, 'autolpgstation@gmail.com', 0, 0, NULL),
(2, 'Zeon', 'Private', 8, 'NH 38', 'Perambalur', '11.206906', '78.881544', 'Zeon_ST', 'Zeon@', 1, 'Near Aswins Veg Restaurant', 9876543210, 'zeonstation@gmail.com', 0, 0, '2026-01-29 11:12:06.248657'),
(3, 'HPCL', 'Private', 7, 'NH 38, Irungalur', 'TRICHY', '10.95453', '78.75907', 'HPCL_ST', 'HPCL@', 1, 'Chennai to Trichy HW', 9608754321, 'hpclhpcl3452@gmail.com', 0, 0, NULL);


-- --------------------------------------------------------

--
-- Table structure for table `ev_booking`
--

CREATE TABLE `ev_booking` (
  `id` int(11) NOT NULL,
  `uname` varchar(20) NOT NULL,
  `station` varchar(30) NOT NULL,
  `carno` varchar(20) NOT NULL,
  `reserve` varchar(20) NOT NULL,
  `slot` int(11) NOT NULL,
  `cimage` varchar(20) NOT NULL,
  `mins` int(11) NOT NULL DEFAULT 0,
  `plan` int(11) NOT NULL DEFAULT 0,
  `amount` DECIMAL(8,2) NOT NULL DEFAULT 0.00,
  `rtime` varchar(20) NOT NULL,
  `etime` varchar(20) NOT NULL,
  `rdate` varchar(15) NOT NULL,
  `edate` varchar(15) NOT NULL,
  `otp` varchar(10) NOT NULL,
  `charge` double NOT NULL DEFAULT 0,
  `status` int(11) NOT NULL DEFAULT 0,
  `btime1` varchar(20) NOT NULL,
  `btime2` varchar(20) NOT NULL,
  `chargetime` int(11) NOT NULL DEFAULT 0,
  `chargemin` int(11) NOT NULL DEFAULT 0,
  `chargesec` int(11) NOT NULL DEFAULT 0,
  `chargest` int(11) NOT NULL DEFAULT 0,
  `paymode` varchar(20) NOT NULL,
  `payst` int(11) NOT NULL DEFAULT 0,
  `alertst` int(11) NOT NULL DEFAULT 0,
  `duration_seconds` int(11) NOT NULL DEFAULT 0,
  `end_time` DATETIME NULL,
  `smsst` int(11) NOT NULL DEFAULT 0,

  PRIMARY KEY (`id`),

  CONSTRAINT `fk_booking_user`
    FOREIGN KEY (`uname`) REFERENCES `ev_register`(`uname`)
    ON DELETE CASCADE,

  CONSTRAINT `fk_booking_station`
    FOREIGN KEY (`station`) REFERENCES `ev_station`(`uname`)
    ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `ev_booking`
--

INSERT INTO `ev_booking` (id, uname, station, carno, reserve, slot, cimage, mins, plan, amount, rtime, etime, rdate, edate, otp, charge, status, btime1, btime2, chargetime, chargemin, chargesec, chargest, paymode, payst, alertst, duration_seconds, end_time, smsst) VALUES
(1, 'manuvelu', 'Zeon_ST', 'TN 45 ZS 0418', '1', '3', 'evch.jpg', '5', '3', '300', '16:05', '16:10', '2026-01-22', '2026-01-22', '', '0', '3', '16:05', '16:10', NULL, '5', '0', '3', 'Cash', '1', '0', '300', '2026-01-22 10:38:30', '0'),
(2, 'sachin', 'Auto_LPG_ST', 'TN 65 AX 9978', '1', '2', 'evch.jpg', '5', '3', '300', '18:10', '18:15', '2026-01-21', '2026-01-21', '', '0', '1', '18:10', '18:15', '0000-00-00 00:00:00', '5', '0', '1', '', '0', '0', '0', NULL, '0');

