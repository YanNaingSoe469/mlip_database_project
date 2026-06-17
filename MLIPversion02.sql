-- MySQL dump 10.13  Distrib 8.0.31, for Win64 (x86_64)
--
-- Host: localhost    Database: newmlip
-- ------------------------------------------------------
-- Server version	8.0.31

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `born`
--

DROP TABLE IF EXISTS `born`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `born` (
  `name` varchar(30) NOT NULL,
  `father` varchar(30) NOT NULL,
  `day` int DEFAULT NULL,
  `month` varchar(10) DEFAULT NULL,
  `year` int DEFAULT NULL,
  `location` varchar(8) DEFAULT NULL,
  PRIMARY KEY (`name`,`father`),
  KEY `father` (`father`),
  CONSTRAINT `born_ibfk_1` FOREIGN KEY (`father`) REFERENCES `people` (`name`),
  CONSTRAINT `born_chk_1` CHECK ((`month` in (_utf8mb4'January',_utf8mb4'February',_utf8mb4'March',_utf8mb4'April',_utf8mb4'May',_utf8mb4'June',_utf8mb4'July',_utf8mb4'August',_utf8mb4'September',_utf8mb4'October',_utf8mb4'November',_utf8mb4'December'))),
  CONSTRAINT `born_chk_2` CHECK ((`location` in (_utf8mb4'home',_utf8mb4'hospital',_utf8mb4'other')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `born`
--

LOCK TABLES `born` WRITE;
/*!40000 ALTER TABLE `born` DISABLE KEYS */;
/*!40000 ALTER TABLE `born` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `death`
--

DROP TABLE IF EXISTS `death`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `death` (
  `name` varchar(30) NOT NULL,
  `father` varchar(30) NOT NULL,
  `day` int DEFAULT NULL,
  `month` varchar(10) DEFAULT NULL,
  `year` int DEFAULT NULL,
  `cause` varchar(8) DEFAULT NULL,
  PRIMARY KEY (`name`,`father`),
  CONSTRAINT `death_ibfk_1` FOREIGN KEY (`name`, `father`) REFERENCES `people` (`name`, `father`),
  CONSTRAINT `death_ibfk_2` FOREIGN KEY (`name`, `father`) REFERENCES `people` (`name`, `father`) ON DELETE CASCADE,
  CONSTRAINT `death_chk_1` CHECK ((`month` in (_utf8mb4'January',_utf8mb4'February',_utf8mb4'March',_utf8mb4'April',_utf8mb4'May',_utf8mb4'June',_utf8mb4'July',_utf8mb4'August',_utf8mb4'September',_utf8mb4'October',_utf8mb4'November',_utf8mb4'December'))),
  CONSTRAINT `death_chk_2` CHECK ((`cause` in (_utf8mb4'accident',_utf8mb4'aging',_utf8mb4'disease',_utf8mb4'other')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `death`
--

LOCK TABLES `death` WRITE;
/*!40000 ALTER TABLE `death` DISABLE KEYS */;
INSERT INTO `death` VALUES ('U Example','U F example',2,'February',2023,'other');
/*!40000 ALTER TABLE `death` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `family`
--

DROP TABLE IF EXISTS `family`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `family` (
  `ID` int NOT NULL,
  `leader` varchar(30) NOT NULL,
  `count` int NOT NULL,
  PRIMARY KEY (`ID`),
  KEY `leader` (`leader`),
  CONSTRAINT `family_ibfk_1` FOREIGN KEY (`leader`) REFERENCES `people` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `family`
--

LOCK TABLES `family` WRITE;
/*!40000 ALTER TABLE `family` DISABLE KEYS */;
INSERT INTO `family` VALUES (1001,'U Myint',5),(1002,'U Bo Bo',5),(1003,'U Myo',5),(1004,'U Ko Ko Oo',5),(1005,'U Win',4),(1006,'U Salai Htoo',5),(2001,'U Myo Thu',2),(2002,'U Myo Myat',2),(2003,'U Sharky',2),(2004,'U Ye Htut',2);
/*!40000 ALTER TABLE `family` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `family_member`
--

DROP TABLE IF EXISTS `family_member`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `family_member` (
  `name` varchar(30) NOT NULL,
  `father` varchar(30) NOT NULL,
  `ID` int NOT NULL,
  PRIMARY KEY (`name`,`father`),
  KEY `ID` (`ID`),
  CONSTRAINT `family_member_ibfk_1` FOREIGN KEY (`name`, `father`) REFERENCES `people` (`name`, `father`),
  CONSTRAINT `family_member_ibfk_2` FOREIGN KEY (`ID`) REFERENCES `family` (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `family_member`
--

LOCK TABLES `family_member` WRITE;
/*!40000 ALTER TABLE `family_member` DISABLE KEYS */;
INSERT INTO `family_member` VALUES ('Daw Soe','U Thi Han',1001),('Ma Nway','U Myint',1001),('Mg Htun','U Myint',1001),('Mg Kan','U Myint',1001),('U  Myint','U Thein',1001),('Daw Honey','U Han',1002),('Ma Nan','U Bo Bo',1002),('Mg Ba','U Bo Bo',1002),('Mg Sai','U Bo Bo',1002),('U Bo Bo','U Bo Gyi',1002),('Daw Mon','U Than Aung',1003),('Ma Khin Khin Myo','U Myo',1003),('Mg Aung Myo','U Myo',1003),('Mg Thura Myo','U Myo',1003),('U Myo','U San Thein',1003),('Daw Thae Pwint','U Kan Thi',1004),('Mg Aung Kaung Myat','U Ko Ko Oo',1004),('Mg Khant Si Hein','U Ko Ko Oo',1004),('Mg Myat Min','U Ko Ko Oo',1004),('U Ko Ko Oo','U Thin Shwe',1004),('Daw Moe','U San',1005),('Ma Eint Chit','U Win',1005),('Ma Thoon Thoon','U Win',1005),('U Win','U Tin Htun',1005),('Daw Naw Lynn','U Mann Lu Thike',1006),('Ma Mai Sabel Tun','U Salai Htoo',1006),('Ma Saw Mai Mai','U Salai Htoo',1006),('Mg Salai Zayar Phyo','U Salai Htoo',1006),('U Salai Htoo','U Salai Tin Myo',1006),('Daw Khin Kyi','U Khin',2001),('U Myo Thu','U Myo',2001),('Daw Win War','U Maung Oo',2002),('U Myo Myat','U Htun Thein',2002),('Daw Marlar','U Thant',2003),('U Sharky','U Toe',2003),('Daw Yoon','U Ye',2004),('U Ye Htut','U Htut',2004);
/*!40000 ALTER TABLE `family_member` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nic`
--

DROP TABLE IF EXISTS `nic`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nic` (
  `reg_no` int NOT NULL,
  `town` varchar(10) NOT NULL,
  `type` char(1) NOT NULL,
  `id` varchar(6) NOT NULL,
  `proposal_id` int DEFAULT NULL,
  `sig_feature` varchar(50) DEFAULT NULL,
  `height` int DEFAULT NULL,
  `day` int DEFAULT NULL,
  `month` varchar(10) DEFAULT NULL,
  `year` int DEFAULT NULL,
  PRIMARY KEY (`reg_no`,`town`,`type`,`id`),
  KEY `proposal_id` (`proposal_id`),
  CONSTRAINT `nic_ibfk_1` FOREIGN KEY (`proposal_id`) REFERENCES `nic_proposal` (`ID`),
  CONSTRAINT `nic_chk_1` CHECK ((`type` in (_utf8mb4'N',_utf8mb4'A',_utf8mb4'F'))),
  CONSTRAINT `nic_chk_2` CHECK ((`month` in (_utf8mb4'January',_utf8mb4'February',_utf8mb4'March',_utf8mb4'April',_utf8mb4'May',_utf8mb4'June',_utf8mb4'July',_utf8mb4'August',_utf8mb4'September',_utf8mb4'October',_utf8mb4'November',_utf8mb4'December')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nic`
--

LOCK TABLES `nic` WRITE;
/*!40000 ALTER TABLE `nic` DISABLE KEYS */;
INSERT INTO `nic` VALUES (12,'ya pa tha','N','176543',102,'mole on forehead',169,2,'March',2023),(12,'ya pa tha','N','333452',101,'mole on right cheek',167,3,'March',2023),(12,'ya pa tha','N','757011',103,'mole on neck',176,3,'March',2023);
/*!40000 ALTER TABLE `nic` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nic_proposal`
--

DROP TABLE IF EXISTS `nic_proposal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nic_proposal` (
  `ID` int NOT NULL,
  `name` varchar(30) NOT NULL,
  `father` varchar(30) NOT NULL,
  `mother` varchar(30) DEFAULT NULL,
  `type` char(1) DEFAULT NULL,
  `b_day` int DEFAULT NULL,
  `b_month` varchar(10) DEFAULT NULL,
  `b_year` int DEFAULT NULL,
  `race` varchar(10) DEFAULT NULL,
  `religion` varchar(10) DEFAULT NULL,
  `blood_type` varchar(2) DEFAULT NULL,
  `job` varchar(10) DEFAULT NULL,
  `num` int DEFAULT NULL,
  `street` varchar(30) DEFAULT NULL,
  `officer_id` int DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `name` (`name`,`father`,`mother`,`b_day`,`b_month`,`b_year`,`num`,`street`),
  KEY `nic_ibfk_1` (`name`,`father`,`b_day`,`b_month`,`b_year`,`race`,`blood_type`,`job`),
  KEY `officer_id` (`officer_id`),
  CONSTRAINT `nic_proposal_ibfk_1` FOREIGN KEY (`name`, `father`, `mother`, `b_day`, `b_month`, `b_year`, `num`, `street`) REFERENCES `people` (`name`, `father`, `mother`, `b_day`, `b_month`, `b_year`, `num`, `street`),
  CONSTRAINT `nic_proposal_ibfk_2` FOREIGN KEY (`officer_id`) REFERENCES `officer` (`ID`),
  CONSTRAINT `nic_proposal_chk_1` CHECK ((`type` in (_utf8mb4'N',_utf8mb4'A',_utf8mb4'F'))),
  CONSTRAINT `nic_proposal_chk_2` CHECK ((`b_month` in (_utf8mb4'January',_utf8mb4'February',_utf8mb4'March',_utf8mb4'April',_utf8mb4'May',_utf8mb4'June',_utf8mb4'July',_utf8mb4'August',_utf8mb4'September',_utf8mb4'October',_utf8mb4'November',_utf8mb4'December'))),
  CONSTRAINT `nic_proposal_chk_3` CHECK ((`religion` in (_utf8mb4'Buddhist',_utf8mb4'Christian',_utf8mb4'Muslim',_utf8mb4'Hindu',_utf8mb4'Other'))),
  CONSTRAINT `nic_proposal_chk_4` CHECK ((`blood_type` in (_utf8mb4'A',_utf8mb4'B',_utf8mb4'AB',_utf8mb4'O')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nic_proposal`
--

LOCK TABLES `nic_proposal` WRITE;
/*!40000 ALTER TABLE `nic_proposal` DISABLE KEYS */;
INSERT INTO `nic_proposal` VALUES (101,'Ma Khin Khin Myo','U Myo','Daw Mon','N',25,'June',2005,'Bama','Buddhist','A','student',55,'Twantay',84164),(102,'Mg Aung Kaung Myat','U Ko Ko Oo','Daw Thae Pwint','N',4,'December',2005,'Mon','Buddhist','AB','student',54,'Thakhin Mya',545458),(103,'Mg Aung Myo','U Myo','Daw Mon','N',25,'June',2005,'Bama','Buddhist','A','student',55,'Twantay',84164);
/*!40000 ALTER TABLE `nic_proposal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nic_renewal`
--

DROP TABLE IF EXISTS `nic_renewal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nic_renewal` (
  `issue_id` int NOT NULL,
  `reg_no` int DEFAULT NULL,
  `town` varchar(10) DEFAULT NULL,
  `type` char(1) DEFAULT NULL,
  `id` varchar(6) DEFAULT NULL,
  `issue_type` varchar(6) DEFAULT NULL,
  PRIMARY KEY (`issue_id`),
  KEY `reg_no` (`reg_no`,`town`,`type`,`id`),
  CONSTRAINT `nic_renewal_ibfk_1` FOREIGN KEY (`reg_no`, `town`, `type`, `id`) REFERENCES `nic` (`reg_no`, `town`, `type`, `id`),
  CONSTRAINT `nic_renewal_chk_1` CHECK ((`type` in (_utf8mb4'N',_utf8mb4'A',_utf8mb4'F'))),
  CONSTRAINT `nic_renewal_chk_2` CHECK ((`issue_type` in (_utf8mb4'lost',_utf8mb4'damage',_utf8mb4'modify')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nic_renewal`
--

LOCK TABLES `nic_renewal` WRITE;
/*!40000 ALTER TABLE `nic_renewal` DISABLE KEYS */;
/*!40000 ALTER TABLE `nic_renewal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `officer`
--

DROP TABLE IF EXISTS `officer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `officer` (
  `ID` int NOT NULL,
  `name` varchar(30) DEFAULT NULL,
  `position` varchar(11) DEFAULT NULL,
  `salary` int DEFAULT NULL,
  PRIMARY KEY (`ID`),
  CONSTRAINT `officer_chk_1` CHECK ((`position` in (_utf8mb4'clerk',_utf8mb4'coordinator',_utf8mb4'director',_utf8mb4'general')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `officer`
--

LOCK TABLES `officer` WRITE;
/*!40000 ALTER TABLE `officer` DISABLE KEYS */;
INSERT INTO `officer` VALUES (23565,'Kyaw Pyae Sone','general',120000),(25481,'Kaung Pyae Kyaw','general',80000),(28345,'Hsu Hsu','coordinator',180000),(54231,'Than Shwe','director',220000),(54548,'Tun Aung','clerk',150000),(61275,'Khant Zay','clerk',150000),(78152,'Twe Tar','clerk',150000),(84164,'Nwe Ni','clerk',150000),(216575,'Ni Hla','coordinator',180000);
/*!40000 ALTER TABLE `officer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `people`
--

DROP TABLE IF EXISTS `people`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `people` (
  `name` varchar(30) NOT NULL,
  `father` varchar(30) NOT NULL,
  `mother` varchar(30) DEFAULT NULL,
  `reg_no` int DEFAULT NULL,
  `town` varchar(10) DEFAULT NULL,
  `type` char(1) DEFAULT NULL,
  `id` varchar(6) DEFAULT NULL,
  `street` varchar(30) DEFAULT NULL,
  `num` int DEFAULT NULL,
  `b_day` int DEFAULT NULL,
  `b_month` varchar(10) DEFAULT NULL,
  `b_year` int DEFAULT NULL,
  `residency` varchar(5) DEFAULT NULL,
  PRIMARY KEY (`name`,`father`),
  KEY `nic_proposal_ibfk_1` (`name`,`father`,`mother`,`b_day`,`b_month`,`b_year`,`num`,`street`),
  CONSTRAINT `people_chk_1` CHECK ((`type` in (_utf8mb4'N',_utf8mb4'A',_utf8mb4'F'))),
  CONSTRAINT `people_chk_2` CHECK ((`b_month` in (_utf8mb4'January',_utf8mb4'February',_utf8mb4'March',_utf8mb4'April',_utf8mb4'May',_utf8mb4'June',_utf8mb4'July',_utf8mb4'August',_utf8mb4'September',_utf8mb4'October',_utf8mb4'November',_utf8mb4'December'))),
  CONSTRAINT `people_chk_3` CHECK ((`residency` in (_utf8mb4'local',_utf8mb4'guest')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `people`
--

LOCK TABLES `people` WRITE;
/*!40000 ALTER TABLE `people` DISABLE KEYS */;
INSERT INTO `people` VALUES ('Daw Honey','U Han','Daw Ni',13,'ka kha na','N','123343','Hninsi',2,27,'October',1980,'local'),('Daw Khin Kyi','U Khin','Daw Kyi',12,'la tha ya','N','112244','Zizawa',65,21,'March',1988,'local'),('Daw Marlar','U Thant','Daw Kyuu',4,'ma ta na','N','187645','Industrial',18,18,'November',1990,'local'),('Daw Moe','U San','Daw Ei',3,'tha ta na','N','190558','Shwe Taung',88,10,'January',1980,'local'),('Daw Mon','U Than Aung','Daw Myint',10,'ma da na','N','339214','Twantay',55,31,'March',1988,'local'),('Daw Naw Lynn','U Mann Lu Thike','Daw Nan Naw Pwar',12,'ea sa na','N','014357','Chintwin',90,27,'June',1970,'local'),('Daw Soe','U Thi Han','Daw Yoe',12,'ma ga da','N','678962','Padauk',1,16,'May',1977,'local'),('Daw Thae Pwint','U Kan Thi','Daw Khin Win',10,'ma la ma','N','234353','Thakhin Mya',54,12,'July',1977,'local'),('Daw Win War','U Maung Oo','Daw Htoon',11,'sa da na','N','876450','Bo Htoo',49,13,'January',1984,'local'),('Daw Yoon','U Ye','Daw Pyone',10,'ya ma na','N','532861','Padonma',45,23,'September',2004,'local'),('Daw Yoon Lae','U Aung San','Daw Lae Cho',7,'pa kha na','N','129874','Thazin',34,29,'July',2000,'guest'),('Ma Eint Chit','U Win','Daw Moe',NULL,NULL,NULL,NULL,'Shwe Taung',88,16,'November',2018,'local'),('Ma Khin Khin Myo','U Myo','Daw Mon',12,'ya pa tha','N','333452','Twantay',55,25,'June',2005,'local'),('Ma Khin Kyi','U Kyi Soe','Daw Khin',12,'ta da ga','N','224488','Shweyon',23,22,'April',1999,'guest'),('Ma Mai Sabel Tun','U Salai Htoo','Daw Naw Lynn',4,'ha kha na ','N','045573','Chintwin',90,7,'September',2000,'local'),('Ma Nan','U Bo Bo','Daw Honey',13,'ka kha na','N','123422','Hninsi',2,23,'March',2004,'local'),('Ma Nway','U Myint ','Daw Soe',12,'ma ga da ','N','123432','Padauk',1,2,'May',2001,'local'),('Ma Saw Mai Mai','U Salai Htoo','Daw Naw Lynn',4,'ha kha na','N','021135','Chintwin',90,20,'May',1993,'local'),('Ma Thoon Thoon','U Win ','Daw Moe',NULL,NULL,NULL,NULL,'Shwe Taung',88,13,'May',2015,'local'),('Mg Aung Kaung Myat','U Ko Ko Oo','Daw Thae Pwint',12,'ya pa tha','N','176543','Thakkhin Mya',54,4,'December',2005,'local'),('Mg Aung Myo','U Myo','Daw Mon',12,'ya pa tha','N','757011','Twantay',55,25,'June',2005,'local'),('Mg Ba','U Bo Bo','Daw Honey',13,'ka kha na','N','118762','Hninsi',2,7,'July',1999,'local'),('Mg Htun','U Myint','Daw Soe',12,'ma ga da','N','123412','Padauk',1,5,'April',2004,'local'),('Mg Kan','U Myint','Daw Soe',12,'ma ga da','N','123442','Padauk',1,1,'June',1999,'local'),('Mg Khant Si Hein','U Ko Ko Oo','Daw Thae Pwint',10,'ma la ma','N','132504','Thakhin Mya',54,23,'November',2002,'local'),('Mg Myat Min','U Ko Ko Oo','Daw Thae Pwint',10,'ma la ma','N','120426','Thakhin Mya',54,3,'August',1999,'local'),('Mg Nay Myo','U Nay San','Daw May Nu',13,'ka kha na','N','123321','Nguwa',78,21,'March',2000,'guest'),('Mg Sai','U Bo Bo','Daw Honey',13,'ka kha na','N','114362','Hninsi',2,24,'June',2002,'local'),('Mg Sai','U Myat','Daw Lwin',14,'pa tha na','N','153958','Bogyoke',33,5,'June',1999,'guest'),('Mg Salai Zayar Phyo','U Salai Htoo','Daw Naw Lynn',4,'ha kha na','N','034457','Chintwin',90,15,'December',1998,'local'),('Mg Thura Myo','U Myo','Daw Mon',10,'ma da na','N','967045','Twantay',55,12,'October',2003,'local'),('U Bo Bo','U Bo Gyi','Daw Bo Ma',13,'ka kha na','N','113452','Hninsi',2,12,'October',1980,'local'),('U Ko Ko Oo','U Thin Shwe','Daw Hla Win',11,'sa da na','N','234540','Thakhin Mya',54,3,'February',1975,'local'),('U Myint','U Thein ','Daw Kyi Myint',12,'ma ga da','N','332212','Padauk',1,22,'June',1978,'local'),('U Myo','U Joseph','Daw Thwe',6,'ma ma na','N','201989','Pattamya',30,28,'January',1992,'guest'),('U Myo','U San Thein','Daw Kyin',10,'ma da na','N','252043','Twantay',55,21,'August',1990,'local'),('U Myo Myat','U Htun Thein','Daw Myat Pwint',11,'sa da na ','N','231777','Bo Htoo',49,23,'March',1982,'local'),('U Myo Thu','U Myo','Daw Thida',12,'la tha ya','N','122211','Zizawa',65,20,'February',1980,'local'),('U Salai Htoo','U Salai Tin Myo','Daw Esther',4,'ha kha na ','N','011436','Chintwin',90,30,'August',1973,'local'),('U Sharky','U Toe','Daw Aye',4,'ma ta na','N','100201','Industrial',18,30,'December',1988,'local'),('U Win','U Tin Htun','Daw Yin',3,'ba a na','N','173956','Shwe Taung',88,14,'July',1978,'local'),('U Ye Htut','U Htut','Daw Cho',5,'ka tha na','N','504298','Padonma',45,5,'February',2003,'local'),('U Ye Htut','U Thiha','Daw Nwe Oo',7,'pa kha na','N','102345','Thazin',34,30,'May',2000,'guest');
/*!40000 ALTER TABLE `people` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2023-03-15 22:39:34
