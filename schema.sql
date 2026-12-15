
/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
DROP TABLE IF EXISTS `contract`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `contract` (
  `contract_pk` int(11) NOT NULL AUTO_INCREMENT,
  `client_pk` int(11) NOT NULL,
  `employee_pk` int(11) NOT NULL,
  `quoteFrom_pk` int(11) NOT NULL,
  PRIMARY KEY (`contract_pk`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `crs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `crs` (
  `crs_id` int(11) NOT NULL AUTO_INCREMENT,
  `crs_name` varchar(100) DEFAULT NULL,
  `crs_memo` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`crs_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `lc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `lc` (
  `id` int(11) NOT NULL,
  `crs_id` int(11) DEFAULT NULL,
  `tc_id` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `lc_ibfk_2_idx` (`crs_id`),
  CONSTRAINT `lc_ibfk_2` FOREIGN KEY (`crs_id`) REFERENCES `crs` (`crs_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `sign`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sign` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `tc_id` int(11) DEFAULT NULL,
  `st_id` int(11) DEFAULT NULL,
  `crs_id` int(11) DEFAULT NULL,
  `sign_monday` int(11) DEFAULT 0,
  `sign_tuesday` int(11) DEFAULT 0,
  `sign_wednesday` int(11) DEFAULT 0,
  `sign_thursday` int(11) DEFAULT 0,
  `sign_friday` int(11) DEFAULT 0,
  `sign_in` date DEFAULT NULL,
  `sign_out` date DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `sign_ibfk_2_idx` (`crs_id`),
  KEY `sign_ibfk_2_idx1` (`st_id`),
  KEY `sign_ibfk_1_idx` (`tc_id`),
  CONSTRAINT `sign_ibfk_1` FOREIGN KEY (`tc_id`) REFERENCES `tc` (`tc_id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `sign_ibfk_2` FOREIGN KEY (`st_id`) REFERENCES `st` (`st_id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `sign_ibfk_3` FOREIGN KEY (`crs_id`) REFERENCES `crs` (`crs_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `st`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `st` (
  `st_id` int(11) NOT NULL AUTO_INCREMENT,
  `st_name` varchar(45) DEFAULT NULL,
  `st_phone` varchar(45) DEFAULT NULL,
  `st_school` varchar(45) DEFAULT NULL,
  `st_parents` varchar(45) DEFAULT NULL,
  `st_date` date DEFAULT NULL,
  `st_gender` varchar(45) DEFAULT NULL,
  `st_address` varchar(45) DEFAULT NULL,
  `st_memo` varchar(45) DEFAULT NULL,
  `tc_id` int(11) DEFAULT NULL,
  `st_enroll` varchar(45) DEFAULT NULL,
  `st_out` date DEFAULT NULL,
  `st_fee` int(11) DEFAULT NULL,
  `st_feeChangeDate` int(11) DEFAULT NULL,
  PRIMARY KEY (`st_id`),
  KEY `st_ibfk_1_idx` (`tc_id`),
  CONSTRAINT `st_ibfk_1` FOREIGN KEY (`tc_id`) REFERENCES `tc` (`tc_id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `st_attend`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `st_attend` (
  `st_attend_id` int(11) NOT NULL AUTO_INCREMENT,
  `st_attend_in` datetime DEFAULT NULL,
  `st_attend_out` datetime DEFAULT NULL,
  `st_attend_absent` date DEFAULT NULL,
  `st_id` int(11) DEFAULT NULL,
  `st_attend_memo` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`st_attend_id`),
  KEY `st_attend_ibfk_1_idx` (`st_id`),
  CONSTRAINT `st_attend_ibfk_1` FOREIGN KEY (`st_id`) REFERENCES `st` (`st_id`) ON DELETE NO ACTION ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `st_fee`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `st_fee` (
  `fee_id` int(11) NOT NULL AUTO_INCREMENT,
  `st_id` int(11) DEFAULT NULL,
  `fee` int(11) DEFAULT NULL,
  `feeCheck` date DEFAULT NULL,
  `feeMemo` varchar(100) DEFAULT NULL,
  `feePrePay` date DEFAULT NULL,
  PRIMARY KEY (`fee_id`),
  KEY `st_febkf_1_idx` (`st_id`),
  CONSTRAINT `st_febkf_1` FOREIGN KEY (`st_id`) REFERENCES `st` (`st_id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `tc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tc` (
  `tc_id` int(11) NOT NULL AUTO_INCREMENT,
  `tc_name` varchar(10) DEFAULT NULL,
  `tc_date` date DEFAULT NULL,
  `tc_gender` varchar(1) DEFAULT NULL,
  `tc_phone` varchar(100) DEFAULT NULL,
  `tc_memo` varchar(100) DEFAULT NULL,
  `tc_pw` varchar(100) DEFAULT NULL,
  `tc_issuper` tinyint(1) DEFAULT NULL,
  `tc_mail` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`tc_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `tc_attend`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tc_attend` (
  `tc_attend_id` int(11) NOT NULL AUTO_INCREMENT,
  `tc_attend_in` datetime DEFAULT NULL,
  `tc_attend_out` datetime DEFAULT NULL,
  `tc_attend_off` date DEFAULT NULL,
  `tc_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`tc_attend_id`),
  KEY `tc_attend_ibfk_1_idx` (`tc_id`),
  CONSTRAINT `tc_attend_ibfk_1` FOREIGN KEY (`tc_id`) REFERENCES `tc` (`tc_id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

