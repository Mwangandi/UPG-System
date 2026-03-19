/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-11.4.10-MariaDB, for Linux (x86_64)
--
-- Host: localhost    Database: upg_production
-- ------------------------------------------------------
-- Server version	11.4.10-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group`
--

LOCK TABLES `auth_group` WRITE;
/*!40000 ALTER TABLE `auth_group` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group_permissions`
--

LOCK TABLES `auth_group_permissions` WRITE;
/*!40000 ALTER TABLE `auth_group_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=393 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES
(1,'Can add log entry',1,'add_logentry'),
(2,'Can change log entry',1,'change_logentry'),
(3,'Can delete log entry',1,'delete_logentry'),
(4,'Can view log entry',1,'view_logentry'),
(5,'Can add permission',3,'add_permission'),
(6,'Can change permission',3,'change_permission'),
(7,'Can delete permission',3,'delete_permission'),
(8,'Can view permission',3,'view_permission'),
(9,'Can add group',2,'add_group'),
(10,'Can change group',2,'change_group'),
(11,'Can delete group',2,'delete_group'),
(12,'Can view group',2,'view_group'),
(13,'Can add content type',4,'add_contenttype'),
(14,'Can change content type',4,'change_contenttype'),
(15,'Can delete content type',4,'delete_contenttype'),
(16,'Can view content type',4,'view_contenttype'),
(17,'Can add session',5,'add_session'),
(18,'Can change session',5,'change_session'),
(19,'Can delete session',5,'delete_session'),
(20,'Can view session',5,'view_session'),
(21,'Can add user profile',8,'add_userprofile'),
(22,'Can change user profile',8,'change_userprofile'),
(23,'Can delete user profile',8,'delete_userprofile'),
(24,'Can view user profile',8,'view_userprofile'),
(25,'Can add user',7,'add_user'),
(26,'Can change user',7,'change_user'),
(27,'Can delete user',7,'delete_user'),
(28,'Can view user',7,'view_user'),
(29,'Can add password reset token',6,'add_passwordresettoken'),
(30,'Can change password reset token',6,'change_passwordresettoken'),
(31,'Can delete password reset token',6,'delete_passwordresettoken'),
(32,'Can view password reset token',6,'view_passwordresettoken'),
(33,'Can add program',15,'add_program'),
(34,'Can change program',15,'change_program'),
(35,'Can delete program',15,'delete_program'),
(36,'Can view program',15,'view_program'),
(37,'Can add village',19,'add_village'),
(38,'Can change village',19,'change_village'),
(39,'Can delete village',19,'delete_village'),
(40,'Can view village',19,'view_village'),
(41,'Can add audit log',9,'add_auditlog'),
(42,'Can change audit log',9,'change_auditlog'),
(43,'Can delete audit log',9,'delete_auditlog'),
(44,'Can view audit log',9,'view_auditlog'),
(45,'Can add mentor',14,'add_mentor'),
(46,'Can change mentor',14,'change_mentor'),
(47,'Can delete mentor',14,'delete_mentor'),
(48,'Can view mentor',14,'view_mentor'),
(49,'Can add business mentor cycle',10,'add_businessmentorcycle'),
(50,'Can change business mentor cycle',10,'change_businessmentorcycle'),
(51,'Can delete business mentor cycle',10,'delete_businessmentorcycle'),
(52,'Can view business mentor cycle',10,'view_businessmentorcycle'),
(53,'Can add esr import',12,'add_esrimport'),
(54,'Can change esr import',12,'change_esrimport'),
(55,'Can delete esr import',12,'delete_esrimport'),
(56,'Can view esr import',12,'view_esrimport'),
(57,'Can add esr import record',13,'add_esrimportrecord'),
(58,'Can change esr import record',13,'change_esrimportrecord'),
(59,'Can delete esr import record',13,'delete_esrimportrecord'),
(60,'Can view esr import record',13,'view_esrimportrecord'),
(61,'Can add sms log',16,'add_smslog'),
(62,'Can change sms log',16,'change_smslog'),
(63,'Can delete sms log',16,'delete_smslog'),
(64,'Can view sms log',16,'view_smslog'),
(65,'Can add county',11,'add_county'),
(66,'Can change county',11,'change_county'),
(67,'Can delete county',11,'delete_county'),
(68,'Can view county',11,'view_county'),
(69,'Can add sub county',17,'add_subcounty'),
(70,'Can change sub county',17,'change_subcounty'),
(71,'Can delete sub county',17,'delete_subcounty'),
(72,'Can view sub county',17,'view_subcounty'),
(73,'Can add System Settings',18,'add_systemsettings'),
(74,'Can change System Settings',18,'change_systemsettings'),
(75,'Can delete System Settings',18,'delete_systemsettings'),
(76,'Can view System Settings',18,'view_systemsettings'),
(77,'Can add household',20,'add_household'),
(78,'Can change household',20,'change_household'),
(79,'Can delete household',20,'delete_household'),
(80,'Can view household',20,'view_household'),
(81,'Can add household member',21,'add_householdmember'),
(82,'Can change household member',21,'change_householdmember'),
(83,'Can delete household member',21,'delete_householdmember'),
(84,'Can view household member',21,'view_householdmember'),
(85,'Can add household survey',23,'add_householdsurvey'),
(86,'Can change household survey',23,'change_householdsurvey'),
(87,'Can delete household survey',23,'delete_householdsurvey'),
(88,'Can view household survey',23,'view_householdsurvey'),
(89,'Can add ppi',24,'add_ppi'),
(90,'Can change ppi',24,'change_ppi'),
(91,'Can delete ppi',24,'delete_ppi'),
(92,'Can view ppi',24,'view_ppi'),
(93,'Can add household program',22,'add_householdprogram'),
(94,'Can change household program',22,'change_householdprogram'),
(95,'Can delete household program',22,'delete_householdprogram'),
(96,'Can view household program',22,'view_householdprogram'),
(97,'Can add upg milestone',25,'add_upgmilestone'),
(98,'Can change upg milestone',25,'change_upgmilestone'),
(99,'Can delete upg milestone',25,'delete_upgmilestone'),
(100,'Can view upg milestone',25,'view_upgmilestone'),
(101,'Can add business group',26,'add_businessgroup'),
(102,'Can change business group',26,'change_businessgroup'),
(103,'Can delete business group',26,'delete_businessgroup'),
(104,'Can view business group',26,'view_businessgroup'),
(105,'Can add business progress survey',28,'add_businessprogresssurvey'),
(106,'Can change business progress survey',28,'change_businessprogresssurvey'),
(107,'Can delete business progress survey',28,'delete_businessprogresssurvey'),
(108,'Can view business progress survey',28,'view_businessprogresssurvey'),
(109,'Can add pr grant',29,'add_prgrant'),
(110,'Can change pr grant',29,'change_prgrant'),
(111,'Can delete pr grant',29,'delete_prgrant'),
(112,'Can view pr grant',29,'view_prgrant'),
(113,'Can add sb grant',30,'add_sbgrant'),
(114,'Can change sb grant',30,'change_sbgrant'),
(115,'Can delete sb grant',30,'delete_sbgrant'),
(116,'Can view sb grant',30,'view_sbgrant'),
(117,'Can add business group member',27,'add_businessgroupmember'),
(118,'Can change business group member',27,'change_businessgroupmember'),
(119,'Can delete business group member',27,'delete_businessgroupmember'),
(120,'Can view business group member',27,'view_businessgroupmember'),
(121,'Can add business savings group',34,'add_businesssavingsgroup'),
(122,'Can change business savings group',34,'change_businesssavingsgroup'),
(123,'Can delete business savings group',34,'delete_businesssavingsgroup'),
(124,'Can view business savings group',34,'view_businesssavingsgroup'),
(125,'Can add bsg progress survey',33,'add_bsgprogresssurvey'),
(126,'Can change bsg progress survey',33,'change_bsgprogresssurvey'),
(127,'Can delete bsg progress survey',33,'delete_bsgprogresssurvey'),
(128,'Can view bsg progress survey',33,'view_bsgprogresssurvey'),
(129,'Can add bsg member',32,'add_bsgmember'),
(130,'Can change bsg member',32,'change_bsgmember'),
(131,'Can delete bsg member',32,'delete_bsgmember'),
(132,'Can view bsg member',32,'view_bsgmember'),
(133,'Can add savings record',36,'add_savingsrecord'),
(134,'Can change savings record',36,'change_savingsrecord'),
(135,'Can delete savings record',36,'delete_savingsrecord'),
(136,'Can view savings record',36,'view_savingsrecord'),
(137,'Can add bsg loan',31,'add_bsgloan'),
(138,'Can change bsg loan',31,'change_bsgloan'),
(139,'Can delete bsg loan',31,'delete_bsgloan'),
(140,'Can view bsg loan',31,'view_bsgloan'),
(141,'Can add loan repayment',35,'add_loanrepayment'),
(142,'Can change loan repayment',35,'change_loanrepayment'),
(143,'Can delete loan repayment',35,'delete_loanrepayment'),
(144,'Can view loan repayment',35,'view_loanrepayment'),
(145,'Can add training',42,'add_training'),
(146,'Can change training',42,'change_training'),
(147,'Can delete training',42,'delete_training'),
(148,'Can view training',42,'view_training'),
(149,'Can add mentoring visit',39,'add_mentoringvisit'),
(150,'Can change mentoring visit',39,'change_mentoringvisit'),
(151,'Can delete mentoring visit',39,'delete_mentoringvisit'),
(152,'Can view mentoring visit',39,'view_mentoringvisit'),
(153,'Can add training attendance',43,'add_trainingattendance'),
(154,'Can change training attendance',43,'change_trainingattendance'),
(155,'Can delete training attendance',43,'delete_trainingattendance'),
(156,'Can view training attendance',43,'view_trainingattendance'),
(157,'Can add household training enrollment',37,'add_householdtrainingenrollment'),
(158,'Can change household training enrollment',37,'change_householdtrainingenrollment'),
(159,'Can delete household training enrollment',37,'delete_householdtrainingenrollment'),
(160,'Can view household training enrollment',37,'view_householdtrainingenrollment'),
(161,'Can add phone nudge',40,'add_phonenudge'),
(162,'Can change phone nudge',40,'change_phonenudge'),
(163,'Can delete phone nudge',40,'delete_phonenudge'),
(164,'Can view phone nudge',40,'view_phonenudge'),
(165,'Can add mentoring report',38,'add_mentoringreport'),
(166,'Can change mentoring report',38,'change_mentoringreport'),
(167,'Can delete mentoring report',38,'delete_mentoringreport'),
(168,'Can view mentoring report',38,'view_mentoringreport'),
(169,'Can add training module',46,'add_trainingmodule'),
(170,'Can change training module',46,'change_trainingmodule'),
(171,'Can delete training module',46,'delete_trainingmodule'),
(172,'Can view training module',46,'view_trainingmodule'),
(173,'Can add training session',47,'add_trainingsession'),
(174,'Can change training session',47,'change_trainingsession'),
(175,'Can delete training session',47,'delete_trainingsession'),
(176,'Can view training session',47,'view_trainingsession'),
(177,'Can add session attendance',41,'add_sessionattendance'),
(178,'Can change session attendance',41,'change_sessionattendance'),
(179,'Can delete session attendance',41,'delete_sessionattendance'),
(180,'Can view session attendance',41,'view_sessionattendance'),
(181,'Can add training field associate',44,'add_trainingfieldassociate'),
(182,'Can change training field associate',44,'change_trainingfieldassociate'),
(183,'Can delete training field associate',44,'delete_trainingfieldassociate'),
(184,'Can view training field associate',44,'view_trainingfieldassociate'),
(185,'Can add training mentor assignment',45,'add_trainingmentorassignment'),
(186,'Can change training mentor assignment',45,'change_trainingmentorassignment'),
(187,'Can delete training mentor assignment',45,'delete_trainingmentorassignment'),
(188,'Can view training mentor assignment',45,'view_trainingmentorassignment'),
(189,'Can add survey',48,'add_survey'),
(190,'Can change survey',48,'change_survey'),
(191,'Can delete survey',48,'delete_survey'),
(192,'Can view survey',48,'view_survey'),
(193,'Can add survey response',49,'add_surveyresponse'),
(194,'Can change survey response',49,'change_surveyresponse'),
(195,'Can delete survey response',49,'delete_surveyresponse'),
(196,'Can view survey response',49,'view_surveyresponse'),
(197,'Can add report',50,'add_report'),
(198,'Can change report',50,'change_report'),
(199,'Can delete report',50,'delete_report'),
(200,'Can view report',50,'view_report'),
(201,'Can add program',51,'add_program'),
(202,'Can change program',51,'change_program'),
(203,'Can delete program',51,'delete_program'),
(204,'Can view program',51,'view_program'),
(205,'Can add program application',52,'add_programapplication'),
(206,'Can change program application',52,'change_programapplication'),
(207,'Can delete program application',52,'delete_programapplication'),
(208,'Can view program application',52,'view_programapplication'),
(209,'Can add program beneficiary',53,'add_programbeneficiary'),
(210,'Can change program beneficiary',53,'change_programbeneficiary'),
(211,'Can delete program beneficiary',53,'delete_programbeneficiary'),
(212,'Can view program beneficiary',53,'view_programbeneficiary'),
(213,'Can add program field associate',54,'add_programfieldassociate'),
(214,'Can change program field associate',54,'change_programfieldassociate'),
(215,'Can delete program field associate',54,'delete_programfieldassociate'),
(216,'Can view program field associate',54,'view_programfieldassociate'),
(217,'Can add program notification',56,'add_programnotification'),
(218,'Can change program notification',56,'change_programnotification'),
(219,'Can delete program notification',56,'delete_programnotification'),
(220,'Can view program notification',56,'view_programnotification'),
(221,'Can add program mentor assignment',55,'add_programmentorassignment'),
(222,'Can change program mentor assignment',55,'change_programmentorassignment'),
(223,'Can delete program mentor assignment',55,'delete_programmentorassignment'),
(224,'Can view program mentor assignment',55,'view_programmentorassignment'),
(225,'Can add SB Grant (Seed Business)',63,'add_sbgrant'),
(226,'Can change SB Grant (Seed Business)',63,'change_sbgrant'),
(227,'Can delete SB Grant (Seed Business)',63,'delete_sbgrant'),
(228,'Can view SB Grant (Seed Business)',63,'view_sbgrant'),
(229,'Can add PR Grant (Performance Recognition)',62,'add_prgrant'),
(230,'Can change PR Grant (Performance Recognition)',62,'change_prgrant'),
(231,'Can delete PR Grant (Performance Recognition)',62,'delete_prgrant'),
(232,'Can view PR Grant (Performance Recognition)',62,'view_prgrant'),
(233,'Can add grant disbursement',57,'add_grantdisbursement'),
(234,'Can change grant disbursement',57,'change_grantdisbursement'),
(235,'Can delete grant disbursement',57,'delete_grantdisbursement'),
(236,'Can view grant disbursement',57,'view_grantdisbursement'),
(237,'Can add Household Grant Application',61,'add_householdgrantapplication'),
(238,'Can change Household Grant Application',61,'change_householdgrantapplication'),
(239,'Can delete Household Grant Application',61,'delete_householdgrantapplication'),
(240,'Can view Household Grant Application',61,'view_householdgrantapplication'),
(241,'Can add Grant Program',60,'add_grantprogram'),
(242,'Can change Grant Program',60,'change_grantprogram'),
(243,'Can delete Grant Program',60,'delete_grantprogram'),
(244,'Can view Grant Program',60,'view_grantprogram'),
(245,'Can add Grant Field Associate Assignment',58,'add_grantfieldassociate'),
(246,'Can change Grant Field Associate Assignment',58,'change_grantfieldassociate'),
(247,'Can delete Grant Field Associate Assignment',58,'delete_grantfieldassociate'),
(248,'Can view Grant Field Associate Assignment',58,'view_grantfieldassociate'),
(249,'Can add Grant Mentor Assignment',59,'add_grantmentorassignment'),
(250,'Can change Grant Mentor Assignment',59,'change_grantmentorassignment'),
(251,'Can delete Grant Mentor Assignment',59,'delete_grantmentorassignment'),
(252,'Can view Grant Mentor Assignment',59,'view_grantmentorassignment'),
(253,'Can add form assignment',64,'add_formassignment'),
(254,'Can change form assignment',64,'change_formassignment'),
(255,'Can delete form assignment',64,'delete_formassignment'),
(256,'Can view form assignment',64,'view_formassignment'),
(257,'Can add form template',70,'add_formtemplate'),
(258,'Can change form template',70,'change_formtemplate'),
(259,'Can delete form template',70,'delete_formtemplate'),
(260,'Can view form template',70,'view_formtemplate'),
(261,'Can add form submission',69,'add_formsubmission'),
(262,'Can change form submission',69,'change_formsubmission'),
(263,'Can delete form submission',69,'delete_formsubmission'),
(264,'Can view form submission',69,'view_formsubmission'),
(265,'Can add form field',66,'add_formfield'),
(266,'Can change form field',66,'change_formfield'),
(267,'Can delete form field',66,'delete_formfield'),
(268,'Can view form field',66,'view_formfield'),
(269,'Can add form assignment mentor',65,'add_formassignmentmentor'),
(270,'Can change form assignment mentor',65,'change_formassignmentmentor'),
(271,'Can delete form assignment mentor',65,'delete_formassignmentmentor'),
(272,'Can view form assignment mentor',65,'view_formassignmentmentor'),
(273,'Can add kobo sync log',71,'add_kobosynclog'),
(274,'Can change kobo sync log',71,'change_kobosynclog'),
(275,'Can delete kobo sync log',71,'delete_kobosynclog'),
(276,'Can view kobo sync log',71,'view_kobosynclog'),
(277,'Can add kobo webhook log',72,'add_kobowebhooklog'),
(278,'Can change kobo webhook log',72,'change_kobowebhooklog'),
(279,'Can delete kobo webhook log',72,'delete_kobowebhooklog'),
(280,'Can view kobo webhook log',72,'view_kobowebhooklog'),
(281,'Can add form field associate',67,'add_formfieldassociate'),
(282,'Can change form field associate',67,'change_formfieldassociate'),
(283,'Can delete form field associate',67,'delete_formfieldassociate'),
(284,'Can view form field associate',67,'view_formfieldassociate'),
(285,'Can add form mentor assignment',68,'add_formmentorassignment'),
(286,'Can change form mentor assignment',68,'change_formmentorassignment'),
(287,'Can delete form mentor assignment',68,'delete_formmentorassignment'),
(288,'Can view form mentor assignment',68,'view_formmentorassignment'),
(289,'Can add enrollment application',73,'add_enrollmentapplication'),
(290,'Can change enrollment application',73,'change_enrollmentapplication'),
(291,'Can delete enrollment application',73,'delete_enrollmentapplication'),
(292,'Can view enrollment application',73,'view_enrollmentapplication'),
(293,'Can add targeting rule group',75,'add_targetingrulegroup'),
(294,'Can change targeting rule group',75,'change_targetingrulegroup'),
(295,'Can delete targeting rule group',75,'delete_targetingrulegroup'),
(296,'Can view targeting rule group',75,'view_targetingrulegroup'),
(297,'Can add targeting rule',74,'add_targetingrule'),
(298,'Can change targeting rule',74,'change_targetingrule'),
(299,'Can delete targeting rule',74,'delete_targetingrule'),
(300,'Can view targeting rule',74,'view_targetingrule'),
(301,'Can add verification',76,'add_verification'),
(302,'Can change verification',76,'change_verification'),
(303,'Can delete verification',76,'delete_verification'),
(304,'Can view verification',76,'view_verification'),
(305,'Can add system alert',78,'add_systemalert'),
(306,'Can change system alert',78,'change_systemalert'),
(307,'Can delete system alert',78,'delete_systemalert'),
(308,'Can view system alert',78,'view_systemalert'),
(309,'Can add system backup',80,'add_systembackup'),
(310,'Can change system backup',80,'change_systembackup'),
(311,'Can delete system backup',80,'delete_systembackup'),
(312,'Can view system backup',80,'view_systembackup'),
(313,'Can add system configuration',81,'add_systemconfiguration'),
(314,'Can change system configuration',81,'change_systemconfiguration'),
(315,'Can delete system configuration',81,'delete_systemconfiguration'),
(316,'Can view system configuration',81,'view_systemconfiguration'),
(317,'Can add user settings',83,'add_usersettings'),
(318,'Can change user settings',83,'change_usersettings'),
(319,'Can delete user settings',83,'delete_usersettings'),
(320,'Can view user settings',83,'view_usersettings'),
(321,'Can add system audit log',79,'add_systemauditlog'),
(322,'Can change system audit log',79,'change_systemauditlog'),
(323,'Can delete system audit log',79,'delete_systemauditlog'),
(324,'Can view system audit log',79,'view_systemauditlog'),
(325,'Can add user alert dismissal',82,'add_useralertdismissal'),
(326,'Can change user alert dismissal',82,'change_useralertdismissal'),
(327,'Can delete user alert dismissal',82,'delete_useralertdismissal'),
(328,'Can view user alert dismissal',82,'view_useralertdismissal'),
(329,'Can add Custom Role',77,'add_customrole'),
(330,'Can change Custom Role',77,'change_customrole'),
(331,'Can delete Custom Role',77,'delete_customrole'),
(332,'Can view Custom Role',77,'view_customrole'),
(333,'Can add VE API Key',84,'add_veapikey'),
(334,'Can change VE API Key',84,'change_veapikey'),
(335,'Can delete VE API Key',84,'delete_veapikey'),
(336,'Can view VE API Key',84,'view_veapikey'),
(337,'Can add bm cycle',85,'add_bmcycle'),
(338,'Can change bm cycle',85,'change_bmcycle'),
(339,'Can delete bm cycle',85,'delete_bmcycle'),
(340,'Can view bm cycle',85,'view_bmcycle'),
(341,'Can add constituency',86,'add_constituency'),
(342,'Can change constituency',86,'change_constituency'),
(343,'Can delete constituency',86,'delete_constituency'),
(344,'Can view constituency',86,'view_constituency'),
(345,'Can add district',87,'add_district'),
(346,'Can change district',87,'change_district'),
(347,'Can delete district',87,'delete_district'),
(348,'Can view district',87,'view_district'),
(349,'Can add division',88,'add_division'),
(350,'Can change division',88,'change_division'),
(351,'Can delete division',88,'delete_division'),
(352,'Can view division',88,'view_division'),
(353,'Can add esr household',89,'add_esrhousehold'),
(354,'Can change esr household',89,'change_esrhousehold'),
(355,'Can delete esr household',89,'delete_esrhousehold'),
(356,'Can view esr household',89,'view_esrhousehold'),
(357,'Can add esr household member',90,'add_esrhouseholdmember'),
(358,'Can change esr household member',90,'change_esrhouseholdmember'),
(359,'Can delete esr household member',90,'delete_esrhouseholdmember'),
(360,'Can view esr household member',90,'view_esrhouseholdmember'),
(361,'Can add esr import log',91,'add_esrimportlog'),
(362,'Can change esr import log',91,'change_esrimportlog'),
(363,'Can delete esr import log',91,'delete_esrimportlog'),
(364,'Can view esr import log',91,'view_esrimportlog'),
(365,'Can add esr village',92,'add_esrvillage'),
(366,'Can change esr village',92,'change_esrvillage'),
(367,'Can delete esr village',92,'delete_esrvillage'),
(368,'Can view esr village',92,'view_esrvillage'),
(369,'Can add esr ward',93,'add_esrward'),
(370,'Can change esr ward',93,'change_esrward'),
(371,'Can delete esr ward',93,'delete_esrward'),
(372,'Can view esr ward',93,'view_esrward'),
(373,'Can add location',94,'add_location'),
(374,'Can change location',94,'change_location'),
(375,'Can delete location',94,'delete_location'),
(376,'Can view location',94,'view_location'),
(377,'Can add mentor profile',96,'add_mentorprofile'),
(378,'Can change mentor profile',96,'change_mentorprofile'),
(379,'Can delete mentor profile',96,'delete_mentorprofile'),
(380,'Can view mentor profile',96,'view_mentorprofile'),
(381,'Can add mentor supervisor',97,'add_mentorsupervisor'),
(382,'Can change mentor supervisor',97,'change_mentorsupervisor'),
(383,'Can delete mentor supervisor',97,'delete_mentorsupervisor'),
(384,'Can view mentor supervisor',97,'view_mentorsupervisor'),
(385,'Can add sub location',98,'add_sublocation'),
(386,'Can change sub location',98,'change_sublocation'),
(387,'Can delete sub location',98,'delete_sublocation'),
(388,'Can view sub location',98,'view_sublocation'),
(389,'Can add mentor assignment',95,'add_mentorassignment'),
(390,'Can change mentor assignment',95,'change_mentorassignment'),
(391,'Can delete mentor assignment',95,'delete_mentorassignment'),
(392,'Can view mentor assignment',95,'view_mentorassignment');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) unsigned NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_upg_users_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_upg_users_id` FOREIGN KEY (`user_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `django_admin_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=99 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES
(6,'accounts','passwordresettoken'),
(7,'accounts','user'),
(8,'accounts','userprofile'),
(1,'admin','logentry'),
(2,'auth','group'),
(3,'auth','permission'),
(26,'business_groups','businessgroup'),
(27,'business_groups','businessgroupmember'),
(28,'business_groups','businessprogresssurvey'),
(29,'business_groups','prgrant'),
(30,'business_groups','sbgrant'),
(4,'contenttypes','contenttype'),
(9,'core','auditlog'),
(10,'core','businessmentorcycle'),
(11,'core','county'),
(12,'core','esrimport'),
(13,'core','esrimportrecord'),
(14,'core','mentor'),
(15,'core','program'),
(16,'core','smslog'),
(17,'core','subcounty'),
(18,'core','systemsettings'),
(19,'core','village'),
(73,'enrollment','enrollmentapplication'),
(74,'enrollment','targetingrule'),
(75,'enrollment','targetingrulegroup'),
(76,'enrollment','verification'),
(85,'esr_import','bmcycle'),
(86,'esr_import','constituency'),
(87,'esr_import','district'),
(88,'esr_import','division'),
(89,'esr_import','esrhousehold'),
(90,'esr_import','esrhouseholdmember'),
(91,'esr_import','esrimportlog'),
(92,'esr_import','esrvillage'),
(93,'esr_import','esrward'),
(94,'esr_import','location'),
(95,'esr_import','mentorassignment'),
(96,'esr_import','mentorprofile'),
(97,'esr_import','mentorsupervisor'),
(98,'esr_import','sublocation'),
(64,'forms','formassignment'),
(65,'forms','formassignmentmentor'),
(66,'forms','formfield'),
(67,'forms','formfieldassociate'),
(68,'forms','formmentorassignment'),
(69,'forms','formsubmission'),
(70,'forms','formtemplate'),
(71,'forms','kobosynclog'),
(72,'forms','kobowebhooklog'),
(20,'households','household'),
(21,'households','householdmember'),
(22,'households','householdprogram'),
(23,'households','householdsurvey'),
(24,'households','ppi'),
(25,'households','upgmilestone'),
(51,'programs','program'),
(52,'programs','programapplication'),
(53,'programs','programbeneficiary'),
(54,'programs','programfieldassociate'),
(55,'programs','programmentorassignment'),
(56,'programs','programnotification'),
(50,'reports','report'),
(31,'savings_groups','bsgloan'),
(32,'savings_groups','bsgmember'),
(33,'savings_groups','bsgprogresssurvey'),
(34,'savings_groups','businesssavingsgroup'),
(35,'savings_groups','loanrepayment'),
(36,'savings_groups','savingsrecord'),
(5,'sessions','session'),
(77,'settings_module','customrole'),
(78,'settings_module','systemalert'),
(79,'settings_module','systemauditlog'),
(80,'settings_module','systembackup'),
(81,'settings_module','systemconfiguration'),
(82,'settings_module','useralertdismissal'),
(83,'settings_module','usersettings'),
(48,'surveys','survey'),
(49,'surveys','surveyresponse'),
(37,'training','householdtrainingenrollment'),
(38,'training','mentoringreport'),
(39,'training','mentoringvisit'),
(40,'training','phonenudge'),
(41,'training','sessionattendance'),
(42,'training','training'),
(43,'training','trainingattendance'),
(44,'training','trainingfieldassociate'),
(45,'training','trainingmentorassignment'),
(46,'training','trainingmodule'),
(47,'training','trainingsession'),
(57,'upg_grants','grantdisbursement'),
(58,'upg_grants','grantfieldassociate'),
(59,'upg_grants','grantmentorassignment'),
(60,'upg_grants','grantprogram'),
(61,'upg_grants','householdgrantapplication'),
(62,'upg_grants','prgrant'),
(63,'upg_grants','sbgrant'),
(84,'ve_reporting','veapikey');
/*!40000 ALTER TABLE `django_content_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=83 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES
(1,'contenttypes','0001_initial','2026-02-22 22:03:53.302754'),
(2,'contenttypes','0002_remove_content_type_name','2026-02-22 22:03:53.328395'),
(3,'auth','0001_initial','2026-02-22 22:03:53.436532'),
(4,'auth','0002_alter_permission_name_max_length','2026-02-22 22:03:53.459437'),
(5,'auth','0003_alter_user_email_max_length','2026-02-22 22:03:53.466587'),
(6,'auth','0004_alter_user_username_opts','2026-02-22 22:03:53.473437'),
(7,'auth','0005_alter_user_last_login_null','2026-02-22 22:03:53.482678'),
(8,'auth','0006_require_contenttypes_0002','2026-02-22 22:03:53.484716'),
(9,'auth','0007_alter_validators_add_error_messages','2026-02-22 22:03:53.492822'),
(10,'auth','0008_alter_user_username_max_length','2026-02-22 22:03:53.501423'),
(11,'auth','0009_alter_user_last_name_max_length','2026-02-22 22:03:53.508407'),
(12,'auth','0010_alter_group_name_max_length','2026-02-22 22:03:53.524129'),
(13,'auth','0011_update_proxy_permissions','2026-02-22 22:03:53.532370'),
(14,'auth','0012_alter_user_first_name_max_length','2026-02-22 22:03:53.541269'),
(15,'accounts','0001_initial','2026-02-22 22:03:53.663150'),
(16,'settings_module','0001_initial','2026-02-22 22:03:53.952938'),
(17,'core','0001_initial','2026-02-22 22:03:54.092667'),
(18,'households','0001_initial','2026-02-22 22:03:54.330558'),
(19,'training','0001_initial','2026-02-22 22:03:54.463487'),
(20,'core','0002_esrimport_esrimportrecord','2026-02-22 22:03:54.574662'),
(21,'training','0002_training_assigned_mentor_training_bm_cycle_and_more','2026-02-22 22:03:55.140442'),
(22,'training','0003_alter_training_time_taken','2026-02-22 22:03:55.186535'),
(23,'training','0004_training_duration_hours_training_location_and_more','2026-02-22 22:03:55.388012'),
(24,'households','0002_upgmilestone','2026-02-22 22:03:55.476830'),
(25,'core','0003_smslog','2026-02-22 22:03:55.557594'),
(26,'core','0004_village_distance_to_market_village_is_program_area','2026-02-22 22:03:55.595970'),
(27,'core','0005_county_alter_village_saturation_and_more','2026-02-22 22:03:55.691194'),
(28,'core','0006_remove_village_subcounty','2026-02-22 22:03:55.705590'),
(29,'core','0007_systemsettings','2026-02-22 22:03:55.767381'),
(30,'settings_module','0002_add_custom_role_model','2026-02-22 22:03:55.895520'),
(31,'accounts','0002_initial','2026-02-22 22:03:56.151370'),
(32,'accounts','0003_alter_user_role','2026-02-22 22:03:56.191012'),
(33,'accounts','0004_passwordresettoken','2026-02-22 22:03:56.259649'),
(34,'accounts','0005_add_supervisor_to_profile','2026-02-22 22:03:56.362849'),
(35,'accounts','0007_add_custom_role_to_user','2026-02-22 22:03:56.486156'),
(36,'admin','0001_initial','2026-02-22 22:03:56.579050'),
(37,'admin','0002_logentry_remove_auto_add','2026-02-22 22:03:56.617485'),
(38,'admin','0003_logentry_add_action_flag_choices','2026-02-22 22:03:56.652647'),
(39,'business_groups','0001_initial','2026-02-22 22:03:57.065913'),
(40,'business_groups','0002_add_created_by_field','2026-02-22 22:03:57.262378'),
(41,'core','0008_fix_mentor_bmcycle_fields','2026-02-22 22:03:57.518718'),
(42,'households','0003_household_assets_household_consent_given_and_more','2026-02-22 22:03:57.752931'),
(43,'households','0004_household_subcounty','2026-02-22 22:03:57.827707'),
(44,'households','0005_household_constituency_household_district_and_more','2026-02-22 22:03:58.758118'),
(45,'enrollment','0001_initial','2026-02-22 22:03:59.328370'),
(46,'households','0006_household_head_gender_and_more','2026-02-22 22:03:59.628246'),
(47,'esr_import','0001_initial','2026-02-22 22:04:02.695931'),
(48,'forms','0001_initial','2026-02-22 22:04:03.805136'),
(49,'forms','0002_kobosynclog_kobowebhooklog_and_more','2026-02-22 22:04:06.010116'),
(50,'forms','0003_alter_formfield_field_type','2026-02-22 22:04:06.033728'),
(51,'forms','0004_allow_null_assignment_and_uuid','2026-02-22 22:04:06.374996'),
(52,'forms','0005_increase_field_label_length','2026-02-22 22:04:06.403050'),
(53,'forms','0006_add_form_purpose_and_validation','2026-02-22 22:04:07.007880'),
(54,'forms','0007_formfieldassociate_formmentorassignment','2026-02-22 22:04:07.340597'),
(55,'households','0007_add_esr_fields_to_household','2026-02-22 22:04:09.306920'),
(56,'programs','0001_initial','2026-02-22 22:04:09.820946'),
(57,'programs','0002_add_grant_assignment_models','2026-02-22 22:04:10.432395'),
(58,'reports','0001_initial','2026-02-22 22:04:10.557991'),
(59,'savings_groups','0001_initial','2026-02-22 22:04:10.839281'),
(60,'savings_groups','0002_businesssavingsgroup_target_members','2026-02-22 22:04:10.862773'),
(61,'savings_groups','0003_businesssavingsgroup_business_groups','2026-02-22 22:04:11.030376'),
(62,'savings_groups','0004_businesssavingsgroup_savings_frequency_savingsrecord','2026-02-22 22:04:11.234235'),
(63,'savings_groups','0005_alter_bsgmember_unique_together_and_more','2026-02-22 22:04:11.534993'),
(64,'savings_groups','0006_add_created_by_field','2026-02-22 22:04:11.663099'),
(65,'savings_groups','0007_bsgloan_loanrepayment','2026-02-22 22:04:11.995076'),
(66,'savings_groups','0008_simplify_loan_status','2026-02-22 22:04:12.342387'),
(67,'savings_groups','0009_add_edit_tracking_to_savings','2026-02-22 22:04:12.959934'),
(68,'sessions','0001_initial','2026-02-22 22:04:12.979918'),
(69,'surveys','0001_initial','2026-02-22 22:04:13.298984'),
(70,'training','0005_trainingattendance_attendance_marked_at_and_more','2026-02-22 22:04:13.630388'),
(71,'training','0006_alter_mentoringvisit_options_and_more','2026-02-22 22:04:16.723144'),
(72,'training','0007_alter_trainingattendance_unique_together_and_more','2026-02-22 22:04:17.950236'),
(73,'training','0008_trainingfieldassociate_trainingmentorassignment','2026-02-22 22:04:18.487949'),
(74,'upg_grants','0001_initial','2026-02-22 22:04:19.208399'),
(75,'upg_grants','0002_remove_sbgrant_grant_amount_and_more','2026-02-22 22:04:20.735873'),
(76,'upg_grants','0003_sbgrant_household_sbgrant_submitted_by_and_more','2026-02-22 22:04:21.558534'),
(77,'upg_grants','0004_alter_householdgrantapplication_grant_type','2026-02-22 22:04:21.822294'),
(78,'upg_grants','0005_alter_householdgrantapplication_program','2026-02-22 22:04:22.040248'),
(79,'upg_grants','0006_householdgrantapplication_business_group_and_more','2026-02-22 22:04:23.618070'),
(80,'upg_grants','0007_add_grant_assignment_models','2026-02-22 22:04:24.451568'),
(81,'upg_grants','0008_add_grant_program_to_application','2026-02-22 22:04:24.624118'),
(82,'ve_reporting','0001_initial','2026-02-22 22:04:24.813082');
/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_session`
--

LOCK TABLES `django_session` WRITE;
/*!40000 ALTER TABLE `django_session` DISABLE KEYS */;
INSERT INTO `django_session` VALUES
('0gjcmre0ez0adke2ntpkhyn2tcnqely5','.eJxVjEEOwiAQRe_C2hCgoQwu3XsGMgyDVA0kpV013t026UK3773_NxFwXUpYO89hSuIqtLj8soj04nqI9MT6aJJaXeYpyiORp-3y3hK_b2f7d1Cwl32trE9I0Q_gHAAaA5yVzzygiUMekwJLlDwBQQQw2u_QjooYPGlwLD5f6Ts3_Q:1vv7h2:theSHcCgkoQh3HpmvSrnFpQARaHW5AKa0W3ji6ldmm8','2026-02-25 06:44:16.114305'),
('2tveco2idpz7ghfhdl8628yaon8visa0','.eJxVjDEOwjAMRe-SGUVu7RDCyM4ZIjtOSQGlUtNOiLtDpQ6w_vfef5nI61Li2vIcRzVng-bwuwmnR64b0DvX22TTVJd5FLspdqfNXifNz8vu_h0UbuVbQ_Du1GHoCQFdIAUi7AKrR4EsQxJ1KWUFFhIE7pEcp0H4yD15BPP-AL7ON6o:1vyUvN:IpDQyqJe3DmRW60U_a3cVMzWfbZ_uwnAVZ1dNba5xfI','2026-03-06 14:09:01.155329'),
('3apkcxewrpm4nmdhykb47o2qb4tgs205','.eJxVjEEOwiAQRe_C2hCgoQwu3XsGMgyDVA0kpV013t026UK3773_NxFwXUpYO89hSuIqtLj8soj04nqI9MT6aJJaXeYpyiORp-3y3hK_b2f7d1Cwl32trE9I0Q_gHAAaA5yVzzygiUMekwJLlDwBQQQw2u_QjooYPGlwLD5f6Ts3_Q:1vvJyM:nrQwOZY_rJi6PiPOaMI9PKJVxWhfYpxtjJ7QXiNAA68','2026-02-25 19:50:58.544940'),
('3vsvvxoqbvftccxtjjbkz4tke07sss97','.eJxVjEEOwiAQRe_C2hCgoQwu3XsGMgyDVA0kpV013t026UK3773_NxFwXUpYO89hSuIqtLj8soj04nqI9MT6aJJaXeYpyiORp-3y3hK_b2f7d1Cwl32trE9I0Q_gHAAaA5yVzzygiUMekwJLlDwBQQQw2u_QjooYPGlwLD5f6Ts3_Q:1vvA7w:dweE8CsLf_kZHHkuQRf8MEVwKno6FUnNRYoDv-ZZfNE','2026-02-25 09:20:12.281040'),
('5i306a2cwx4a9zq9mtf01ju2jx0dyiar','.eJxVjEEOwiAQRe_C2hCgoQwu3XsGMgyDVA0kpV013t026UK3773_NxFwXUpYO89hSuIqtLj8soj04nqI9MT6aJJaXeYpyiORp-3y3hK_b2f7d1Cwl32trE9I0Q_gHAAaA5yVzzygiUMekwJLlDwBQQQw2u_QjooYPGlwLD5f6Ts3_Q:1vuIKQ:SHYwMgZXu4GyQxo2I2mG1MaSc4An0oWuMOc_CabVR2k','2026-02-22 23:53:30.170274'),
('5ybmrdmj3vor9ixh2dm77j8a2kv7fxav','.eJxVjDEOwjAMRe-SGUVu7RDCyM4ZIjtOSQGlUtNOiLtDpQ6w_vfef5nI61Li2vIcRzVng-bwuwmnR64b0DvX22TTVJd5FLspdqfNXifNz8vu_h0UbuVbQ_Du1GHoCQFdIAUi7AKrR4EsQxJ1KWUFFhIE7pEcp0H4yD15BPP-AL7ON6o:1vvvoY:qfUN2ZUfFYIGtPVGPQZM7C5CTDz1Q3PGBtr9HL-Xyc8','2026-02-27 12:15:22.685422'),
('6hh8hfbdzy6nihrglrx4v49uj9gcszpa','.eJxVjEEOwiAQRe_C2hCgoQwu3XsGMgyDVA0kpV013t026UK3773_NxFwXUpYO89hSuIqtLj8soj04nqI9MT6aJJaXeYpyiORp-3y3hK_b2f7d1Cwl32trE9I0Q_gHAAaA5yVzzygiUMekwJLlDwBQQQw2u_QjooYPGlwLD5f6Ts3_Q:1vvZG8:6Ne2t4TDb_p18dJvMQ0imQq5toGrmXmrLGxkCmYa2eg','2026-02-26 12:10:20.981420'),
('daxwc4xbfhd0z830495910y0jrrk60ka','.eJxVjEEOwiAQRe_C2hCgoQwu3XsGMgyDVA0kpV013t026UK3773_NxFwXUpYO89hSuIqtLj8soj04nqI9MT6aJJaXeYpyiORp-3y3hK_b2f7d1Cwl32trE9I0Q_gHAAaA5yVzzygiUMekwJLlDwBQQQw2u_QjooYPGlwLD5f6Ts3_Q:1vvE1j:S2irG7HL1fVQglQeCfFXFbT3JqZNDWZ8pxKOmHO7dlc','2026-02-25 13:30:03.727506'),
('dnr4wgi52wtha8wzmo9sx4y7e8ui0dss','.eJxVjDEOwjAMRe-SGUVu7RDCyM4ZIjtOSQGlUtNOiLtDpQ6w_vfef5nI61Li2vIcRzVng-bwuwmnR64b0DvX22TTVJd5FLspdqfNXifNz8vu_h0UbuVbQ_Du1GHoCQFdIAUi7AKrR4EsQxJ1KWUFFhIE7pEcp0H4yD15BPP-AL7ON6o:1vvsoc:CI-7WG-sZ41uKuSqBPwkZ1ZXxVviQ1ND0XerrT13Xq0','2026-02-27 09:03:14.412939'),
('k0wwk137l8g4qmi81zt2dli1wirmb6we','.eJxVjEEOgjAQRe_StWlqC2XGpXvOQKYzjKCmTSisjHdXEha6_e-9_zIDbes0bHVchlnMxXhz-t0S8WPMO5A75VuxXPK6zMnuij1otX2R8Xk93L-Dier0rUEjCnsl9cxOlZoWnRMGji4BIkKAEBqJQZxibNpOfRcIFHw4YwLz_gD01Tea:1vyUur:1rtVPZEwMhU3xbCWAhBzLjRRMhppP8pxCZYMdC7vOYw','2026-03-06 14:08:29.515878'),
('lz4maxee2ksz046qdofhdnjtdvox0amw','.eJxVjEEOwiAQRe_C2hCgoQwu3XsGMgyDVA0kpV013t026UK3773_NxFwXUpYO89hSuIqtLj8soj04nqI9MT6aJJaXeYpyiORp-3y3hK_b2f7d1Cwl32trE9I0Q_gHAAaA5yVzzygiUMekwJLlDwBQQQw2u_QjooYPGlwLD5f6Ts3_Q:1vv7wd:lOqFv2zrSXZCw5YiN1QMlpSM8LGfWrJavmGW-SYNfPY','2026-02-25 07:00:23.195133'),
('ougobsymh5vdidoj8rhr2mpjx1au93sb','.eJxVjEEOwiAQRe_C2pAyFSgu3fcMzTAzSNVAUtqV8e7apAvd_vfef6kJtzVPW5NlmlldVK9Ov1tEekjZAd-x3KqmWtZljnpX9EGbHivL83q4fwcZW_7WzvPAFhIP4JL1CZNhF3vB4KwgCQAHArBnIhbwxgdPrusCJ0kQglHvDwJ8OIE:1vvCmS:2viHQeMpwEWLxZS_O-oDJBFpeUsdVsTMK29Oq0o-quU','2026-02-25 12:10:12.191740'),
('qsecmfi9u8df8dql3p116ayzzlh90i0p','.eJxVjEEOwiAQRe_C2hCgoQwu3XsGMgyDVA0kpV013t026UK3773_NxFwXUpYO89hSuIqtLj8soj04nqI9MT6aJJaXeYpyiORp-3y3hK_b2f7d1Cwl32trE9I0Q_gHAAaA5yVzzygiUMekwJLlDwBQQQw2u_QjooYPGlwLD5f6Ts3_Q:1vvCsm:bXxMg9MFEu82IXrYsv1bPcl-EomWOTDVP0-YNPRYUV4','2026-02-25 12:16:44.275062'),
('redz3ou5y64t42yszz3tm787o42wj9l9','.eJxVjEEOwiAQRe_C2hCgoQwu3XsGMgyDVA0kpV013t026UK3773_NxFwXUpYO89hSuIqtLj8soj04nqI9MT6aJJaXeYpyiORp-3y3hK_b2f7d1Cwl32trE9I0Q_gHAAaA5yVzzygiUMekwJLlDwBQQQw2u_QjooYPGlwLD5f6Ts3_Q:1vvgrz:ZqO5uDuD-Kc46hzEBgpusoeFfqiLUoIyafysWYl_ago','2026-02-26 20:17:55.890879'),
('wbfksfen8woozdunrf42346fasewzldf','.eJxVjEEOwiAQRe_C2hCgoQwu3XsGMgyDVA0kpV013t026UK3773_NxFwXUpYO89hSuIqtLj8soj04nqI9MT6aJJaXeYpyiORp-3y3hK_b2f7d1Cwl32trE9I0Q_gHAAaA5yVzzygiUMekwJLlDwBQQQw2u_QjooYPGlwLD5f6Ts3_Q:1vvZH6:KOcpsE4lN2XuQTvIh0uGZtHL8GUbDjb30sx6MSk-vYM','2026-02-26 12:11:20.040410'),
('yfhm6bgh1iiot1ft7xdgokct0jyhq063','.eJxVjEEOwiAQRe_C2hCgoQwu3XsGMgyDVA0kpV013t026UK3773_NxFwXUpYO89hSuIqtLj8soj04nqI9MT6aJJaXeYpyiORp-3y3hK_b2f7d1Cwl32trE9I0Q_gHAAaA5yVzzygiUMekwJLlDwBQQQw2u_QjooYPGlwLD5f6Ts3_Q:1vvFDc:_ZPY2LfzxOaWrSff4eJjUBctdheSY4_D0yI1dwqZt5E','2026-02-25 14:46:24.591919'),
('yrcygipc7konsmz951jmrkkmqzs8nd84','.eJxVjEEOwiAQRe_C2hCgoQwu3XsGMgyDVA0kpV013t026UK3773_NxFwXUpYO89hSuIqtLj8soj04nqI9MT6aJJaXeYpyiORp-3y3hK_b2f7d1Cwl32trE9I0Q_gHAAaA5yVzzygiUMekwJLlDwBQQQw2u_QjooYPGlwLD5f6Ts3_Q:1vvvoQ:JcEy7W3roPLgoLrsm37Qwv9UOVzAVLjV26dE-C6kAtE','2026-02-27 12:15:14.353408'),
('z7749bfw9hmh98p1rqut93145v7mjl3f','.eJxVjEEOwiAQRe_C2hCgoQwu3XsGMgyDVA0kpV013t026UK3773_NxFwXUpYO89hSuIqtLj8soj04nqI9MT6aJJaXeYpyiORp-3y3hK_b2f7d1Cwl32trE9I0Q_gHAAaA5yVzzygiUMekwJLlDwBQQQw2u_QjooYPGlwLD5f6Ts3_Q:1vwzP9:JVCWIYe-4Ma-wNexG3A04LXHThhHbNGwVFo7_vqLyjU','2026-03-02 10:17:31.887614'),
('zwol0x6g1k1hjgszxrxbz7k67mhd44pk','.eJxVjDEOwjAMRe-SGUVu7RDCyM4ZIjtOSQGlUtNOiLtDpQ6w_vfef5nI61Li2vIcRzVng-bwuwmnR64b0DvX22TTVJd5FLspdqfNXifNz8vu_h0UbuVbQ_Du1GHoCQFdIAUi7AKrR4EsQxJ1KWUFFhIE7pEcp0H4yD15BPP-AL7ON6o:1vvucn:x7Cis87IPQZX7HzG9I9g5PDlag_te8H68bV0hTIU1zw','2026-02-27 10:59:09.044654');
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `esr_bm_cycles`
--

DROP TABLE IF EXISTS `esr_bm_cycles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `esr_bm_cycles` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `fiscal_year` varchar(20) NOT NULL,
  `cycle_number` int(11) NOT NULL,
  `description` longtext NOT NULL,
  `start_date` datetime(6) DEFAULT NULL,
  `end_date` datetime(6) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `esr_bm_cycles`
--

LOCK TABLES `esr_bm_cycles` WRITE;
/*!40000 ALTER TABLE `esr_bm_cycles` DISABLE KEYS */;
/*!40000 ALTER TABLE `esr_bm_cycles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `esr_constituencies`
--

DROP TABLE IF EXISTS `esr_constituencies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `esr_constituencies` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `code` varchar(20) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `county_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `esr_constituencies_name_county_id_83c88aac_uniq` (`name`,`county_id`),
  KEY `esr_constituencies_county_id_291ab264_fk_upg_counties_id` (`county_id`),
  KEY `esr_constituencies_name_49d05f7a` (`name`),
  CONSTRAINT `esr_constituencies_county_id_291ab264_fk_upg_counties_id` FOREIGN KEY (`county_id`) REFERENCES `upg_counties` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `esr_constituencies`
--

LOCK TABLES `esr_constituencies` WRITE;
/*!40000 ALTER TABLE `esr_constituencies` DISABLE KEYS */;
/*!40000 ALTER TABLE `esr_constituencies` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `esr_districts`
--

DROP TABLE IF EXISTS `esr_districts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `esr_districts` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `code` varchar(20) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `constituency_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `esr_districts_name_constituency_id_90b4e1d2_uniq` (`name`,`constituency_id`),
  KEY `esr_districts_constituency_id_d678f58b_fk_esr_constituencies_id` (`constituency_id`),
  KEY `esr_districts_name_6c2e1ae6` (`name`),
  CONSTRAINT `esr_districts_constituency_id_d678f58b_fk_esr_constituencies_id` FOREIGN KEY (`constituency_id`) REFERENCES `esr_constituencies` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `esr_districts`
--

LOCK TABLES `esr_districts` WRITE;
/*!40000 ALTER TABLE `esr_districts` DISABLE KEYS */;
/*!40000 ALTER TABLE `esr_districts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `esr_divisions`
--

DROP TABLE IF EXISTS `esr_divisions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `esr_divisions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `code` varchar(20) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `district_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `esr_divisions_name_district_id_67395d1e_uniq` (`name`,`district_id`),
  KEY `esr_divisions_district_id_676e3a72_fk_esr_districts_id` (`district_id`),
  KEY `esr_divisions_name_80536a13` (`name`),
  CONSTRAINT `esr_divisions_district_id_676e3a72_fk_esr_districts_id` FOREIGN KEY (`district_id`) REFERENCES `esr_districts` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `esr_divisions`
--

LOCK TABLES `esr_divisions` WRITE;
/*!40000 ALTER TABLE `esr_divisions` DISABLE KEYS */;
/*!40000 ALTER TABLE `esr_divisions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `esr_household_members`
--

DROP TABLE IF EXISTS `esr_household_members`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `esr_household_members` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(200) NOT NULL,
  `relationship_to_head` varchar(20) NOT NULL,
  `gender` varchar(10) NOT NULL,
  `age` int(11) DEFAULT NULL,
  `is_head` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `household_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `esr_household_members_household_id_b3172827_fk_esr_households_id` (`household_id`),
  CONSTRAINT `esr_household_members_household_id_b3172827_fk_esr_households_id` FOREIGN KEY (`household_id`) REFERENCES `esr_households` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `esr_household_members`
--

LOCK TABLES `esr_household_members` WRITE;
/*!40000 ALTER TABLE `esr_household_members` DISABLE KEYS */;
/*!40000 ALTER TABLE `esr_household_members` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `esr_households`
--

DROP TABLE IF EXISTS `esr_households`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `esr_households` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `household_code` varchar(50) NOT NULL,
  `id_number` varchar(50) NOT NULL,
  `landmark` longtext NOT NULL,
  `main_caregiver` varchar(200) NOT NULL,
  `number_of_members` int(11) NOT NULL,
  `no_of_habitable_rooms` int(11) DEFAULT NULL,
  `dwelling_tenure` varchar(20) NOT NULL,
  `roof_type` varchar(20) NOT NULL,
  `wall_type` varchar(20) NOT NULL,
  `floor_type` varchar(20) NOT NULL,
  `dwelling_risk` varchar(20) NOT NULL,
  `lighting_fuel` varchar(20) NOT NULL,
  `water_source` varchar(20) NOT NULL,
  `waste_disposal` varchar(20) NOT NULL,
  `cooking_fuel` varchar(20) NOT NULL,
  `extra_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`extra_data`)),
  `notes` longtext NOT NULL,
  `import_batch_id` varchar(50) NOT NULL,
  `imported_at` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `bm_cycle_id` bigint(20) DEFAULT NULL,
  `core_household_id` bigint(20) DEFAULT NULL,
  `imported_by_id` bigint(20) DEFAULT NULL,
  `village_id` bigint(20) NOT NULL,
  `mentor_id` bigint(20) DEFAULT NULL,
  `mentor_supervisor_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `household_code` (`household_code`),
  UNIQUE KEY `id_number` (`id_number`),
  KEY `esr_households_village_id_e0e25ae8_fk_esr_villages_id` (`village_id`),
  KEY `esr_households_mentor_id_b9079717_fk_esr_mentor_profiles_id` (`mentor_id`),
  KEY `esr_households_mentor_supervisor_id_4584828a_fk_esr_mento` (`mentor_supervisor_id`),
  KEY `esr_households_bm_cycle_id_ede60d17_fk_esr_bm_cycles_id` (`bm_cycle_id`),
  KEY `esr_households_core_household_id_f926ffde_fk_upg_households_id` (`core_household_id`),
  KEY `esr_households_imported_by_id_28187f04_fk_upg_users_id` (`imported_by_id`),
  KEY `esr_households_import_batch_id_77c10ef2` (`import_batch_id`),
  CONSTRAINT `esr_households_bm_cycle_id_ede60d17_fk_esr_bm_cycles_id` FOREIGN KEY (`bm_cycle_id`) REFERENCES `esr_bm_cycles` (`id`),
  CONSTRAINT `esr_households_core_household_id_f926ffde_fk_upg_households_id` FOREIGN KEY (`core_household_id`) REFERENCES `upg_households` (`id`),
  CONSTRAINT `esr_households_imported_by_id_28187f04_fk_upg_users_id` FOREIGN KEY (`imported_by_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `esr_households_mentor_id_b9079717_fk_esr_mentor_profiles_id` FOREIGN KEY (`mentor_id`) REFERENCES `esr_mentor_profiles` (`id`),
  CONSTRAINT `esr_households_mentor_supervisor_id_4584828a_fk_esr_mento` FOREIGN KEY (`mentor_supervisor_id`) REFERENCES `esr_mentor_supervisors` (`id`),
  CONSTRAINT `esr_households_village_id_e0e25ae8_fk_esr_villages_id` FOREIGN KEY (`village_id`) REFERENCES `esr_villages` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `esr_households`
--

LOCK TABLES `esr_households` WRITE;
/*!40000 ALTER TABLE `esr_households` DISABLE KEYS */;
/*!40000 ALTER TABLE `esr_households` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `esr_import_logs`
--

DROP TABLE IF EXISTS `esr_import_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `esr_import_logs` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `batch_id` varchar(50) NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `total_records` int(11) NOT NULL,
  `successful` int(11) NOT NULL,
  `failed` int(11) NOT NULL,
  `duplicates` int(11) NOT NULL,
  `villages_created` int(11) NOT NULL,
  `mentors_created` int(11) NOT NULL,
  `supervisors_created` int(11) NOT NULL,
  `households_created` int(11) NOT NULL,
  `bm_cycles_created` int(11) NOT NULL,
  `status` varchar(30) NOT NULL,
  `error_summary` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`error_summary`)),
  `mentor_credentials` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`mentor_credentials`)),
  `supervisor_credentials` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`supervisor_credentials`)),
  `created_at` datetime(6) NOT NULL,
  `completed_at` datetime(6) DEFAULT NULL,
  `imported_by_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `batch_id` (`batch_id`),
  KEY `esr_import_logs_imported_by_id_03e997a3_fk_upg_users_id` (`imported_by_id`),
  CONSTRAINT `esr_import_logs_imported_by_id_03e997a3_fk_upg_users_id` FOREIGN KEY (`imported_by_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `esr_import_logs`
--

LOCK TABLES `esr_import_logs` WRITE;
/*!40000 ALTER TABLE `esr_import_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `esr_import_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `esr_locations`
--

DROP TABLE IF EXISTS `esr_locations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `esr_locations` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `code` varchar(20) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `ward_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `esr_locations_name_ward_id_8e0529ca_uniq` (`name`,`ward_id`),
  KEY `esr_locations_ward_id_0e200ba2_fk_esr_wards_id` (`ward_id`),
  KEY `esr_locations_name_54f76e0d` (`name`),
  CONSTRAINT `esr_locations_ward_id_0e200ba2_fk_esr_wards_id` FOREIGN KEY (`ward_id`) REFERENCES `esr_wards` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `esr_locations`
--

LOCK TABLES `esr_locations` WRITE;
/*!40000 ALTER TABLE `esr_locations` DISABLE KEYS */;
/*!40000 ALTER TABLE `esr_locations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `esr_mentor_assignments`
--

DROP TABLE IF EXISTS `esr_mentor_assignments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `esr_mentor_assignments` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `assigned_date` datetime(6) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `bm_cycle_id` bigint(20) NOT NULL,
  `village_id` bigint(20) NOT NULL,
  `mentor_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `esr_mentor_assignments_mentor_id_village_id_bm__dff43afa_uniq` (`mentor_id`,`village_id`,`bm_cycle_id`),
  KEY `esr_mentor_assignments_bm_cycle_id_3fcca70a_fk_esr_bm_cycles_id` (`bm_cycle_id`),
  KEY `esr_mentor_assignments_village_id_a78b4b08_fk_esr_villages_id` (`village_id`),
  CONSTRAINT `esr_mentor_assignmen_mentor_id_df29d5ef_fk_esr_mento` FOREIGN KEY (`mentor_id`) REFERENCES `esr_mentor_profiles` (`id`),
  CONSTRAINT `esr_mentor_assignments_bm_cycle_id_3fcca70a_fk_esr_bm_cycles_id` FOREIGN KEY (`bm_cycle_id`) REFERENCES `esr_bm_cycles` (`id`),
  CONSTRAINT `esr_mentor_assignments_village_id_a78b4b08_fk_esr_villages_id` FOREIGN KEY (`village_id`) REFERENCES `esr_villages` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `esr_mentor_assignments`
--

LOCK TABLES `esr_mentor_assignments` WRITE;
/*!40000 ALTER TABLE `esr_mentor_assignments` DISABLE KEYS */;
/*!40000 ALTER TABLE `esr_mentor_assignments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `esr_mentor_profiles`
--

DROP TABLE IF EXISTS `esr_mentor_profiles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `esr_mentor_profiles` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `employee_id` varchar(50) NOT NULL,
  `phone_secondary` varchar(20) NOT NULL,
  `profile_completed` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `supervisor_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`),
  KEY `esr_mentor_profiles_supervisor_id_73bb3957_fk_esr_mento` (`supervisor_id`),
  CONSTRAINT `esr_mentor_profiles_supervisor_id_73bb3957_fk_esr_mento` FOREIGN KEY (`supervisor_id`) REFERENCES `esr_mentor_supervisors` (`id`),
  CONSTRAINT `esr_mentor_profiles_user_id_4d5bc545_fk_upg_users_id` FOREIGN KEY (`user_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `esr_mentor_profiles`
--

LOCK TABLES `esr_mentor_profiles` WRITE;
/*!40000 ALTER TABLE `esr_mentor_profiles` DISABLE KEYS */;
/*!40000 ALTER TABLE `esr_mentor_profiles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `esr_mentor_supervisors`
--

DROP TABLE IF EXISTS `esr_mentor_supervisors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `esr_mentor_supervisors` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `employee_id` varchar(50) NOT NULL,
  `region` varchar(100) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`),
  CONSTRAINT `esr_mentor_supervisors_user_id_2c2816ac_fk_upg_users_id` FOREIGN KEY (`user_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `esr_mentor_supervisors`
--

LOCK TABLES `esr_mentor_supervisors` WRITE;
/*!40000 ALTER TABLE `esr_mentor_supervisors` DISABLE KEYS */;
/*!40000 ALTER TABLE `esr_mentor_supervisors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `esr_sub_locations`
--

DROP TABLE IF EXISTS `esr_sub_locations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `esr_sub_locations` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `code` varchar(20) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `location_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `esr_sub_locations_name_location_id_b2373000_uniq` (`name`,`location_id`),
  KEY `esr_sub_locations_location_id_7edda55f_fk_esr_locations_id` (`location_id`),
  KEY `esr_sub_locations_name_ea490133` (`name`),
  CONSTRAINT `esr_sub_locations_location_id_7edda55f_fk_esr_locations_id` FOREIGN KEY (`location_id`) REFERENCES `esr_locations` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `esr_sub_locations`
--

LOCK TABLES `esr_sub_locations` WRITE;
/*!40000 ALTER TABLE `esr_sub_locations` DISABLE KEYS */;
/*!40000 ALTER TABLE `esr_sub_locations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `esr_villages`
--

DROP TABLE IF EXISTS `esr_villages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `esr_villages` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `code` varchar(20) NOT NULL,
  `landmark` longtext NOT NULL,
  `community_leader_name` varchar(200) NOT NULL,
  `latitude` decimal(9,6) DEFAULT NULL,
  `longitude` decimal(9,6) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `core_village_id` bigint(20) DEFAULT NULL,
  `sub_location_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `esr_villages_name_sub_location_id_6ed5a42e_uniq` (`name`,`sub_location_id`),
  KEY `esr_villages_sub_location_id_5ac31681_fk_esr_sub_locations_id` (`sub_location_id`),
  KEY `esr_villages_core_village_id_c26ddb45_fk_upg_villages_id` (`core_village_id`),
  KEY `esr_villages_name_44f727e9` (`name`),
  CONSTRAINT `esr_villages_core_village_id_c26ddb45_fk_upg_villages_id` FOREIGN KEY (`core_village_id`) REFERENCES `upg_villages` (`id`),
  CONSTRAINT `esr_villages_sub_location_id_5ac31681_fk_esr_sub_locations_id` FOREIGN KEY (`sub_location_id`) REFERENCES `esr_sub_locations` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `esr_villages`
--

LOCK TABLES `esr_villages` WRITE;
/*!40000 ALTER TABLE `esr_villages` DISABLE KEYS */;
/*!40000 ALTER TABLE `esr_villages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `esr_wards`
--

DROP TABLE IF EXISTS `esr_wards`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `esr_wards` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `code` varchar(20) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `division_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `esr_wards_name_division_id_0d5ccc4c_uniq` (`name`,`division_id`),
  KEY `esr_wards_division_id_ac0bbffe_fk_esr_divisions_id` (`division_id`),
  KEY `esr_wards_name_19cbc39d` (`name`),
  CONSTRAINT `esr_wards_division_id_ac0bbffe_fk_esr_divisions_id` FOREIGN KEY (`division_id`) REFERENCES `esr_divisions` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `esr_wards`
--

LOCK TABLES `esr_wards` WRITE;
/*!40000 ALTER TABLE `esr_wards` DISABLE KEYS */;
/*!40000 ALTER TABLE `esr_wards` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `households_upgmilestone`
--

DROP TABLE IF EXISTS `households_upgmilestone`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `households_upgmilestone` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `milestone` varchar(20) NOT NULL,
  `status` varchar(20) NOT NULL,
  `target_date` date DEFAULT NULL,
  `completion_date` date DEFAULT NULL,
  `notes` longtext NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `completed_by_id` bigint(20) DEFAULT NULL,
  `household_program_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `households_upgmilestone_household_program_id_mil_f38a47f7_uniq` (`household_program_id`,`milestone`),
  KEY `households_upgmilestone_completed_by_id_89df16fb_fk_upg_users_id` (`completed_by_id`),
  CONSTRAINT `households_upgmilest_household_program_id_8c208495_fk_upg_house` FOREIGN KEY (`household_program_id`) REFERENCES `upg_household_programs` (`id`),
  CONSTRAINT `households_upgmilestone_completed_by_id_89df16fb_fk_upg_users_id` FOREIGN KEY (`completed_by_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `households_upgmilestone`
--

LOCK TABLES `households_upgmilestone` WRITE;
/*!40000 ALTER TABLE `households_upgmilestone` DISABLE KEYS */;
/*!40000 ALTER TABLE `households_upgmilestone` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `programs_program`
--

DROP TABLE IF EXISTS `programs_program`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `programs_program` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `name` varchar(200) NOT NULL,
  `description` longtext NOT NULL,
  `program_type` varchar(20) NOT NULL,
  `status` varchar(20) NOT NULL,
  `budget` decimal(12,2) DEFAULT NULL,
  `target_beneficiaries` int(10) unsigned NOT NULL CHECK (`target_beneficiaries` >= 0),
  `duration_months` int(10) unsigned NOT NULL CHECK (`duration_months` >= 0),
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `application_deadline` datetime(6) DEFAULT NULL,
  `county` varchar(100) NOT NULL,
  `sub_county` varchar(100) NOT NULL,
  `eligibility_criteria` longtext NOT NULL,
  `application_requirements` longtext NOT NULL,
  `is_accepting_applications` tinyint(1) NOT NULL,
  `requires_approval` tinyint(1) NOT NULL,
  `created_by_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`),
  KEY `programs_program_created_by_id_253669ce_fk_upg_users_id` (`created_by_id`),
  CONSTRAINT `programs_program_created_by_id_253669ce_fk_upg_users_id` FOREIGN KEY (`created_by_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `programs_program`
--

LOCK TABLES `programs_program` WRITE;
/*!40000 ALTER TABLE `programs_program` DISABLE KEYS */;
/*!40000 ALTER TABLE `programs_program` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `programs_programapplication`
--

DROP TABLE IF EXISTS `programs_programapplication`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `programs_programapplication` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `status` varchar(20) NOT NULL,
  `application_date` datetime(6) NOT NULL,
  `motivation_letter` longtext NOT NULL,
  `additional_notes` longtext NOT NULL,
  `review_date` datetime(6) DEFAULT NULL,
  `review_notes` longtext NOT NULL,
  `approval_date` datetime(6) DEFAULT NULL,
  `approved_by_id` bigint(20) DEFAULT NULL,
  `household_id` bigint(20) NOT NULL,
  `program_id` bigint(20) NOT NULL,
  `reviewed_by_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `programs_programapplicat_program_id_household_id_c9d61c10_uniq` (`program_id`,`household_id`),
  KEY `programs_programappl_approved_by_id_c7c4d77b_fk_upg_users` (`approved_by_id`),
  KEY `programs_programappl_household_id_78abe04b_fk_upg_house` (`household_id`),
  KEY `programs_programappl_reviewed_by_id_289c62cd_fk_upg_users` (`reviewed_by_id`),
  CONSTRAINT `programs_programappl_approved_by_id_c7c4d77b_fk_upg_users` FOREIGN KEY (`approved_by_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `programs_programappl_household_id_78abe04b_fk_upg_house` FOREIGN KEY (`household_id`) REFERENCES `upg_households` (`id`),
  CONSTRAINT `programs_programappl_program_id_15cb4ffb_fk_programs_` FOREIGN KEY (`program_id`) REFERENCES `programs_program` (`id`),
  CONSTRAINT `programs_programappl_reviewed_by_id_289c62cd_fk_upg_users` FOREIGN KEY (`reviewed_by_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `programs_programapplication`
--

LOCK TABLES `programs_programapplication` WRITE;
/*!40000 ALTER TABLE `programs_programapplication` DISABLE KEYS */;
/*!40000 ALTER TABLE `programs_programapplication` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `programs_programbeneficiary`
--

DROP TABLE IF EXISTS `programs_programbeneficiary`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `programs_programbeneficiary` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `participation_status` varchar(20) NOT NULL,
  `enrollment_date` date NOT NULL,
  `graduation_date` date DEFAULT NULL,
  `progress_notes` longtext NOT NULL,
  `benefits_received` decimal(10,2) NOT NULL,
  `household_id` bigint(20) NOT NULL,
  `program_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `programs_programbenefici_program_id_household_id_c616ccb3_uniq` (`program_id`,`household_id`),
  KEY `programs_programbene_household_id_d76e7bca_fk_upg_house` (`household_id`),
  CONSTRAINT `programs_programbene_household_id_d76e7bca_fk_upg_house` FOREIGN KEY (`household_id`) REFERENCES `upg_households` (`id`),
  CONSTRAINT `programs_programbene_program_id_b57f2ffd_fk_programs_` FOREIGN KEY (`program_id`) REFERENCES `programs_program` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `programs_programbeneficiary`
--

LOCK TABLES `programs_programbeneficiary` WRITE;
/*!40000 ALTER TABLE `programs_programbeneficiary` DISABLE KEYS */;
/*!40000 ALTER TABLE `programs_programbeneficiary` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `programs_programfieldassociate`
--

DROP TABLE IF EXISTS `programs_programfieldassociate`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `programs_programfieldassociate` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `status` varchar(20) NOT NULL,
  `assigned_at` datetime(6) NOT NULL,
  `notes` longtext NOT NULL,
  `notified` tinyint(1) NOT NULL,
  `notified_at` datetime(6) DEFAULT NULL,
  `assigned_by_id` bigint(20) DEFAULT NULL,
  `field_associate_id` bigint(20) NOT NULL,
  `program_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `programs_programfieldass_program_id_field_associa_a03191e8_uniq` (`program_id`,`field_associate_id`),
  KEY `programs_programfiel_assigned_by_id_e6199661_fk_upg_users` (`assigned_by_id`),
  KEY `programs_programfiel_field_associate_id_5d66b88c_fk_upg_users` (`field_associate_id`),
  CONSTRAINT `programs_programfiel_assigned_by_id_e6199661_fk_upg_users` FOREIGN KEY (`assigned_by_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `programs_programfiel_field_associate_id_5d66b88c_fk_upg_users` FOREIGN KEY (`field_associate_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `programs_programfiel_program_id_4911b8b6_fk_programs_` FOREIGN KEY (`program_id`) REFERENCES `programs_program` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `programs_programfieldassociate`
--

LOCK TABLES `programs_programfieldassociate` WRITE;
/*!40000 ALTER TABLE `programs_programfieldassociate` DISABLE KEYS */;
/*!40000 ALTER TABLE `programs_programfieldassociate` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `programs_programmentorassignment`
--

DROP TABLE IF EXISTS `programs_programmentorassignment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `programs_programmentorassignment` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `assigned_at` datetime(6) NOT NULL,
  `notes` longtext NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `assigned_by_id` bigint(20) DEFAULT NULL,
  `mentor_id` bigint(20) NOT NULL,
  `program_fa_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `programs_programmentoras_program_fa_id_mentor_id_717f8b3a_uniq` (`program_fa_id`,`mentor_id`),
  KEY `programs_programment_assigned_by_id_be748ebd_fk_upg_users` (`assigned_by_id`),
  KEY `programs_programment_mentor_id_56eeb204_fk_upg_users` (`mentor_id`),
  CONSTRAINT `programs_programment_assigned_by_id_be748ebd_fk_upg_users` FOREIGN KEY (`assigned_by_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `programs_programment_mentor_id_56eeb204_fk_upg_users` FOREIGN KEY (`mentor_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `programs_programment_program_fa_id_51ecc09f_fk_programs_` FOREIGN KEY (`program_fa_id`) REFERENCES `programs_programfieldassociate` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `programs_programmentorassignment`
--

LOCK TABLES `programs_programmentorassignment` WRITE;
/*!40000 ALTER TABLE `programs_programmentorassignment` DISABLE KEYS */;
/*!40000 ALTER TABLE `programs_programmentorassignment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `programs_programnotification`
--

DROP TABLE IF EXISTS `programs_programnotification`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `programs_programnotification` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `notification_type` varchar(30) NOT NULL,
  `title` varchar(200) NOT NULL,
  `message` longtext NOT NULL,
  `is_read` tinyint(1) NOT NULL,
  `read_at` datetime(6) DEFAULT NULL,
  `action_url` varchar(500) NOT NULL,
  `program_id` bigint(20) NOT NULL,
  `recipient_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `programs_programnoti_program_id_024e9511_fk_programs_` (`program_id`),
  KEY `programs_programnoti_recipient_id_c173b775_fk_upg_users` (`recipient_id`),
  CONSTRAINT `programs_programnoti_program_id_024e9511_fk_programs_` FOREIGN KEY (`program_id`) REFERENCES `programs_program` (`id`),
  CONSTRAINT `programs_programnoti_recipient_id_c173b775_fk_upg_users` FOREIGN KEY (`recipient_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `programs_programnotification`
--

LOCK TABLES `programs_programnotification` WRITE;
/*!40000 ALTER TABLE `programs_programnotification` DISABLE KEYS */;
/*!40000 ALTER TABLE `programs_programnotification` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_audit_logs`
--

DROP TABLE IF EXISTS `upg_audit_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_audit_logs` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `action` varchar(20) NOT NULL,
  `model_name` varchar(100) NOT NULL,
  `object_id` varchar(100) NOT NULL,
  `description` longtext NOT NULL,
  `ip_address` char(39) DEFAULT NULL,
  `timestamp` datetime(6) NOT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `upg_audit_logs_user_id_27065c48_fk_upg_users_id` (`user_id`),
  CONSTRAINT `upg_audit_logs_user_id_27065c48_fk_upg_users_id` FOREIGN KEY (`user_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_audit_logs`
--

LOCK TABLES `upg_audit_logs` WRITE;
/*!40000 ALTER TABLE `upg_audit_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_audit_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_bsg_loans`
--

DROP TABLE IF EXISTS `upg_bsg_loans`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_bsg_loans` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `loan_amount` decimal(10,2) NOT NULL,
  `interest_rate` decimal(5,2) NOT NULL,
  `total_due` decimal(10,2) NOT NULL,
  `amount_repaid` decimal(10,2) NOT NULL,
  `balance` decimal(10,2) NOT NULL,
  `loan_date` date NOT NULL,
  `due_date` date NOT NULL,
  `status` varchar(20) NOT NULL,
  `purpose` longtext NOT NULL,
  `notes` longtext NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `bsg_id` bigint(20) NOT NULL,
  `member_id` bigint(20) NOT NULL,
  `recorded_by_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `upg_bsg_loans_bsg_id_6c17a566_fk_upg_business_savings_groups_id` (`bsg_id`),
  KEY `upg_bsg_loans_member_id_a93699a8_fk_upg_bsg_members_id` (`member_id`),
  KEY `upg_bsg_loans_recorded_by_id_edb81511_fk_upg_users_id` (`recorded_by_id`),
  CONSTRAINT `upg_bsg_loans_bsg_id_6c17a566_fk_upg_business_savings_groups_id` FOREIGN KEY (`bsg_id`) REFERENCES `upg_business_savings_groups` (`id`),
  CONSTRAINT `upg_bsg_loans_member_id_a93699a8_fk_upg_bsg_members_id` FOREIGN KEY (`member_id`) REFERENCES `upg_bsg_members` (`id`),
  CONSTRAINT `upg_bsg_loans_recorded_by_id_edb81511_fk_upg_users_id` FOREIGN KEY (`recorded_by_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_bsg_loans`
--

LOCK TABLES `upg_bsg_loans` WRITE;
/*!40000 ALTER TABLE `upg_bsg_loans` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_bsg_loans` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_bsg_members`
--

DROP TABLE IF EXISTS `upg_bsg_members`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_bsg_members` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `role` varchar(20) NOT NULL,
  `joined_date` date NOT NULL,
  `total_savings` decimal(10,2) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `household_id` bigint(20) NOT NULL,
  `bsg_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `upg_bsg_members_bsg_id_household_id_aab09096_uniq` (`bsg_id`,`household_id`),
  KEY `upg_bsg_members_household_id_607d7e73_fk_upg_households_id` (`household_id`),
  KEY `upg_bsg_mem_role_81c8bd_idx` (`role`),
  KEY `upg_bsg_mem_is_acti_57f7db_idx` (`is_active`),
  CONSTRAINT `upg_bsg_members_bsg_id_f5d54ff8_fk_upg_busin` FOREIGN KEY (`bsg_id`) REFERENCES `upg_business_savings_groups` (`id`),
  CONSTRAINT `upg_bsg_members_household_id_607d7e73_fk_upg_households_id` FOREIGN KEY (`household_id`) REFERENCES `upg_households` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_bsg_members`
--

LOCK TABLES `upg_bsg_members` WRITE;
/*!40000 ALTER TABLE `upg_bsg_members` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_bsg_members` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_bsg_progress_surveys`
--

DROP TABLE IF EXISTS `upg_bsg_progress_surveys`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_bsg_progress_surveys` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `survey_date` date NOT NULL,
  `saving_last_month` decimal(10,2) NOT NULL,
  `month_recorded` date NOT NULL,
  `attendance_this_meeting` int(11) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `surveyor_id` bigint(20) DEFAULT NULL,
  `bsg_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `upg_bsg_progress_surveys_surveyor_id_dd7dfc4a_fk_upg_users_id` (`surveyor_id`),
  KEY `upg_bsg_progress_sur_bsg_id_64f41680_fk_upg_busin` (`bsg_id`),
  CONSTRAINT `upg_bsg_progress_sur_bsg_id_64f41680_fk_upg_busin` FOREIGN KEY (`bsg_id`) REFERENCES `upg_business_savings_groups` (`id`),
  CONSTRAINT `upg_bsg_progress_surveys_surveyor_id_dd7dfc4a_fk_upg_users_id` FOREIGN KEY (`surveyor_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_bsg_progress_surveys`
--

LOCK TABLES `upg_bsg_progress_surveys` WRITE;
/*!40000 ALTER TABLE `upg_bsg_progress_surveys` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_bsg_progress_surveys` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_business_group_members`
--

DROP TABLE IF EXISTS `upg_business_group_members`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_business_group_members` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `role` varchar(20) NOT NULL,
  `joined_date` date NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `business_group_id` bigint(20) NOT NULL,
  `household_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `upg_business_group_membe_business_group_id_househ_5b319609_uniq` (`business_group_id`,`household_id`),
  KEY `upg_business_group_m_household_id_58a3801c_fk_upg_house` (`household_id`),
  CONSTRAINT `upg_business_group_m_business_group_id_50019777_fk_upg_busin` FOREIGN KEY (`business_group_id`) REFERENCES `upg_business_groups` (`id`),
  CONSTRAINT `upg_business_group_m_household_id_58a3801c_fk_upg_house` FOREIGN KEY (`household_id`) REFERENCES `upg_households` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_business_group_members`
--

LOCK TABLES `upg_business_group_members` WRITE;
/*!40000 ALTER TABLE `upg_business_group_members` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_business_group_members` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_business_groups`
--

DROP TABLE IF EXISTS `upg_business_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_business_groups` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `current_business_health` varchar(10) NOT NULL,
  `participation_status` varchar(20) NOT NULL,
  `group_size` int(11) NOT NULL,
  `business_type` varchar(20) NOT NULL,
  `business_type_detail` varchar(100) NOT NULL,
  `formation_date` date NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `program_id` bigint(20) NOT NULL,
  `created_by_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `upg_business_groups_program_id_e7ac634a_fk_upg_programs_id` (`program_id`),
  KEY `upg_business_groups_created_by_id_83f954c9_fk_upg_users_id` (`created_by_id`),
  CONSTRAINT `upg_business_groups_created_by_id_83f954c9_fk_upg_users_id` FOREIGN KEY (`created_by_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `upg_business_groups_program_id_e7ac634a_fk_upg_programs_id` FOREIGN KEY (`program_id`) REFERENCES `upg_programs` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_business_groups`
--

LOCK TABLES `upg_business_groups` WRITE;
/*!40000 ALTER TABLE `upg_business_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_business_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_business_mentor_cycles`
--

DROP TABLE IF EXISTS `upg_business_mentor_cycles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_business_mentor_cycles` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `bm_cycle_name` varchar(100) NOT NULL,
  `field_associate` varchar(100) NOT NULL,
  `cycle` varchar(20) NOT NULL,
  `project` varchar(100) NOT NULL,
  `office` varchar(100) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `business_mentor_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `bm_cycle_name` (`bm_cycle_name`),
  KEY `upg_business_mentor__business_mentor_id_557704c3_fk_upg_mento` (`business_mentor_id`),
  CONSTRAINT `upg_business_mentor__business_mentor_id_557704c3_fk_upg_mento` FOREIGN KEY (`business_mentor_id`) REFERENCES `upg_mentors` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_business_mentor_cycles`
--

LOCK TABLES `upg_business_mentor_cycles` WRITE;
/*!40000 ALTER TABLE `upg_business_mentor_cycles` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_business_mentor_cycles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_business_progress_surveys`
--

DROP TABLE IF EXISTS `upg_business_progress_surveys`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_business_progress_surveys` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `survey_date` date NOT NULL,
  `grant_value` decimal(10,2) NOT NULL,
  `grant_used` decimal(10,2) NOT NULL,
  `profit` decimal(10,2) NOT NULL,
  `business_inputs` longtext NOT NULL,
  `business_inventory` longtext NOT NULL,
  `business_cash` decimal(10,2) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `business_group_id` bigint(20) NOT NULL,
  `surveyor_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `upg_business_progres_business_group_id_3ecd9c9b_fk_upg_busin` (`business_group_id`),
  KEY `upg_business_progres_surveyor_id_c071f029_fk_upg_users` (`surveyor_id`),
  CONSTRAINT `upg_business_progres_business_group_id_3ecd9c9b_fk_upg_busin` FOREIGN KEY (`business_group_id`) REFERENCES `upg_business_groups` (`id`),
  CONSTRAINT `upg_business_progres_surveyor_id_c071f029_fk_upg_users` FOREIGN KEY (`surveyor_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_business_progress_surveys`
--

LOCK TABLES `upg_business_progress_surveys` WRITE;
/*!40000 ALTER TABLE `upg_business_progress_surveys` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_business_progress_surveys` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_business_savings_groups`
--

DROP TABLE IF EXISTS `upg_business_savings_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_business_savings_groups` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `members_count` int(11) NOT NULL,
  `savings_to_date` decimal(12,2) NOT NULL,
  `formation_date` date NOT NULL,
  `meeting_day` varchar(20) NOT NULL,
  `meeting_location` varchar(100) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `target_members` int(11) NOT NULL,
  `savings_frequency` varchar(20) NOT NULL,
  `created_by_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `upg_business_savings_created_by_id_993e1744_fk_upg_users` (`created_by_id`),
  CONSTRAINT `upg_business_savings_created_by_id_993e1744_fk_upg_users` FOREIGN KEY (`created_by_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_business_savings_groups`
--

LOCK TABLES `upg_business_savings_groups` WRITE;
/*!40000 ALTER TABLE `upg_business_savings_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_business_savings_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_business_savings_groups_business_groups`
--

DROP TABLE IF EXISTS `upg_business_savings_groups_business_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_business_savings_groups_business_groups` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `businesssavingsgroup_id` bigint(20) NOT NULL,
  `businessgroup_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `upg_business_savings_gro_businesssavingsgroup_id__60f186f4_uniq` (`businesssavingsgroup_id`,`businessgroup_id`),
  KEY `upg_business_savings_businessgroup_id_b147c9b2_fk_upg_busin` (`businessgroup_id`),
  CONSTRAINT `upg_business_savings_businessgroup_id_b147c9b2_fk_upg_busin` FOREIGN KEY (`businessgroup_id`) REFERENCES `upg_business_groups` (`id`),
  CONSTRAINT `upg_business_savings_businesssavingsgroup_cf3af1fd_fk_upg_busin` FOREIGN KEY (`businesssavingsgroup_id`) REFERENCES `upg_business_savings_groups` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_business_savings_groups_business_groups`
--

LOCK TABLES `upg_business_savings_groups_business_groups` WRITE;
/*!40000 ALTER TABLE `upg_business_savings_groups_business_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_business_savings_groups_business_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_counties`
--

DROP TABLE IF EXISTS `upg_counties`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_counties` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `country` varchar(50) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_counties`
--

LOCK TABLES `upg_counties` WRITE;
/*!40000 ALTER TABLE `upg_counties` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_counties` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_custom_roles`
--

DROP TABLE IF EXISTS `upg_custom_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_custom_roles` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` longtext NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `permissions` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`permissions`)),
  `dashboard_type` varchar(20) NOT NULL,
  `geographic_scope` varchar(20) NOT NULL,
  `allowed_subcounties` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`allowed_subcounties`)),
  `allowed_county` varchar(100) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `created_by_id` bigint(20) DEFAULT NULL,
  `updated_by_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`),
  KEY `upg_custom_roles_created_by_id_554deed1_fk_upg_users_id` (`created_by_id`),
  KEY `upg_custom_roles_updated_by_id_a6e63396_fk_upg_users_id` (`updated_by_id`),
  CONSTRAINT `upg_custom_roles_created_by_id_554deed1_fk_upg_users_id` FOREIGN KEY (`created_by_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `upg_custom_roles_updated_by_id_a6e63396_fk_upg_users_id` FOREIGN KEY (`updated_by_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_custom_roles`
--

LOCK TABLES `upg_custom_roles` WRITE;
/*!40000 ALTER TABLE `upg_custom_roles` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_custom_roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_custom_roles_allowed_villages`
--

DROP TABLE IF EXISTS `upg_custom_roles_allowed_villages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_custom_roles_allowed_villages` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `customrole_id` bigint(20) NOT NULL,
  `village_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `upg_custom_roles_allowed_customrole_id_village_id_cf6b4ff3_uniq` (`customrole_id`,`village_id`),
  KEY `upg_custom_roles_all_village_id_e82acae5_fk_upg_villa` (`village_id`),
  CONSTRAINT `upg_custom_roles_all_customrole_id_a62ba14d_fk_upg_custo` FOREIGN KEY (`customrole_id`) REFERENCES `upg_custom_roles` (`id`),
  CONSTRAINT `upg_custom_roles_all_village_id_e82acae5_fk_upg_villa` FOREIGN KEY (`village_id`) REFERENCES `upg_villages` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_custom_roles_allowed_villages`
--

LOCK TABLES `upg_custom_roles_allowed_villages` WRITE;
/*!40000 ALTER TABLE `upg_custom_roles_allowed_villages` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_custom_roles_allowed_villages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_enrollment_applications`
--

DROP TABLE IF EXISTS `upg_enrollment_applications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_enrollment_applications` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `application_id` varchar(50) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `middle_name` varchar(100) DEFAULT NULL,
  `last_name` varchar(100) NOT NULL,
  `id_number` varchar(20) NOT NULL,
  `phone_number` varchar(20) NOT NULL,
  `application_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`application_data`)),
  `status` varchar(20) NOT NULL,
  `current_step` varchar(50) DEFAULT NULL,
  `screening_score` double DEFAULT NULL,
  `screening_passed` tinyint(1) DEFAULT NULL,
  `screening_date` datetime(6) DEFAULT NULL,
  `screening_notes` longtext DEFAULT NULL,
  `id_validated` tinyint(1) DEFAULT NULL,
  `id_validation_date` datetime(6) DEFAULT NULL,
  `id_validation_response` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`id_validation_response`)),
  `phone_validated` tinyint(1) DEFAULT NULL,
  `phone_validation_date` datetime(6) DEFAULT NULL,
  `poverty_score` double DEFAULT NULL,
  `poverty_score_fetched_date` datetime(6) DEFAULT NULL,
  `approved` tinyint(1) DEFAULT NULL,
  `approved_date` datetime(6) DEFAULT NULL,
  `rejection_reason` longtext DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `approved_by_id` bigint(20) DEFAULT NULL,
  `household_id` bigint(20) DEFAULT NULL,
  `program_id` bigint(20) DEFAULT NULL,
  `submitted_by_id` bigint(20) DEFAULT NULL,
  `village_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `application_id` (`application_id`),
  KEY `upg_enrollment_appli_approved_by_id_c8bcabb3_fk_upg_users` (`approved_by_id`),
  KEY `upg_enrollment_appli_household_id_f3ea869a_fk_upg_house` (`household_id`),
  KEY `upg_enrollment_appli_program_id_f44d1259_fk_upg_progr` (`program_id`),
  KEY `upg_enrollment_appli_submitted_by_id_4a132516_fk_upg_users` (`submitted_by_id`),
  KEY `upg_enrollment_appli_village_id_e577c658_fk_upg_villa` (`village_id`),
  KEY `upg_enrollment_applications_id_number_7b8267e0` (`id_number`),
  KEY `upg_enrollment_applications_status_a35daecf` (`status`),
  CONSTRAINT `upg_enrollment_appli_approved_by_id_c8bcabb3_fk_upg_users` FOREIGN KEY (`approved_by_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `upg_enrollment_appli_household_id_f3ea869a_fk_upg_house` FOREIGN KEY (`household_id`) REFERENCES `upg_households` (`id`),
  CONSTRAINT `upg_enrollment_appli_program_id_f44d1259_fk_upg_progr` FOREIGN KEY (`program_id`) REFERENCES `upg_programs` (`id`),
  CONSTRAINT `upg_enrollment_appli_submitted_by_id_4a132516_fk_upg_users` FOREIGN KEY (`submitted_by_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `upg_enrollment_appli_village_id_e577c658_fk_upg_villa` FOREIGN KEY (`village_id`) REFERENCES `upg_villages` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_enrollment_applications`
--

LOCK TABLES `upg_enrollment_applications` WRITE;
/*!40000 ALTER TABLE `upg_enrollment_applications` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_enrollment_applications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_esr_import_records`
--

DROP TABLE IF EXISTS `upg_esr_import_records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_esr_import_records` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `row_number` int(11) NOT NULL,
  `raw_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`raw_data`)),
  `mapped_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`mapped_data`)),
  `status` varchar(20) NOT NULL,
  `error_message` longtext NOT NULL,
  `created_object_type` varchar(100) NOT NULL,
  `created_object_id` varchar(100) NOT NULL,
  `processed_at` datetime(6) DEFAULT NULL,
  `esr_import_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `upg_esr_import_recor_esr_import_id_8ed86802_fk_upg_esr_i` (`esr_import_id`),
  CONSTRAINT `upg_esr_import_recor_esr_import_id_8ed86802_fk_upg_esr_i` FOREIGN KEY (`esr_import_id`) REFERENCES `upg_esr_imports` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_esr_import_records`
--

LOCK TABLES `upg_esr_import_records` WRITE;
/*!40000 ALTER TABLE `upg_esr_import_records` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_esr_import_records` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_esr_imports`
--

DROP TABLE IF EXISTS `upg_esr_imports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_esr_imports` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `file_name` varchar(255) NOT NULL,
  `file_path` varchar(100) NOT NULL,
  `import_type` varchar(20) NOT NULL,
  `status` varchar(20) NOT NULL,
  `total_records` int(11) NOT NULL,
  `successful_imports` int(11) NOT NULL,
  `failed_imports` int(11) NOT NULL,
  `error_log` longtext NOT NULL,
  `import_summary` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`import_summary`)),
  `started_at` datetime(6) NOT NULL,
  `completed_at` datetime(6) DEFAULT NULL,
  `imported_by_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `upg_esr_imports_imported_by_id_ace1ded2_fk_upg_users_id` (`imported_by_id`),
  CONSTRAINT `upg_esr_imports_imported_by_id_ace1ded2_fk_upg_users_id` FOREIGN KEY (`imported_by_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_esr_imports`
--

LOCK TABLES `upg_esr_imports` WRITE;
/*!40000 ALTER TABLE `upg_esr_imports` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_esr_imports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_form_assignment_mentors`
--

DROP TABLE IF EXISTS `upg_form_assignment_mentors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_form_assignment_mentors` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `assigned_at` datetime(6) NOT NULL,
  `instructions` longtext NOT NULL,
  `due_date` datetime(6) DEFAULT NULL,
  `status` varchar(20) NOT NULL,
  `assigned_by_fa_id` bigint(20) NOT NULL,
  `assignment_id` bigint(20) NOT NULL,
  `mentor_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `upg_form_assignment_ment_assignment_id_mentor_id_301ea12f_uniq` (`assignment_id`,`mentor_id`),
  KEY `upg_form_assignment__assigned_by_fa_id_c6b3cb8a_fk_upg_users` (`assigned_by_fa_id`),
  KEY `upg_form_assignment_mentors_mentor_id_3f51d9ec_fk_upg_users_id` (`mentor_id`),
  CONSTRAINT `upg_form_assignment__assigned_by_fa_id_c6b3cb8a_fk_upg_users` FOREIGN KEY (`assigned_by_fa_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `upg_form_assignment__assignment_id_80ff5c35_fk_upg_form_` FOREIGN KEY (`assignment_id`) REFERENCES `upg_form_assignments` (`id`),
  CONSTRAINT `upg_form_assignment_mentors_mentor_id_3f51d9ec_fk_upg_users_id` FOREIGN KEY (`mentor_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_form_assignment_mentors`
--

LOCK TABLES `upg_form_assignment_mentors` WRITE;
/*!40000 ALTER TABLE `upg_form_assignment_mentors` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_form_assignment_mentors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_form_assignments`
--

DROP TABLE IF EXISTS `upg_form_assignments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_form_assignments` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `assignment_type` varchar(30) NOT NULL,
  `title` varchar(200) NOT NULL,
  `instructions` longtext NOT NULL,
  `due_date` datetime(6) DEFAULT NULL,
  `priority` varchar(20) NOT NULL,
  `status` varchar(20) NOT NULL,
  `assigned_at` datetime(6) NOT NULL,
  `accepted_at` datetime(6) DEFAULT NULL,
  `completed_at` datetime(6) DEFAULT NULL,
  `target_villages` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`target_villages`)),
  `target_households` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`target_households`)),
  `target_business_groups` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`target_business_groups`)),
  `min_submissions_required` int(11) NOT NULL,
  `assigned_by_id` bigint(20) NOT NULL,
  `field_associate_id` bigint(20) DEFAULT NULL,
  `mentor_id` bigint(20) DEFAULT NULL,
  `form_template_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `upg_form_assignments_form_template_id_122da0c9_fk_upg_form_` (`form_template_id`),
  KEY `upg_form_assignments_assigned_by_id_fbfda15c_fk_upg_users_id` (`assigned_by_id`),
  KEY `upg_form_assignments_field_associate_id_d904608b_fk_upg_users_id` (`field_associate_id`),
  KEY `upg_form_assignments_mentor_id_685a1163_fk_upg_users_id` (`mentor_id`),
  CONSTRAINT `upg_form_assignments_assigned_by_id_fbfda15c_fk_upg_users_id` FOREIGN KEY (`assigned_by_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `upg_form_assignments_field_associate_id_d904608b_fk_upg_users_id` FOREIGN KEY (`field_associate_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `upg_form_assignments_form_template_id_122da0c9_fk_upg_form_` FOREIGN KEY (`form_template_id`) REFERENCES `upg_form_templates` (`id`),
  CONSTRAINT `upg_form_assignments_mentor_id_685a1163_fk_upg_users_id` FOREIGN KEY (`mentor_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_form_assignments`
--

LOCK TABLES `upg_form_assignments` WRITE;
/*!40000 ALTER TABLE `upg_form_assignments` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_form_assignments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_form_field_associates`
--

DROP TABLE IF EXISTS `upg_form_field_associates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_form_field_associates` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `status` varchar(20) NOT NULL,
  `notified` tinyint(1) NOT NULL,
  `notified_at` datetime(6) DEFAULT NULL,
  `instructions` longtext NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `assigned_by_id` bigint(20) DEFAULT NULL,
  `field_associate_id` bigint(20) NOT NULL,
  `form_template_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `upg_form_field_associate_form_template_id_field_a_17a4f5b9_uniq` (`form_template_id`,`field_associate_id`),
  KEY `upg_form_field_assoc_assigned_by_id_3e9815ae_fk_upg_users` (`assigned_by_id`),
  KEY `upg_form_field_assoc_field_associate_id_c55f55ae_fk_upg_users` (`field_associate_id`),
  CONSTRAINT `upg_form_field_assoc_assigned_by_id_3e9815ae_fk_upg_users` FOREIGN KEY (`assigned_by_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `upg_form_field_assoc_field_associate_id_c55f55ae_fk_upg_users` FOREIGN KEY (`field_associate_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `upg_form_field_assoc_form_template_id_e5ce533a_fk_upg_form_` FOREIGN KEY (`form_template_id`) REFERENCES `upg_form_templates` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_form_field_associates`
--

LOCK TABLES `upg_form_field_associates` WRITE;
/*!40000 ALTER TABLE `upg_form_field_associates` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_form_field_associates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_form_fields`
--

DROP TABLE IF EXISTS `upg_form_fields`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_form_fields` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `field_name` varchar(100) NOT NULL,
  `field_label` varchar(500) NOT NULL,
  `field_type` varchar(20) NOT NULL,
  `required` tinyint(1) NOT NULL,
  `help_text` varchar(500) NOT NULL,
  `placeholder` varchar(200) NOT NULL,
  `default_value` varchar(500) NOT NULL,
  `choices` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`choices`)),
  `min_length` int(11) DEFAULT NULL,
  `max_length` int(11) DEFAULT NULL,
  `min_value` decimal(10,2) DEFAULT NULL,
  `max_value` decimal(10,2) DEFAULT NULL,
  `validation_regex` varchar(500) NOT NULL,
  `order` int(11) NOT NULL,
  `show_if_field` varchar(100) NOT NULL,
  `show_if_value` varchar(200) NOT NULL,
  `form_template_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `upg_form_fields_form_template_id_40a62d34_fk_upg_form_` (`form_template_id`),
  CONSTRAINT `upg_form_fields_form_template_id_40a62d34_fk_upg_form_` FOREIGN KEY (`form_template_id`) REFERENCES `upg_form_templates` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_form_fields`
--

LOCK TABLES `upg_form_fields` WRITE;
/*!40000 ALTER TABLE `upg_form_fields` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_form_fields` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_form_mentor_assignments`
--

DROP TABLE IF EXISTS `upg_form_mentor_assignments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_form_mentor_assignments` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `notified` tinyint(1) NOT NULL,
  `notified_at` datetime(6) DEFAULT NULL,
  `instructions` longtext NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `assigned_by_id` bigint(20) DEFAULT NULL,
  `form_fa_id` bigint(20) NOT NULL,
  `mentor_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `upg_form_mentor_assignments_form_fa_id_mentor_id_436efcdf_uniq` (`form_fa_id`,`mentor_id`),
  KEY `upg_form_mentor_assi_assigned_by_id_d6ec498d_fk_upg_users` (`assigned_by_id`),
  KEY `upg_form_mentor_assignments_mentor_id_0f54b4c3_fk_upg_users_id` (`mentor_id`),
  CONSTRAINT `upg_form_mentor_assi_assigned_by_id_d6ec498d_fk_upg_users` FOREIGN KEY (`assigned_by_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `upg_form_mentor_assi_form_fa_id_2b5dfdba_fk_upg_form_` FOREIGN KEY (`form_fa_id`) REFERENCES `upg_form_field_associates` (`id`),
  CONSTRAINT `upg_form_mentor_assignments_mentor_id_0f54b4c3_fk_upg_users_id` FOREIGN KEY (`mentor_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_form_mentor_assignments`
--

LOCK TABLES `upg_form_mentor_assignments` WRITE;
/*!40000 ALTER TABLE `upg_form_mentor_assignments` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_form_mentor_assignments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_form_submissions`
--

DROP TABLE IF EXISTS `upg_form_submissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_form_submissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `submission_date` datetime(6) NOT NULL,
  `form_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`form_data`)),
  `photo_evidence` varchar(100) DEFAULT NULL,
  `document_attachment` varchar(100) DEFAULT NULL,
  `gps_latitude` decimal(9,6) DEFAULT NULL,
  `gps_longitude` decimal(9,6) DEFAULT NULL,
  `location_name` varchar(200) NOT NULL,
  `status` varchar(20) NOT NULL,
  `reviewed_at` datetime(6) DEFAULT NULL,
  `review_notes` longtext NOT NULL,
  `assignment_id` bigint(20) DEFAULT NULL,
  `business_group_id` bigint(20) DEFAULT NULL,
  `household_id` bigint(20) DEFAULT NULL,
  `reviewed_by_id` bigint(20) DEFAULT NULL,
  `submitted_by_id` bigint(20) NOT NULL,
  `form_template_id` bigint(20) NOT NULL,
  `data_source` varchar(20) NOT NULL,
  `kobo_submission_time` datetime(6) DEFAULT NULL,
  `kobo_submission_uuid` varchar(100) DEFAULT NULL,
  `matched_household_id` bigint(20) DEFAULT NULL,
  `validation_message` longtext NOT NULL,
  `validation_status` varchar(30) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kobo_submission_uuid` (`kobo_submission_uuid`),
  KEY `upg_form_submissions_business_group_id_80ff3154_fk_upg_busin` (`business_group_id`),
  KEY `upg_form_submissions_household_id_99e9a13c_fk_upg_households_id` (`household_id`),
  KEY `upg_form_submissions_reviewed_by_id_16af0880_fk_upg_users_id` (`reviewed_by_id`),
  KEY `upg_form_submissions_submitted_by_id_ef42e3cc_fk_upg_users_id` (`submitted_by_id`),
  KEY `upg_form_submissions_form_template_id_eb45eefd_fk_upg_form_` (`form_template_id`),
  KEY `upg_form_su_kobo_su_35efa7_idx` (`kobo_submission_uuid`),
  KEY `upg_form_su_data_so_38bbde_idx` (`data_source`),
  KEY `upg_form_submissions_assignment_id_a70d92f4_fk_upg_form_` (`assignment_id`),
  KEY `upg_form_submissions_matched_household_id_2453b121_fk_upg_house` (`matched_household_id`),
  CONSTRAINT `upg_form_submissions_assignment_id_a70d92f4_fk_upg_form_` FOREIGN KEY (`assignment_id`) REFERENCES `upg_form_assignments` (`id`),
  CONSTRAINT `upg_form_submissions_business_group_id_80ff3154_fk_upg_busin` FOREIGN KEY (`business_group_id`) REFERENCES `upg_business_groups` (`id`),
  CONSTRAINT `upg_form_submissions_form_template_id_eb45eefd_fk_upg_form_` FOREIGN KEY (`form_template_id`) REFERENCES `upg_form_templates` (`id`),
  CONSTRAINT `upg_form_submissions_household_id_99e9a13c_fk_upg_households_id` FOREIGN KEY (`household_id`) REFERENCES `upg_households` (`id`),
  CONSTRAINT `upg_form_submissions_matched_household_id_2453b121_fk_upg_house` FOREIGN KEY (`matched_household_id`) REFERENCES `upg_households` (`id`),
  CONSTRAINT `upg_form_submissions_reviewed_by_id_16af0880_fk_upg_users_id` FOREIGN KEY (`reviewed_by_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `upg_form_submissions_submitted_by_id_ef42e3cc_fk_upg_users_id` FOREIGN KEY (`submitted_by_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_form_submissions`
--

LOCK TABLES `upg_form_submissions` WRITE;
/*!40000 ALTER TABLE `upg_form_submissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_form_submissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_form_templates`
--

DROP TABLE IF EXISTS `upg_form_templates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_form_templates` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(200) NOT NULL,
  `description` longtext NOT NULL,
  `form_type` varchar(30) NOT NULL,
  `status` varchar(20) NOT NULL,
  `form_fields` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`form_fields`)),
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `allow_multiple_submissions` tinyint(1) NOT NULL,
  `require_photo_evidence` tinyint(1) NOT NULL,
  `require_gps_location` tinyint(1) NOT NULL,
  `auto_assign_to_mentors` tinyint(1) NOT NULL,
  `created_by_id` bigint(20) NOT NULL,
  `kobo_asset_uid` varchar(100) NOT NULL,
  `kobo_form_url` varchar(200) NOT NULL,
  `kobo_sync_status` varchar(20) NOT NULL,
  `kobo_version` int(11) NOT NULL,
  `last_sync_error` longtext NOT NULL,
  `last_synced_at` datetime(6) DEFAULT NULL,
  `sync_to_kobo` tinyint(1) NOT NULL,
  `field_mapping` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`field_mapping`)),
  `form_purpose` varchar(30) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `upg_form_templates_created_by_id_89efdb78_fk_upg_users_id` (`created_by_id`),
  KEY `upg_form_te_sync_to_0f1593_idx` (`sync_to_kobo`,`kobo_sync_status`),
  KEY `upg_form_te_kobo_as_618528_idx` (`kobo_asset_uid`),
  CONSTRAINT `upg_form_templates_created_by_id_89efdb78_fk_upg_users_id` FOREIGN KEY (`created_by_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_form_templates`
--

LOCK TABLES `upg_form_templates` WRITE;
/*!40000 ALTER TABLE `upg_form_templates` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_form_templates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_grant_field_associates`
--

DROP TABLE IF EXISTS `upg_grant_field_associates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_grant_field_associates` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `assigned_at` datetime(6) NOT NULL,
  `status` varchar(20) NOT NULL,
  `notified` tinyint(1) NOT NULL,
  `notes` longtext NOT NULL,
  `assigned_by_id` bigint(20) DEFAULT NULL,
  `field_associate_id` bigint(20) NOT NULL,
  `grant_program_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `upg_grant_field_associat_grant_program_id_field_a_fd68c098_uniq` (`grant_program_id`,`field_associate_id`),
  KEY `upg_grant_field_asso_assigned_by_id_edefe6c4_fk_upg_users` (`assigned_by_id`),
  KEY `upg_grant_field_asso_field_associate_id_6c1deecf_fk_upg_users` (`field_associate_id`),
  CONSTRAINT `upg_grant_field_asso_assigned_by_id_edefe6c4_fk_upg_users` FOREIGN KEY (`assigned_by_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `upg_grant_field_asso_field_associate_id_6c1deecf_fk_upg_users` FOREIGN KEY (`field_associate_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `upg_grant_field_asso_grant_program_id_754fc840_fk_upg_grant` FOREIGN KEY (`grant_program_id`) REFERENCES `upg_grant_programs` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_grant_field_associates`
--

LOCK TABLES `upg_grant_field_associates` WRITE;
/*!40000 ALTER TABLE `upg_grant_field_associates` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_grant_field_associates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_grant_mentor_assignments`
--

DROP TABLE IF EXISTS `upg_grant_mentor_assignments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_grant_mentor_assignments` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `assigned_at` datetime(6) NOT NULL,
  `status` varchar(20) NOT NULL,
  `notified` tinyint(1) NOT NULL,
  `assigned_by_id` bigint(20) DEFAULT NULL,
  `grant_fa_id` bigint(20) NOT NULL,
  `mentor_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `upg_grant_mentor_assignments_grant_fa_id_mentor_id_de14c77a_uniq` (`grant_fa_id`,`mentor_id`),
  KEY `upg_grant_mentor_ass_assigned_by_id_bab02aee_fk_upg_users` (`assigned_by_id`),
  KEY `upg_grant_mentor_assignments_mentor_id_54cf78b3_fk_upg_users_id` (`mentor_id`),
  CONSTRAINT `upg_grant_mentor_ass_assigned_by_id_bab02aee_fk_upg_users` FOREIGN KEY (`assigned_by_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `upg_grant_mentor_ass_grant_fa_id_62981ddb_fk_upg_grant` FOREIGN KEY (`grant_fa_id`) REFERENCES `upg_grant_field_associates` (`id`),
  CONSTRAINT `upg_grant_mentor_assignments_mentor_id_54cf78b3_fk_upg_users_id` FOREIGN KEY (`mentor_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_grant_mentor_assignments`
--

LOCK TABLES `upg_grant_mentor_assignments` WRITE;
/*!40000 ALTER TABLE `upg_grant_mentor_assignments` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_grant_mentor_assignments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_grant_programs`
--

DROP TABLE IF EXISTS `upg_grant_programs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_grant_programs` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `name` varchar(200) NOT NULL,
  `description` longtext NOT NULL,
  `grant_type` varchar(30) NOT NULL,
  `total_budget` decimal(12,2) NOT NULL,
  `max_amount_per_beneficiary` decimal(10,2) NOT NULL,
  `min_amount_per_beneficiary` decimal(10,2) NOT NULL,
  `application_start_date` date DEFAULT NULL,
  `application_end_date` date DEFAULT NULL,
  `status` varchar(20) NOT NULL,
  `created_by_id` bigint(20) DEFAULT NULL,
  `program_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `upg_grant_programs_created_by_id_a25209fe_fk_upg_users_id` (`created_by_id`),
  KEY `upg_grant_programs_program_id_0ed15578_fk_programs_program_id` (`program_id`),
  CONSTRAINT `upg_grant_programs_created_by_id_a25209fe_fk_upg_users_id` FOREIGN KEY (`created_by_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `upg_grant_programs_program_id_0ed15578_fk_programs_program_id` FOREIGN KEY (`program_id`) REFERENCES `programs_program` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_grant_programs`
--

LOCK TABLES `upg_grant_programs` WRITE;
/*!40000 ALTER TABLE `upg_grant_programs` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_grant_programs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_grants_grantdisbursement`
--

DROP TABLE IF EXISTS `upg_grants_grantdisbursement`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_grants_grantdisbursement` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `disbursement_type` varchar(20) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `disbursement_date` date NOT NULL,
  `method` varchar(20) NOT NULL,
  `reference_number` varchar(100) NOT NULL,
  `recipient_name` varchar(100) NOT NULL,
  `recipient_contact` varchar(50) NOT NULL,
  `notes` longtext NOT NULL,
  `processed_by_id` bigint(20) NOT NULL,
  `pr_grant_id` bigint(20) DEFAULT NULL,
  `sb_grant_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `upg_grants_grantdisb_processed_by_id_a1ae0ba4_fk_upg_users` (`processed_by_id`),
  KEY `upg_grants_grantdisb_pr_grant_id_54a299de_fk_upg_grant` (`pr_grant_id`),
  KEY `upg_grants_grantdisb_sb_grant_id_69f07892_fk_upg_grant` (`sb_grant_id`),
  CONSTRAINT `upg_grants_grantdisb_pr_grant_id_54a299de_fk_upg_grant` FOREIGN KEY (`pr_grant_id`) REFERENCES `upg_grants_prgrant` (`id`),
  CONSTRAINT `upg_grants_grantdisb_processed_by_id_a1ae0ba4_fk_upg_users` FOREIGN KEY (`processed_by_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `upg_grants_grantdisb_sb_grant_id_69f07892_fk_upg_grant` FOREIGN KEY (`sb_grant_id`) REFERENCES `upg_grants_sbgrant` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_grants_grantdisbursement`
--

LOCK TABLES `upg_grants_grantdisbursement` WRITE;
/*!40000 ALTER TABLE `upg_grants_grantdisbursement` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_grants_grantdisbursement` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_grants_prgrant`
--

DROP TABLE IF EXISTS `upg_grants_prgrant`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_grants_prgrant` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `grant_amount` decimal(10,2) NOT NULL,
  `application_date` date NOT NULL,
  `status` varchar(20) NOT NULL,
  `performance_score` int(11) DEFAULT NULL,
  `performance_rating` varchar(20) NOT NULL,
  `performance_assessment` longtext NOT NULL,
  `revenue_generated` decimal(10,2) DEFAULT NULL,
  `jobs_created` int(10) unsigned NOT NULL CHECK (`jobs_created` >= 0),
  `savings_accumulated` decimal(10,2) DEFAULT NULL,
  `assessment_date` date DEFAULT NULL,
  `approval_date` date DEFAULT NULL,
  `disbursement_date` date DEFAULT NULL,
  `approved_by_id` bigint(20) DEFAULT NULL,
  `assessed_by_id` bigint(20) DEFAULT NULL,
  `business_group_id` bigint(20) DEFAULT NULL,
  `disbursed_by_id` bigint(20) DEFAULT NULL,
  `program_id` bigint(20) NOT NULL,
  `sb_grant_id` bigint(20) NOT NULL,
  `household_id` bigint(20) DEFAULT NULL,
  `savings_group_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `sb_grant_id` (`sb_grant_id`),
  UNIQUE KEY `business_group_id` (`business_group_id`),
  KEY `upg_grants_prgrant_approved_by_id_39f742a3_fk_upg_users_id` (`approved_by_id`),
  KEY `upg_grants_prgrant_assessed_by_id_2b8e4ae9_fk_upg_users_id` (`assessed_by_id`),
  KEY `upg_grants_prgrant_disbursed_by_id_403c3452_fk_upg_users_id` (`disbursed_by_id`),
  KEY `upg_grants_prgrant_program_id_f86e6bbe_fk_programs_program_id` (`program_id`),
  KEY `upg_grants_prgrant_household_id_ab8a313b_fk_upg_households_id` (`household_id`),
  KEY `upg_grants_prgrant_savings_group_id_35ff2b87_fk_upg_busin` (`savings_group_id`),
  CONSTRAINT `upg_grants_prgrant_approved_by_id_39f742a3_fk_upg_users_id` FOREIGN KEY (`approved_by_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `upg_grants_prgrant_assessed_by_id_2b8e4ae9_fk_upg_users_id` FOREIGN KEY (`assessed_by_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `upg_grants_prgrant_business_group_id_9552caee_fk_upg_busin` FOREIGN KEY (`business_group_id`) REFERENCES `upg_business_groups` (`id`),
  CONSTRAINT `upg_grants_prgrant_disbursed_by_id_403c3452_fk_upg_users_id` FOREIGN KEY (`disbursed_by_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `upg_grants_prgrant_household_id_ab8a313b_fk_upg_households_id` FOREIGN KEY (`household_id`) REFERENCES `upg_households` (`id`),
  CONSTRAINT `upg_grants_prgrant_program_id_f86e6bbe_fk_programs_program_id` FOREIGN KEY (`program_id`) REFERENCES `programs_program` (`id`),
  CONSTRAINT `upg_grants_prgrant_savings_group_id_35ff2b87_fk_upg_busin` FOREIGN KEY (`savings_group_id`) REFERENCES `upg_business_savings_groups` (`id`),
  CONSTRAINT `upg_grants_prgrant_sb_grant_id_5e0732d6_fk_upg_grants_sbgrant_id` FOREIGN KEY (`sb_grant_id`) REFERENCES `upg_grants_sbgrant` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_grants_prgrant`
--

LOCK TABLES `upg_grants_prgrant` WRITE;
/*!40000 ALTER TABLE `upg_grants_prgrant` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_grants_prgrant` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_grants_sbgrant`
--

DROP TABLE IF EXISTS `upg_grants_sbgrant`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_grants_sbgrant` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `application_date` date NOT NULL,
  `status` varchar(20) NOT NULL,
  `disbursement_status` varchar(20) NOT NULL,
  `business_plan` longtext NOT NULL,
  `projected_income` decimal(10,2) DEFAULT NULL,
  `review_date` date DEFAULT NULL,
  `review_notes` longtext NOT NULL,
  `approval_date` date DEFAULT NULL,
  `disbursement_date` date DEFAULT NULL,
  `disbursed_amount` decimal(10,2) NOT NULL,
  `utilization_report` longtext NOT NULL,
  `utilization_date` date DEFAULT NULL,
  `approved_by_id` bigint(20) DEFAULT NULL,
  `business_group_id` bigint(20) DEFAULT NULL,
  `disbursed_by_id` bigint(20) DEFAULT NULL,
  `program_id` bigint(20) NOT NULL,
  `reviewed_by_id` bigint(20) DEFAULT NULL,
  `base_grant_amount` decimal(10,2) NOT NULL,
  `business_type_factor` decimal(3,2) NOT NULL,
  `calculated_grant_amount` decimal(10,2) DEFAULT NULL,
  `final_grant_amount` decimal(10,2) DEFAULT NULL,
  `group_size_factor` decimal(3,2) NOT NULL,
  `location_factor` decimal(3,2) NOT NULL,
  `monthly_expenses` decimal(10,2) DEFAULT NULL,
  `performance_factor` decimal(3,2) NOT NULL,
  `startup_costs` decimal(10,2) DEFAULT NULL,
  `household_id` bigint(20) DEFAULT NULL,
  `submitted_by_id` bigint(20) DEFAULT NULL,
  `savings_group_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `business_group_id` (`business_group_id`),
  KEY `upg_grants_sbgrant_approved_by_id_f55344b8_fk_upg_users_id` (`approved_by_id`),
  KEY `upg_grants_sbgrant_disbursed_by_id_671068a6_fk_upg_users_id` (`disbursed_by_id`),
  KEY `upg_grants_sbgrant_program_id_42e37ce2_fk_programs_program_id` (`program_id`),
  KEY `upg_grants_sbgrant_reviewed_by_id_eb609ff5_fk_upg_users_id` (`reviewed_by_id`),
  KEY `upg_grants_sbgrant_household_id_b07fe64e_fk_upg_households_id` (`household_id`),
  KEY `upg_grants_sbgrant_submitted_by_id_4abd42ea_fk_upg_users_id` (`submitted_by_id`),
  KEY `upg_grants_sbgrant_savings_group_id_56488ec5_fk_upg_busin` (`savings_group_id`),
  CONSTRAINT `upg_grants_sbgrant_approved_by_id_f55344b8_fk_upg_users_id` FOREIGN KEY (`approved_by_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `upg_grants_sbgrant_business_group_id_0f33ae35_fk_upg_busin` FOREIGN KEY (`business_group_id`) REFERENCES `upg_business_groups` (`id`),
  CONSTRAINT `upg_grants_sbgrant_disbursed_by_id_671068a6_fk_upg_users_id` FOREIGN KEY (`disbursed_by_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `upg_grants_sbgrant_household_id_b07fe64e_fk_upg_households_id` FOREIGN KEY (`household_id`) REFERENCES `upg_households` (`id`),
  CONSTRAINT `upg_grants_sbgrant_program_id_42e37ce2_fk_programs_program_id` FOREIGN KEY (`program_id`) REFERENCES `programs_program` (`id`),
  CONSTRAINT `upg_grants_sbgrant_reviewed_by_id_eb609ff5_fk_upg_users_id` FOREIGN KEY (`reviewed_by_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `upg_grants_sbgrant_savings_group_id_56488ec5_fk_upg_busin` FOREIGN KEY (`savings_group_id`) REFERENCES `upg_business_savings_groups` (`id`),
  CONSTRAINT `upg_grants_sbgrant_submitted_by_id_4abd42ea_fk_upg_users_id` FOREIGN KEY (`submitted_by_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_grants_sbgrant`
--

LOCK TABLES `upg_grants_sbgrant` WRITE;
/*!40000 ALTER TABLE `upg_grants_sbgrant` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_grants_sbgrant` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_household_grant_applications`
--

DROP TABLE IF EXISTS `upg_household_grant_applications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_household_grant_applications` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `grant_type` varchar(30) NOT NULL,
  `requested_amount` decimal(10,2) NOT NULL,
  `approved_amount` decimal(10,2) DEFAULT NULL,
  `title` varchar(200) NOT NULL,
  `purpose` longtext NOT NULL,
  `business_plan` longtext NOT NULL,
  `expected_outcomes` longtext NOT NULL,
  `budget_breakdown` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`budget_breakdown`)),
  `supporting_documents` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`supporting_documents`)),
  `status` varchar(20) NOT NULL,
  `submission_date` datetime(6) DEFAULT NULL,
  `review_date` datetime(6) DEFAULT NULL,
  `review_notes` longtext NOT NULL,
  `review_score` int(11) DEFAULT NULL,
  `approval_date` datetime(6) DEFAULT NULL,
  `approval_notes` longtext NOT NULL,
  `disbursement_date` date DEFAULT NULL,
  `disbursed_amount` decimal(10,2) NOT NULL,
  `disbursement_method` varchar(50) NOT NULL,
  `disbursement_reference` varchar(100) NOT NULL,
  `utilization_report` longtext NOT NULL,
  `utilization_date` date DEFAULT NULL,
  `final_outcomes` longtext NOT NULL,
  `approved_by_id` bigint(20) DEFAULT NULL,
  `disbursed_by_id` bigint(20) DEFAULT NULL,
  `household_id` bigint(20) DEFAULT NULL,
  `program_id` bigint(20) DEFAULT NULL,
  `reviewed_by_id` bigint(20) DEFAULT NULL,
  `submitted_by_id` bigint(20) NOT NULL,
  `business_group_id` bigint(20) DEFAULT NULL,
  `savings_group_id` bigint(20) DEFAULT NULL,
  `grant_program_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `upg_household_grant__approved_by_id_19560a30_fk_upg_users` (`approved_by_id`),
  KEY `upg_household_grant__disbursed_by_id_30298205_fk_upg_users` (`disbursed_by_id`),
  KEY `upg_household_grant__reviewed_by_id_154084a1_fk_upg_users` (`reviewed_by_id`),
  KEY `upg_household_grant__submitted_by_id_7f01c3a6_fk_upg_users` (`submitted_by_id`),
  KEY `upg_household_grant__program_id_eb5c3528_fk_programs_` (`program_id`),
  KEY `upg_household_grant__business_group_id_6f7459eb_fk_upg_busin` (`business_group_id`),
  KEY `upg_household_grant__savings_group_id_c252682a_fk_upg_busin` (`savings_group_id`),
  KEY `upg_household_grant__household_id_97a60160_fk_upg_house` (`household_id`),
  KEY `upg_household_grant__grant_program_id_756e8659_fk_upg_grant` (`grant_program_id`),
  CONSTRAINT `upg_household_grant__approved_by_id_19560a30_fk_upg_users` FOREIGN KEY (`approved_by_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `upg_household_grant__business_group_id_6f7459eb_fk_upg_busin` FOREIGN KEY (`business_group_id`) REFERENCES `upg_business_groups` (`id`),
  CONSTRAINT `upg_household_grant__disbursed_by_id_30298205_fk_upg_users` FOREIGN KEY (`disbursed_by_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `upg_household_grant__grant_program_id_756e8659_fk_upg_grant` FOREIGN KEY (`grant_program_id`) REFERENCES `upg_grant_programs` (`id`),
  CONSTRAINT `upg_household_grant__household_id_97a60160_fk_upg_house` FOREIGN KEY (`household_id`) REFERENCES `upg_households` (`id`),
  CONSTRAINT `upg_household_grant__program_id_eb5c3528_fk_programs_` FOREIGN KEY (`program_id`) REFERENCES `programs_program` (`id`),
  CONSTRAINT `upg_household_grant__reviewed_by_id_154084a1_fk_upg_users` FOREIGN KEY (`reviewed_by_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `upg_household_grant__savings_group_id_c252682a_fk_upg_busin` FOREIGN KEY (`savings_group_id`) REFERENCES `upg_business_savings_groups` (`id`),
  CONSTRAINT `upg_household_grant__submitted_by_id_7f01c3a6_fk_upg_users` FOREIGN KEY (`submitted_by_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_household_grant_applications`
--

LOCK TABLES `upg_household_grant_applications` WRITE;
/*!40000 ALTER TABLE `upg_household_grant_applications` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_household_grant_applications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_household_members`
--

DROP TABLE IF EXISTS `upg_household_members`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_household_members` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `gender` varchar(10) NOT NULL,
  `age` int(11) NOT NULL,
  `relationship_to_head` varchar(20) NOT NULL,
  `education_level` varchar(20) NOT NULL,
  `is_program_participant` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `household_id` bigint(20) NOT NULL,
  `date_of_birth` date DEFAULT NULL,
  `first_name` varchar(100) NOT NULL,
  `id_number` varchar(50) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `middle_name` varchar(100) NOT NULL,
  `phone_number` varchar(15) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `upg_household_members_household_id_48e7b62d_fk_upg_households_id` (`household_id`),
  KEY `upg_househo_relatio_fd343b_idx` (`relationship_to_head`),
  KEY `upg_househo_gender_d759fe_idx` (`gender`),
  KEY `upg_househo_is_prog_7bbe27_idx` (`is_program_participant`),
  CONSTRAINT `upg_household_members_household_id_48e7b62d_fk_upg_households_id` FOREIGN KEY (`household_id`) REFERENCES `upg_households` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_household_members`
--

LOCK TABLES `upg_household_members` WRITE;
/*!40000 ALTER TABLE `upg_household_members` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_household_members` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_household_programs`
--

DROP TABLE IF EXISTS `upg_household_programs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_household_programs` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `participation_status` varchar(20) NOT NULL,
  `enrollment_date` date DEFAULT NULL,
  `graduation_date` date DEFAULT NULL,
  `dropout_date` date DEFAULT NULL,
  `dropout_reason` longtext NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `household_id` bigint(20) NOT NULL,
  `mentor_id` bigint(20) DEFAULT NULL,
  `program_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `upg_household_programs_household_id_program_id_c9133ff5_uniq` (`household_id`,`program_id`),
  KEY `upg_household_programs_mentor_id_89830b86_fk_upg_mentors_id` (`mentor_id`),
  KEY `upg_household_programs_program_id_963e4a71_fk_upg_programs_id` (`program_id`),
  CONSTRAINT `upg_household_progra_household_id_8b8a33ec_fk_upg_house` FOREIGN KEY (`household_id`) REFERENCES `upg_households` (`id`),
  CONSTRAINT `upg_household_programs_mentor_id_89830b86_fk_upg_mentors_id` FOREIGN KEY (`mentor_id`) REFERENCES `upg_mentors` (`id`),
  CONSTRAINT `upg_household_programs_program_id_963e4a71_fk_upg_programs_id` FOREIGN KEY (`program_id`) REFERENCES `upg_programs` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_household_programs`
--

LOCK TABLES `upg_household_programs` WRITE;
/*!40000 ALTER TABLE `upg_household_programs` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_household_programs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_household_surveys`
--

DROP TABLE IF EXISTS `upg_household_surveys`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_household_surveys` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `survey_type` varchar(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `survey_date` date NOT NULL,
  `income_level` varchar(50) NOT NULL,
  `assets_owned` longtext NOT NULL,
  `savings_amount` decimal(10,2) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `household_id` bigint(20) NOT NULL,
  `surveyor_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `upg_household_surveys_household_id_07a6aed2_fk_upg_households_id` (`household_id`),
  KEY `upg_household_surveys_surveyor_id_aef8497c_fk_upg_users_id` (`surveyor_id`),
  CONSTRAINT `upg_household_surveys_household_id_07a6aed2_fk_upg_households_id` FOREIGN KEY (`household_id`) REFERENCES `upg_households` (`id`),
  CONSTRAINT `upg_household_surveys_surveyor_id_aef8497c_fk_upg_users_id` FOREIGN KEY (`surveyor_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_household_surveys`
--

LOCK TABLES `upg_household_surveys` WRITE;
/*!40000 ALTER TABLE `upg_household_surveys` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_household_surveys` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_household_training_enrollments`
--

DROP TABLE IF EXISTS `upg_household_training_enrollments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_household_training_enrollments` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `enrolled_date` date NOT NULL,
  `enrollment_status` varchar(20) NOT NULL,
  `completion_date` date DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `household_id` bigint(20) NOT NULL,
  `training_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `household_id` (`household_id`),
  KEY `upg_household_traini_training_id_4cd13a46_fk_upg_train` (`training_id`),
  CONSTRAINT `upg_household_traini_household_id_01a70dd7_fk_upg_house` FOREIGN KEY (`household_id`) REFERENCES `upg_households` (`id`),
  CONSTRAINT `upg_household_traini_training_id_4cd13a46_fk_upg_train` FOREIGN KEY (`training_id`) REFERENCES `upg_trainings` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_household_training_enrollments`
--

LOCK TABLES `upg_household_training_enrollments` WRITE;
/*!40000 ALTER TABLE `upg_household_training_enrollments` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_household_training_enrollments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_households`
--

DROP TABLE IF EXISTS `upg_households`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_households` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `national_id` varchar(50) NOT NULL,
  `phone_number` varchar(15) NOT NULL,
  `disability` tinyint(1) NOT NULL,
  `gps_latitude` decimal(9,6) DEFAULT NULL,
  `gps_longitude` decimal(9,6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `village_id` bigint(20) NOT NULL,
  `assets` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`assets`)),
  `consent_given` tinyint(1) NOT NULL,
  `has_clean_water` tinyint(1) NOT NULL,
  `has_electricity` tinyint(1) NOT NULL,
  `location` varchar(200) NOT NULL,
  `monthly_income` decimal(10,2) DEFAULT NULL,
  `subcounty_id` bigint(20) DEFAULT NULL,
  `constituency` varchar(100) NOT NULL,
  `district` varchar(100) NOT NULL,
  `division` varchar(100) NOT NULL,
  `head_date_of_birth` date DEFAULT NULL,
  `head_first_name` varchar(100) NOT NULL,
  `head_id_number` varchar(50) NOT NULL,
  `head_last_name` varchar(100) NOT NULL,
  `head_middle_name` varchar(100) NOT NULL,
  `head_phone_number` varchar(15) NOT NULL,
  `location_name` varchar(100) NOT NULL,
  `sub_location` varchar(100) NOT NULL,
  `head_gender` varchar(10) NOT NULL,
  `assigned_mentor_id` bigint(20) DEFAULT NULL,
  `bm_cycle_id` bigint(20) DEFAULT NULL,
  `cooking_fuel` varchar(20) NOT NULL,
  `dwelling_risk` varchar(20) NOT NULL,
  `dwelling_tenure` varchar(20) NOT NULL,
  `floor_type` varchar(20) NOT NULL,
  `import_batch_id` varchar(100) NOT NULL,
  `imported_at` datetime(6) DEFAULT NULL,
  `imported_by_id` bigint(20) DEFAULT NULL,
  `landmark` varchar(200) NOT NULL,
  `lighting_fuel` varchar(20) NOT NULL,
  `main_caregiver` varchar(200) NOT NULL,
  `mentor_supervisor_id` bigint(20) DEFAULT NULL,
  `no_of_habitable_rooms` int(10) unsigned DEFAULT NULL CHECK (`no_of_habitable_rooms` >= 0),
  `notes` longtext NOT NULL,
  `roof_type` varchar(20) NOT NULL,
  `wall_type` varchar(20) NOT NULL,
  `waste_disposal` varchar(20) NOT NULL,
  `water_source` varchar(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `upg_households_subcounty_id_16bc4bac_fk_upg_subcounties_id` (`subcounty_id`),
  KEY `upg_househo_village_eb3cac_idx` (`village_id`),
  KEY `upg_househo_head_id_35d582_idx` (`head_id_number`),
  KEY `upg_househo_head_ph_75e6a6_idx` (`head_phone_number`),
  KEY `upg_househo_created_d57312_idx` (`created_at`),
  KEY `upg_households_assigned_mentor_id_56100930_fk_upg_mentors_id` (`assigned_mentor_id`),
  KEY `upg_households_bm_cycle_id_c6a8014c_fk_upg_busin` (`bm_cycle_id`),
  KEY `upg_households_imported_by_id_960e6a2b_fk_upg_users_id` (`imported_by_id`),
  KEY `upg_households_mentor_supervisor_id_6ad985d2_fk_upg_users_id` (`mentor_supervisor_id`),
  CONSTRAINT `upg_households_assigned_mentor_id_56100930_fk_upg_mentors_id` FOREIGN KEY (`assigned_mentor_id`) REFERENCES `upg_mentors` (`id`),
  CONSTRAINT `upg_households_bm_cycle_id_c6a8014c_fk_upg_busin` FOREIGN KEY (`bm_cycle_id`) REFERENCES `upg_business_mentor_cycles` (`id`),
  CONSTRAINT `upg_households_imported_by_id_960e6a2b_fk_upg_users_id` FOREIGN KEY (`imported_by_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `upg_households_mentor_supervisor_id_6ad985d2_fk_upg_users_id` FOREIGN KEY (`mentor_supervisor_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `upg_households_subcounty_id_16bc4bac_fk_upg_subcounties_id` FOREIGN KEY (`subcounty_id`) REFERENCES `upg_subcounties` (`id`),
  CONSTRAINT `upg_households_village_id_6cc70d1d_fk_upg_villages_id` FOREIGN KEY (`village_id`) REFERENCES `upg_villages` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_households`
--

LOCK TABLES `upg_households` WRITE;
/*!40000 ALTER TABLE `upg_households` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_households` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_kobo_sync_logs`
--

DROP TABLE IF EXISTS `upg_kobo_sync_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_kobo_sync_logs` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `sync_type` varchar(30) NOT NULL,
  `status` varchar(20) NOT NULL,
  `kobo_asset_uid` varchar(100) NOT NULL,
  `request_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`request_data`)),
  `response_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`response_data`)),
  `error_message` longtext NOT NULL,
  `started_at` datetime(6) NOT NULL,
  `completed_at` datetime(6) DEFAULT NULL,
  `duration_seconds` decimal(8,2) DEFAULT NULL,
  `form_template_id` bigint(20) DEFAULT NULL,
  `initiated_by_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `upg_kobo_sync_logs_form_template_id_94fcdaf8_fk_upg_form_` (`form_template_id`),
  KEY `upg_kobo_sync_logs_initiated_by_id_0cb86511_fk_upg_users_id` (`initiated_by_id`),
  KEY `upg_kobo_sy_sync_ty_76fd36_idx` (`sync_type`,`status`),
  KEY `upg_kobo_sy_started_5e6572_idx` (`started_at`),
  CONSTRAINT `upg_kobo_sync_logs_form_template_id_94fcdaf8_fk_upg_form_` FOREIGN KEY (`form_template_id`) REFERENCES `upg_form_templates` (`id`),
  CONSTRAINT `upg_kobo_sync_logs_initiated_by_id_0cb86511_fk_upg_users_id` FOREIGN KEY (`initiated_by_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_kobo_sync_logs`
--

LOCK TABLES `upg_kobo_sync_logs` WRITE;
/*!40000 ALTER TABLE `upg_kobo_sync_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_kobo_sync_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_kobo_webhook_logs`
--

DROP TABLE IF EXISTS `upg_kobo_webhook_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_kobo_webhook_logs` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `kobo_asset_uid` varchar(100) NOT NULL,
  `submission_uuid` varchar(100) NOT NULL,
  `raw_payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`raw_payload`)),
  `processed_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`processed_data`)),
  `status` varchar(20) NOT NULL,
  `error_message` longtext NOT NULL,
  `received_at` datetime(6) NOT NULL,
  `processed_at` datetime(6) DEFAULT NULL,
  `ip_address` char(39) DEFAULT NULL,
  `user_agent` varchar(500) NOT NULL,
  `form_submission_id` bigint(20) DEFAULT NULL,
  `form_template_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `submission_uuid` (`submission_uuid`),
  KEY `upg_kobo_webhook_log_form_submission_id_df000cb5_fk_upg_form_` (`form_submission_id`),
  KEY `upg_kobo_webhook_log_form_template_id_a4208664_fk_upg_form_` (`form_template_id`),
  KEY `upg_kobo_we_kobo_as_309037_idx` (`kobo_asset_uid`),
  KEY `upg_kobo_we_submiss_10759a_idx` (`submission_uuid`),
  KEY `upg_kobo_we_status_337a8f_idx` (`status`),
  CONSTRAINT `upg_kobo_webhook_log_form_submission_id_df000cb5_fk_upg_form_` FOREIGN KEY (`form_submission_id`) REFERENCES `upg_form_submissions` (`id`),
  CONSTRAINT `upg_kobo_webhook_log_form_template_id_a4208664_fk_upg_form_` FOREIGN KEY (`form_template_id`) REFERENCES `upg_form_templates` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_kobo_webhook_logs`
--

LOCK TABLES `upg_kobo_webhook_logs` WRITE;
/*!40000 ALTER TABLE `upg_kobo_webhook_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_kobo_webhook_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_loan_repayments`
--

DROP TABLE IF EXISTS `upg_loan_repayments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_loan_repayments` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `amount` decimal(10,2) NOT NULL,
  `repayment_date` date NOT NULL,
  `notes` longtext NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `loan_id` bigint(20) NOT NULL,
  `recorded_by_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `upg_loan_repayments_loan_id_71b68c5f_fk_upg_bsg_loans_id` (`loan_id`),
  KEY `upg_loan_repayments_recorded_by_id_d2d864a6_fk_upg_users_id` (`recorded_by_id`),
  CONSTRAINT `upg_loan_repayments_loan_id_71b68c5f_fk_upg_bsg_loans_id` FOREIGN KEY (`loan_id`) REFERENCES `upg_bsg_loans` (`id`),
  CONSTRAINT `upg_loan_repayments_recorded_by_id_d2d864a6_fk_upg_users_id` FOREIGN KEY (`recorded_by_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_loan_repayments`
--

LOCK TABLES `upg_loan_repayments` WRITE;
/*!40000 ALTER TABLE `upg_loan_repayments` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_loan_repayments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_mentoring_reports`
--

DROP TABLE IF EXISTS `upg_mentoring_reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_mentoring_reports` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `reporting_period` varchar(20) NOT NULL,
  `period_start` date NOT NULL,
  `period_end` date NOT NULL,
  `households_visited` int(11) NOT NULL,
  `phone_nudges_made` int(11) NOT NULL,
  `trainings_conducted` int(11) NOT NULL,
  `new_households_enrolled` int(11) NOT NULL,
  `key_activities` longtext NOT NULL,
  `challenges_faced` longtext NOT NULL,
  `successes_achieved` longtext NOT NULL,
  `next_period_plans` longtext NOT NULL,
  `submitted_date` datetime(6) NOT NULL,
  `mentor_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `upg_mentoring_reports_mentor_id_reporting_peri_c17f42c1_uniq` (`mentor_id`,`reporting_period`,`period_start`),
  CONSTRAINT `upg_mentoring_reports_mentor_id_5768f5be_fk_upg_users_id` FOREIGN KEY (`mentor_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_mentoring_reports`
--

LOCK TABLES `upg_mentoring_reports` WRITE;
/*!40000 ALTER TABLE `upg_mentoring_reports` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_mentoring_reports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_mentoring_visits`
--

DROP TABLE IF EXISTS `upg_mentoring_visits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_mentoring_visits` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `topic` varchar(200) NOT NULL,
  `visit_type` varchar(20) NOT NULL,
  `visit_date` datetime(6) DEFAULT NULL,
  `notes` longtext NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `household_id` bigint(20) NOT NULL,
  `mentor_id` bigint(20) NOT NULL,
  `action_items` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`action_items`)),
  `business_status` varchar(20) DEFAULT NULL,
  `challenges_faced` longtext NOT NULL,
  `completed` tinyint(1) NOT NULL,
  `duration_minutes` int(11) DEFAULT NULL,
  `income_estimate` double DEFAULT NULL,
  `latitude` double DEFAULT NULL,
  `location_description` varchar(200) DEFAULT NULL,
  `longitude` double DEFAULT NULL,
  `observations` longtext NOT NULL,
  `photo_urls` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`photo_urls`)),
  `program_id` bigint(20) DEFAULT NULL,
  `recommendations` longtext NOT NULL,
  `support_needed` longtext NOT NULL,
  `topics_discussed` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`topics_discussed`)),
  `updated_at` datetime(6) NOT NULL,
  `visit_id` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `visit_id` (`visit_id`),
  KEY `upg_mentoring_visits_program_id_a5ea7232_fk_upg_programs_id` (`program_id`),
  KEY `upg_mentori_visit_d_0fc713_idx` (`visit_date`),
  KEY `upg_mentori_househo_c8e58e_idx` (`household_id`),
  KEY `upg_mentori_mentor__be278f_idx` (`mentor_id`),
  KEY `upg_mentori_complet_3b24f3_idx` (`completed`),
  CONSTRAINT `upg_mentoring_visits_household_id_2995c5cc_fk_upg_households_id` FOREIGN KEY (`household_id`) REFERENCES `upg_households` (`id`),
  CONSTRAINT `upg_mentoring_visits_mentor_id_13ddcf66_fk_upg_users_id` FOREIGN KEY (`mentor_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `upg_mentoring_visits_program_id_a5ea7232_fk_upg_programs_id` FOREIGN KEY (`program_id`) REFERENCES `upg_programs` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_mentoring_visits`
--

LOCK TABLES `upg_mentoring_visits` WRITE;
/*!40000 ALTER TABLE `upg_mentoring_visits` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_mentoring_visits` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_mentors`
--

DROP TABLE IF EXISTS `upg_mentors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_mentors` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `country` varchar(50) NOT NULL,
  `office` varchar(100) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`),
  CONSTRAINT `upg_mentors_user_id_cffd4fd7_fk_upg_users_id` FOREIGN KEY (`user_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_mentors`
--

LOCK TABLES `upg_mentors` WRITE;
/*!40000 ALTER TABLE `upg_mentors` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_mentors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_password_reset_tokens`
--

DROP TABLE IF EXISTS `upg_password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_password_reset_tokens` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `token` varchar(100) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `used_at` datetime(6) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `token` (`token`),
  KEY `upg_password_reset_tokens_user_id_52d86a00_fk_upg_users_id` (`user_id`),
  CONSTRAINT `upg_password_reset_tokens_user_id_52d86a00_fk_upg_users_id` FOREIGN KEY (`user_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_password_reset_tokens`
--

LOCK TABLES `upg_password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `upg_password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_phone_nudges`
--

DROP TABLE IF EXISTS `upg_phone_nudges`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_phone_nudges` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `nudge_type` varchar(20) NOT NULL,
  `call_date` datetime(6) NOT NULL,
  `duration_minutes` int(11) NOT NULL,
  `notes` longtext NOT NULL,
  `successful_contact` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `household_id` bigint(20) NOT NULL,
  `mentor_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `upg_phone_nudges_household_id_a7c03071_fk_upg_households_id` (`household_id`),
  KEY `upg_phone_nudges_mentor_id_8be52532_fk_upg_users_id` (`mentor_id`),
  CONSTRAINT `upg_phone_nudges_household_id_a7c03071_fk_upg_households_id` FOREIGN KEY (`household_id`) REFERENCES `upg_households` (`id`),
  CONSTRAINT `upg_phone_nudges_mentor_id_8be52532_fk_upg_users_id` FOREIGN KEY (`mentor_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_phone_nudges`
--

LOCK TABLES `upg_phone_nudges` WRITE;
/*!40000 ALTER TABLE `upg_phone_nudges` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_phone_nudges` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_ppi`
--

DROP TABLE IF EXISTS `upg_ppi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_ppi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `eligibility_score` int(11) NOT NULL,
  `assessment_date` date NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `household_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `upg_ppi_household_id_12ea9f5f_fk_upg_households_id` (`household_id`),
  CONSTRAINT `upg_ppi_household_id_12ea9f5f_fk_upg_households_id` FOREIGN KEY (`household_id`) REFERENCES `upg_households` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_ppi`
--

LOCK TABLES `upg_ppi` WRITE;
/*!40000 ALTER TABLE `upg_ppi` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_ppi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_pr_grants`
--

DROP TABLE IF EXISTS `upg_pr_grants`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_pr_grants` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `business_type` varchar(20) NOT NULL,
  `funding_status` varchar(20) NOT NULL,
  `funded_date` date DEFAULT NULL,
  `grant_amount` decimal(10,2) NOT NULL,
  `leader_name` varchar(100) NOT NULL,
  `treasurer_name` varchar(100) NOT NULL,
  `secretary_name` varchar(100) NOT NULL,
  `business_type_detail` varchar(100) NOT NULL,
  `why_pr_qualified` longtext NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `business_group_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `upg_pr_grants_business_group_id_664374cf_fk_upg_busin` (`business_group_id`),
  CONSTRAINT `upg_pr_grants_business_group_id_664374cf_fk_upg_busin` FOREIGN KEY (`business_group_id`) REFERENCES `upg_business_groups` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_pr_grants`
--

LOCK TABLES `upg_pr_grants` WRITE;
/*!40000 ALTER TABLE `upg_pr_grants` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_pr_grants` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_programs`
--

DROP TABLE IF EXISTS `upg_programs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_programs` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `cycle` varchar(20) NOT NULL,
  `country` varchar(50) NOT NULL,
  `office` varchar(100) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `status` varchar(20) NOT NULL,
  `target_households` int(11) NOT NULL,
  `target_villages` int(11) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_programs`
--

LOCK TABLES `upg_programs` WRITE;
/*!40000 ALTER TABLE `upg_programs` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_programs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_reports`
--

DROP TABLE IF EXISTS `upg_reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_reports` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` longtext NOT NULL,
  `report_type` varchar(20) NOT NULL,
  `configuration` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`configuration`)),
  `is_active` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `created_by_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `upg_reports_created_by_id_c4f84c38_fk_upg_users_id` (`created_by_id`),
  CONSTRAINT `upg_reports_created_by_id_c4f84c38_fk_upg_users_id` FOREIGN KEY (`created_by_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_reports`
--

LOCK TABLES `upg_reports` WRITE;
/*!40000 ALTER TABLE `upg_reports` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_reports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_savings_records`
--

DROP TABLE IF EXISTS `upg_savings_records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_savings_records` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `amount` decimal(10,2) NOT NULL,
  `savings_date` date NOT NULL,
  `notes` longtext NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `bsg_id` bigint(20) NOT NULL,
  `member_id` bigint(20) NOT NULL,
  `recorded_by_id` bigint(20) DEFAULT NULL,
  `edit_history` longtext NOT NULL,
  `edited_at` datetime(6) DEFAULT NULL,
  `edited_by_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `upg_savings_records_bsg_id_17edbd13_fk_upg_busin` (`bsg_id`),
  KEY `upg_savings_records_member_id_d6f97bf8_fk_upg_bsg_members_id` (`member_id`),
  KEY `upg_savings_records_recorded_by_id_06e60797_fk_upg_users_id` (`recorded_by_id`),
  KEY `upg_savings_records_edited_by_id_3d42c655_fk_upg_users_id` (`edited_by_id`),
  CONSTRAINT `upg_savings_records_bsg_id_17edbd13_fk_upg_busin` FOREIGN KEY (`bsg_id`) REFERENCES `upg_business_savings_groups` (`id`),
  CONSTRAINT `upg_savings_records_edited_by_id_3d42c655_fk_upg_users_id` FOREIGN KEY (`edited_by_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `upg_savings_records_member_id_d6f97bf8_fk_upg_bsg_members_id` FOREIGN KEY (`member_id`) REFERENCES `upg_bsg_members` (`id`),
  CONSTRAINT `upg_savings_records_recorded_by_id_06e60797_fk_upg_users_id` FOREIGN KEY (`recorded_by_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_savings_records`
--

LOCK TABLES `upg_savings_records` WRITE;
/*!40000 ALTER TABLE `upg_savings_records` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_savings_records` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_sb_grants`
--

DROP TABLE IF EXISTS `upg_sb_grants`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_sb_grants` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `business_type` varchar(20) NOT NULL,
  `funding_status` varchar(20) NOT NULL,
  `funded_date` date DEFAULT NULL,
  `grant_amount` decimal(10,2) NOT NULL,
  `leader_name` varchar(100) NOT NULL,
  `treasurer_name` varchar(100) NOT NULL,
  `secretary_name` varchar(100) NOT NULL,
  `business_type_detail` varchar(100) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `business_group_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `upg_sb_grants_business_group_id_46143d3a_fk_upg_busin` (`business_group_id`),
  CONSTRAINT `upg_sb_grants_business_group_id_46143d3a_fk_upg_busin` FOREIGN KEY (`business_group_id`) REFERENCES `upg_business_groups` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_sb_grants`
--

LOCK TABLES `upg_sb_grants` WRITE;
/*!40000 ALTER TABLE `upg_sb_grants` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_sb_grants` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_session_attendance`
--

DROP TABLE IF EXISTS `upg_session_attendance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_session_attendance` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `attended` tinyint(1) NOT NULL,
  `arrival_time` time(6) DEFAULT NULL,
  `departure_time` time(6) DEFAULT NULL,
  `attendance_type` varchar(50) DEFAULT NULL,
  `assessment_score` double DEFAULT NULL,
  `assessment_passed` tinyint(1) DEFAULT NULL,
  `notes` longtext DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `household_id` bigint(20) NOT NULL,
  `recorded_by_id` bigint(20) DEFAULT NULL,
  `session_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `upg_session_attendance_session_id_household_id_5861319d_uniq` (`session_id`,`household_id`),
  KEY `upg_session_attendan_household_id_f9384036_fk_upg_house` (`household_id`),
  KEY `upg_session_attendance_recorded_by_id_0b67f1ef_fk_upg_users_id` (`recorded_by_id`),
  CONSTRAINT `upg_session_attendan_household_id_f9384036_fk_upg_house` FOREIGN KEY (`household_id`) REFERENCES `upg_households` (`id`),
  CONSTRAINT `upg_session_attendan_session_id_b648ef73_fk_upg_train` FOREIGN KEY (`session_id`) REFERENCES `upg_training_sessions` (`id`),
  CONSTRAINT `upg_session_attendance_recorded_by_id_0b67f1ef_fk_upg_users_id` FOREIGN KEY (`recorded_by_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_session_attendance`
--

LOCK TABLES `upg_session_attendance` WRITE;
/*!40000 ALTER TABLE `upg_session_attendance` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_session_attendance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_sms_logs`
--

DROP TABLE IF EXISTS `upg_sms_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_sms_logs` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `phone_number` varchar(20) NOT NULL,
  `message` longtext NOT NULL,
  `success` tinyint(1) NOT NULL,
  `provider` varchar(50) NOT NULL,
  `error_message` longtext NOT NULL,
  `sent_at` datetime(6) NOT NULL,
  `household_id` bigint(20) DEFAULT NULL,
  `mentor_id` bigint(20) DEFAULT NULL,
  `training_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `upg_sms_logs_household_id_e290baba_fk_upg_households_id` (`household_id`),
  KEY `upg_sms_logs_mentor_id_612d5d95_fk_upg_users_id` (`mentor_id`),
  KEY `upg_sms_logs_training_id_96ffe4f0_fk_upg_trainings_id` (`training_id`),
  CONSTRAINT `upg_sms_logs_household_id_e290baba_fk_upg_households_id` FOREIGN KEY (`household_id`) REFERENCES `upg_households` (`id`),
  CONSTRAINT `upg_sms_logs_mentor_id_612d5d95_fk_upg_users_id` FOREIGN KEY (`mentor_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `upg_sms_logs_training_id_96ffe4f0_fk_upg_trainings_id` FOREIGN KEY (`training_id`) REFERENCES `upg_trainings` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_sms_logs`
--

LOCK TABLES `upg_sms_logs` WRITE;
/*!40000 ALTER TABLE `upg_sms_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_sms_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_subcounties`
--

DROP TABLE IF EXISTS `upg_subcounties`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_subcounties` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `county_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `upg_subcounties_name_county_id_b6774f48_uniq` (`name`,`county_id`),
  KEY `upg_subcounties_county_id_607b9ff2_fk_upg_counties_id` (`county_id`),
  CONSTRAINT `upg_subcounties_county_id_607b9ff2_fk_upg_counties_id` FOREIGN KEY (`county_id`) REFERENCES `upg_counties` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_subcounties`
--

LOCK TABLES `upg_subcounties` WRITE;
/*!40000 ALTER TABLE `upg_subcounties` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_subcounties` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_survey_responses`
--

DROP TABLE IF EXISTS `upg_survey_responses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_survey_responses` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `response_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`response_data`)),
  `completed` tinyint(1) NOT NULL,
  `submitted_at` datetime(6) NOT NULL,
  `respondent_id` bigint(20) NOT NULL,
  `survey_id` bigint(20) NOT NULL,
  `surveyor_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `upg_survey_responses_respondent_id_15158f54_fk_upg_households_id` (`respondent_id`),
  KEY `upg_survey_responses_survey_id_ec22e458_fk_upg_surveys_id` (`survey_id`),
  KEY `upg_survey_responses_surveyor_id_058eeef1_fk_upg_users_id` (`surveyor_id`),
  CONSTRAINT `upg_survey_responses_respondent_id_15158f54_fk_upg_households_id` FOREIGN KEY (`respondent_id`) REFERENCES `upg_households` (`id`),
  CONSTRAINT `upg_survey_responses_survey_id_ec22e458_fk_upg_surveys_id` FOREIGN KEY (`survey_id`) REFERENCES `upg_surveys` (`id`),
  CONSTRAINT `upg_survey_responses_surveyor_id_058eeef1_fk_upg_users_id` FOREIGN KEY (`surveyor_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_survey_responses`
--

LOCK TABLES `upg_survey_responses` WRITE;
/*!40000 ALTER TABLE `upg_survey_responses` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_survey_responses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_surveys`
--

DROP TABLE IF EXISTS `upg_surveys`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_surveys` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` longtext NOT NULL,
  `version` varchar(20) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `created_by_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `upg_surveys_created_by_id_65f138bd_fk_upg_users_id` (`created_by_id`),
  CONSTRAINT `upg_surveys_created_by_id_65f138bd_fk_upg_users_id` FOREIGN KEY (`created_by_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_surveys`
--

LOCK TABLES `upg_surveys` WRITE;
/*!40000 ALTER TABLE `upg_surveys` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_surveys` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_system_alerts`
--

DROP TABLE IF EXISTS `upg_system_alerts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_system_alerts` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `title` varchar(200) NOT NULL,
  `message` longtext NOT NULL,
  `alert_type` varchar(20) NOT NULL,
  `scope` varchar(20) NOT NULL,
  `target_roles` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`target_roles`)),
  `is_active` tinyint(1) NOT NULL,
  `show_until` datetime(6) DEFAULT NULL,
  `is_dismissible` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `created_by_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `upg_system_alerts_created_by_id_7d04ad1e_fk_upg_users_id` (`created_by_id`),
  CONSTRAINT `upg_system_alerts_created_by_id_7d04ad1e_fk_upg_users_id` FOREIGN KEY (`created_by_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_system_alerts`
--

LOCK TABLES `upg_system_alerts` WRITE;
/*!40000 ALTER TABLE `upg_system_alerts` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_system_alerts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_system_alerts_target_users`
--

DROP TABLE IF EXISTS `upg_system_alerts_target_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_system_alerts_target_users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `systemalert_id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `upg_system_alerts_target_systemalert_id_user_id_bc3a8f16_uniq` (`systemalert_id`,`user_id`),
  KEY `upg_system_alerts_target_users_user_id_787d11e2_fk_upg_users_id` (`user_id`),
  CONSTRAINT `upg_system_alerts_ta_systemalert_id_f363fdbc_fk_upg_syste` FOREIGN KEY (`systemalert_id`) REFERENCES `upg_system_alerts` (`id`),
  CONSTRAINT `upg_system_alerts_target_users_user_id_787d11e2_fk_upg_users_id` FOREIGN KEY (`user_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_system_alerts_target_users`
--

LOCK TABLES `upg_system_alerts_target_users` WRITE;
/*!40000 ALTER TABLE `upg_system_alerts_target_users` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_system_alerts_target_users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_system_audit_logs`
--

DROP TABLE IF EXISTS `upg_system_audit_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_system_audit_logs` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `action` varchar(20) NOT NULL,
  `model_name` varchar(100) NOT NULL,
  `object_id` varchar(100) NOT NULL,
  `object_repr` varchar(200) NOT NULL,
  `ip_address` char(39) DEFAULT NULL,
  `user_agent` longtext NOT NULL,
  `request_path` varchar(500) NOT NULL,
  `request_method` varchar(10) NOT NULL,
  `changes` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`changes`)),
  `additional_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`additional_data`)),
  `success` tinyint(1) NOT NULL,
  `error_message` longtext NOT NULL,
  `timestamp` datetime(6) NOT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `upg_system__user_id_429862_idx` (`user_id`,`timestamp`),
  KEY `upg_system__action_b12dc8_idx` (`action`,`timestamp`),
  KEY `upg_system__model_n_2e3843_idx` (`model_name`,`timestamp`),
  CONSTRAINT `upg_system_audit_logs_user_id_1c1d06bc_fk_upg_users_id` FOREIGN KEY (`user_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_system_audit_logs`
--

LOCK TABLES `upg_system_audit_logs` WRITE;
/*!40000 ALTER TABLE `upg_system_audit_logs` DISABLE KEYS */;
INSERT INTO `upg_system_audit_logs` VALUES
(1,'login','User','',' (Mentor)','100.93.122.75','Mozilla/5.0 (X11; Ubuntu; Linux x86_64; rv:147.0) Gecko/20100101 Firefox/147.0','/accounts/login/','POST','{}','{}',1,'','2026-02-22 22:53:30.167624',1),
(2,'login','User','',' (Mentor)','197.248.163.67','Mozilla/5.0 (X11; Ubuntu; Linux x86_64; rv:147.0) Gecko/20100101 Firefox/147.0','/accounts/login/','POST','{}','{}',1,'','2026-02-25 05:44:16.109530',1),
(3,'login','User','',' (Mentor)','197.248.163.67','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36','/accounts/login/','POST','{}','{}',1,'','2026-02-25 06:00:23.192058',1),
(4,'login','User','',' (Mentor)','197.248.163.67','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36','/accounts/login/','POST','{}','{}',1,'','2026-02-25 08:20:12.279249',1),
(5,'login','User','',' (Mentor)','196.96.175.155','Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:147.0) Gecko/20100101 Firefox/147.0','/accounts/login/','POST','{}','{}',1,'','2026-02-25 11:10:12.188362',3),
(6,'login','User','',' (Mentor)','197.248.163.67','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36','/accounts/login/','POST','{}','{}',1,'','2026-02-25 11:16:44.272746',1),
(7,'login','User','',' (Mentor)','197.248.163.67','Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:147.0) Gecko/20100101 Firefox/147.0','/accounts/login/','POST','{}','{}',1,'','2026-02-25 12:30:03.721992',1),
(8,'login','User','',' (Mentor)','197.138.144.10','Mozilla/5.0 (X11; Ubuntu; Linux x86_64; rv:147.0) Gecko/20100101 Firefox/147.0','/accounts/login/','POST','{}','{}',1,'','2026-02-25 13:46:24.589825',1),
(9,'login','User','',' (Mentor)','197.138.144.10','Mozilla/5.0 (X11; Ubuntu; Linux x86_64; rv:148.0) Gecko/20100101 Firefox/148.0','/accounts/login/','POST','{}','{}',1,'','2026-02-25 18:50:58.542620',1),
(10,'login','User','',' (Mentor)','102.0.6.66','Mozilla/5.0 (X11; Ubuntu; Linux x86_64; rv:148.0) Gecko/20100101 Firefox/148.0','/accounts/login/','POST','{}','{}',1,'','2026-02-26 11:10:20.976848',1),
(11,'login','User','',' (Mentor)','105.160.16.161','Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) FxiOS/147.5 Mobile/15E148 Safari/604.1','/accounts/login/','POST','{}','{}',1,'','2026-02-26 11:11:20.037925',1),
(12,'login','User','',' (Mentor)','197.138.144.10','Mozilla/5.0 (X11; Ubuntu; Linux x86_64; rv:148.0) Gecko/20100101 Firefox/148.0','/accounts/login/','POST','{}','{}',1,'','2026-02-26 19:17:55.886757',1),
(13,'login','User','',' (Mentor)','196.96.199.155','Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:147.0) Gecko/20100101 Firefox/147.0','/accounts/login/','POST','{}','{}',1,'','2026-02-27 08:02:10.608683',3),
(14,'update','Settings','','','196.96.199.155','Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:147.0) Gecko/20100101 Firefox/147.0','/settings/users/3/edit/','POST','{}','{}',1,'','2026-02-27 08:03:10.399934',3),
(15,'login','User','',' (ICT Administrator)','196.96.199.155','Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:147.0) Gecko/20100101 Firefox/147.0','/accounts/login/','POST','{}','{}',1,'','2026-02-27 08:03:14.409966',3),
(16,'login','User','',' (ICT Administrator)','196.96.199.155','Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:147.0) Gecko/20100101 Firefox/147.0','/accounts/login/','POST','{}','{}',1,'','2026-02-27 09:59:09.040971',3),
(17,'login','User','',' (Mentor)','102.0.6.66','Mozilla/5.0 (X11; Ubuntu; Linux x86_64; rv:148.0) Gecko/20100101 Firefox/148.0','/accounts/login/','POST','{}','{}',1,'','2026-02-27 11:15:14.346618',1),
(18,'login','User','',' (ICT Administrator)','196.96.199.155','Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:147.0) Gecko/20100101 Firefox/147.0','/accounts/login/','POST','{}','{}',1,'','2026-02-27 11:15:22.670931',3),
(19,'login','User','',' (Mentor)','197.248.163.67','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36','/accounts/login/','POST','{}','{}',1,'','2026-03-02 09:17:31.883282',1),
(20,'login','User','',' (Mentor)','129.222.147.153','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36','/accounts/login/','POST','{}','{}',1,'','2026-03-06 13:08:29.514175',2),
(21,'login','User','',' (ICT Administrator)','129.222.147.153','Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:148.0) Gecko/20100101 Firefox/148.0','/accounts/login/','POST','{}','{}',1,'','2026-03-06 13:09:01.152071',3),
(22,'create','Settings','','','129.222.147.153','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36','/settings/users/create/','POST','{}','{}',1,'','2026-03-06 13:10:56.031680',2);
/*!40000 ALTER TABLE `upg_system_audit_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_system_backups`
--

DROP TABLE IF EXISTS `upg_system_backups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_system_backups` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(200) NOT NULL,
  `backup_type` varchar(20) NOT NULL,
  `status` varchar(20) NOT NULL,
  `file_path` varchar(500) NOT NULL,
  `file_size` bigint(20) DEFAULT NULL,
  `started_at` datetime(6) NOT NULL,
  `completed_at` datetime(6) DEFAULT NULL,
  `error_message` longtext NOT NULL,
  `notes` longtext NOT NULL,
  `started_by_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `upg_system_backups_started_by_id_85d1546c_fk_upg_users_id` (`started_by_id`),
  CONSTRAINT `upg_system_backups_started_by_id_85d1546c_fk_upg_users_id` FOREIGN KEY (`started_by_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_system_backups`
--

LOCK TABLES `upg_system_backups` WRITE;
/*!40000 ALTER TABLE `upg_system_backups` DISABLE KEYS */;
INSERT INTO `upg_system_backups` VALUES
(1,'upg_db_backup_20260306_161923.sql','database','running','/home/frappe/upg_system/backups/upg_db_backup_20260306_161923.sql',NULL,'2026-03-06 13:19:23.939467',NULL,'','',2);
/*!40000 ALTER TABLE `upg_system_backups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_system_configurations`
--

DROP TABLE IF EXISTS `upg_system_configurations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_system_configurations` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `key` varchar(100) NOT NULL,
  `value` longtext NOT NULL,
  `setting_type` varchar(20) NOT NULL,
  `description` longtext NOT NULL,
  `category` varchar(50) NOT NULL,
  `is_public` tinyint(1) NOT NULL,
  `is_editable` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `created_by_id` bigint(20) DEFAULT NULL,
  `modified_by_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `key` (`key`),
  KEY `upg_system_configurations_created_by_id_67c0358c_fk_upg_users_id` (`created_by_id`),
  KEY `upg_system_configura_modified_by_id_0940dd62_fk_upg_users` (`modified_by_id`),
  CONSTRAINT `upg_system_configura_modified_by_id_0940dd62_fk_upg_users` FOREIGN KEY (`modified_by_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `upg_system_configurations_created_by_id_67c0358c_fk_upg_users_id` FOREIGN KEY (`created_by_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_system_configurations`
--

LOCK TABLES `upg_system_configurations` WRITE;
/*!40000 ALTER TABLE `upg_system_configurations` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_system_configurations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_system_settings`
--

DROP TABLE IF EXISTS `upg_system_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_system_settings` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `kobo_api_url` varchar(200) NOT NULL,
  `kobo_api_token` varchar(255) NOT NULL,
  `kobo_base_url` varchar(200) NOT NULL,
  `kobo_webhook_secret` varchar(255) NOT NULL,
  `kobo_enabled` tinyint(1) NOT NULL,
  `sms_provider` varchar(50) NOT NULL,
  `sms_api_key` varchar(255) NOT NULL,
  `sms_sender_id` varchar(20) NOT NULL,
  `organization_name` varchar(200) NOT NULL,
  `timezone` varchar(50) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `updated_by_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `upg_system_settings_updated_by_id_1bce115a_fk_upg_users_id` (`updated_by_id`),
  CONSTRAINT `upg_system_settings_updated_by_id_1bce115a_fk_upg_users_id` FOREIGN KEY (`updated_by_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_system_settings`
--

LOCK TABLES `upg_system_settings` WRITE;
/*!40000 ALTER TABLE `upg_system_settings` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_system_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_targeting_rule_groups`
--

DROP TABLE IF EXISTS `upg_targeting_rule_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_targeting_rule_groups` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(200) NOT NULL,
  `description` longtext DEFAULT NULL,
  `logic_operator` varchar(10) NOT NULL,
  `priority` int(11) NOT NULL,
  `is_mandatory` tinyint(1) NOT NULL,
  `group_weight` double NOT NULL,
  `min_rules_to_pass` int(11) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `program_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `upg_targeting_rule_groups_program_id_c55a34df_fk_upg_programs_id` (`program_id`),
  CONSTRAINT `upg_targeting_rule_groups_program_id_c55a34df_fk_upg_programs_id` FOREIGN KEY (`program_id`) REFERENCES `upg_programs` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_targeting_rule_groups`
--

LOCK TABLES `upg_targeting_rule_groups` WRITE;
/*!40000 ALTER TABLE `upg_targeting_rule_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_targeting_rule_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_targeting_rules`
--

DROP TABLE IF EXISTS `upg_targeting_rules`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_targeting_rules` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(200) NOT NULL,
  `description` longtext DEFAULT NULL,
  `category` varchar(20) NOT NULL,
  `rule_type` varchar(50) NOT NULL,
  `field_path` varchar(200) DEFAULT NULL,
  `operator` varchar(20) NOT NULL,
  `value` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`value`)),
  `value_type` varchar(20) NOT NULL,
  `priority` int(11) NOT NULL,
  `is_mandatory` tinyint(1) NOT NULL,
  `weight` double NOT NULL,
  `score_on_pass` double NOT NULL,
  `score_on_fail` double NOT NULL,
  `error_message` varchar(500) DEFAULT NULL,
  `allow_override` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `effective_from` date DEFAULT NULL,
  `effective_to` date DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `program_id` bigint(20) DEFAULT NULL,
  `rule_group_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `upg_targeting_rules_program_id_b0de731c_fk_upg_programs_id` (`program_id`),
  KEY `upg_targeting_rules_rule_group_id_1e81e459_fk_upg_targe` (`rule_group_id`),
  CONSTRAINT `upg_targeting_rules_program_id_b0de731c_fk_upg_programs_id` FOREIGN KEY (`program_id`) REFERENCES `upg_programs` (`id`),
  CONSTRAINT `upg_targeting_rules_rule_group_id_1e81e459_fk_upg_targe` FOREIGN KEY (`rule_group_id`) REFERENCES `upg_targeting_rule_groups` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_targeting_rules`
--

LOCK TABLES `upg_targeting_rules` WRITE;
/*!40000 ALTER TABLE `upg_targeting_rules` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_targeting_rules` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_training_attendances`
--

DROP TABLE IF EXISTS `upg_training_attendances`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_training_attendances` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `attendance` tinyint(1) NOT NULL,
  `training_date` date NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `household_id` bigint(20) NOT NULL,
  `training_id` bigint(20) NOT NULL,
  `attendance_marked_at` datetime(6) DEFAULT NULL,
  `marked_by_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `upg_training_attendances_training_id_household_id_55aaf370_uniq` (`training_id`,`household_id`,`training_date`),
  KEY `upg_training_attenda_household_id_da8f7f4b_fk_upg_house` (`household_id`),
  KEY `upg_training_attendances_marked_by_id_dc6bb010_fk_upg_users_id` (`marked_by_id`),
  KEY `upg_trainin_trainin_2d1250_idx` (`training_date`),
  KEY `upg_trainin_attenda_9f8a8a_idx` (`attendance`),
  CONSTRAINT `upg_training_attenda_household_id_da8f7f4b_fk_upg_house` FOREIGN KEY (`household_id`) REFERENCES `upg_households` (`id`),
  CONSTRAINT `upg_training_attenda_training_id_2820eec5_fk_upg_train` FOREIGN KEY (`training_id`) REFERENCES `upg_trainings` (`id`),
  CONSTRAINT `upg_training_attendances_marked_by_id_dc6bb010_fk_upg_users_id` FOREIGN KEY (`marked_by_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_training_attendances`
--

LOCK TABLES `upg_training_attendances` WRITE;
/*!40000 ALTER TABLE `upg_training_attendances` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_training_attendances` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_training_field_associates`
--

DROP TABLE IF EXISTS `upg_training_field_associates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_training_field_associates` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `status` varchar(20) NOT NULL,
  `notified` tinyint(1) NOT NULL,
  `notified_at` datetime(6) DEFAULT NULL,
  `instructions` longtext NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `assigned_by_id` bigint(20) DEFAULT NULL,
  `field_associate_id` bigint(20) NOT NULL,
  `training_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `upg_training_field_assoc_training_id_field_associ_8e0bc87f_uniq` (`training_id`,`field_associate_id`),
  KEY `upg_training_field_a_assigned_by_id_bb638018_fk_upg_users` (`assigned_by_id`),
  KEY `upg_training_field_a_field_associate_id_f18cc087_fk_upg_users` (`field_associate_id`),
  CONSTRAINT `upg_training_field_a_assigned_by_id_bb638018_fk_upg_users` FOREIGN KEY (`assigned_by_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `upg_training_field_a_field_associate_id_f18cc087_fk_upg_users` FOREIGN KEY (`field_associate_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `upg_training_field_a_training_id_88ef9c2f_fk_upg_train` FOREIGN KEY (`training_id`) REFERENCES `upg_trainings` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_training_field_associates`
--

LOCK TABLES `upg_training_field_associates` WRITE;
/*!40000 ALTER TABLE `upg_training_field_associates` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_training_field_associates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_training_mentor_assignments`
--

DROP TABLE IF EXISTS `upg_training_mentor_assignments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_training_mentor_assignments` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `notified` tinyint(1) NOT NULL,
  `notified_at` datetime(6) DEFAULT NULL,
  `instructions` longtext NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `assigned_by_id` bigint(20) DEFAULT NULL,
  `mentor_id` bigint(20) NOT NULL,
  `training_fa_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `upg_training_mentor_assi_training_fa_id_mentor_id_725baaac_uniq` (`training_fa_id`,`mentor_id`),
  KEY `upg_training_mentor__assigned_by_id_2b667dcd_fk_upg_users` (`assigned_by_id`),
  KEY `upg_training_mentor__mentor_id_b55e68cf_fk_upg_users` (`mentor_id`),
  CONSTRAINT `upg_training_mentor__assigned_by_id_2b667dcd_fk_upg_users` FOREIGN KEY (`assigned_by_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `upg_training_mentor__mentor_id_b55e68cf_fk_upg_users` FOREIGN KEY (`mentor_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `upg_training_mentor__training_fa_id_e68b8b11_fk_upg_train` FOREIGN KEY (`training_fa_id`) REFERENCES `upg_training_field_associates` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_training_mentor_assignments`
--

LOCK TABLES `upg_training_mentor_assignments` WRITE;
/*!40000 ALTER TABLE `upg_training_mentor_assignments` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_training_mentor_assignments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_training_modules`
--

DROP TABLE IF EXISTS `upg_training_modules`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_training_modules` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(200) NOT NULL,
  `code` varchar(50) NOT NULL,
  `description` longtext DEFAULT NULL,
  `module_number` int(11) NOT NULL,
  `duration_days` int(11) DEFAULT NULL,
  `duration_hours` double DEFAULT NULL,
  `topics` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`topics`)),
  `materials_url` varchar(500) DEFAULT NULL,
  `assessment_required` tinyint(1) NOT NULL,
  `is_sequential` tinyint(1) NOT NULL,
  `status` varchar(20) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `prerequisite_module_id` bigint(20) DEFAULT NULL,
  `program_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `code` (`code`),
  KEY `upg_training_modules_prerequisite_module__08c156fe_fk_upg_train` (`prerequisite_module_id`),
  KEY `upg_training_modules_program_id_e88f7d40_fk_upg_programs_id` (`program_id`),
  KEY `upg_training_modules_name_0a9ba1c8` (`name`),
  CONSTRAINT `upg_training_modules_prerequisite_module__08c156fe_fk_upg_train` FOREIGN KEY (`prerequisite_module_id`) REFERENCES `upg_training_modules` (`id`),
  CONSTRAINT `upg_training_modules_program_id_e88f7d40_fk_upg_programs_id` FOREIGN KEY (`program_id`) REFERENCES `upg_programs` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_training_modules`
--

LOCK TABLES `upg_training_modules` WRITE;
/*!40000 ALTER TABLE `upg_training_modules` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_training_modules` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_training_sessions`
--

DROP TABLE IF EXISTS `upg_training_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_training_sessions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `session_id` varchar(50) NOT NULL,
  `session_date` date NOT NULL,
  `start_time` time(6) DEFAULT NULL,
  `end_time` time(6) DEFAULT NULL,
  `duration_hours` double DEFAULT NULL,
  `venue` varchar(200) DEFAULT NULL,
  `latitude` double DEFAULT NULL,
  `longitude` double DEFAULT NULL,
  `is_virtual` tinyint(1) NOT NULL,
  `virtual_link` varchar(500) DEFAULT NULL,
  `expected_participants` int(11) NOT NULL,
  `actual_participants` int(11) NOT NULL,
  `facilitator_name` varchar(200) DEFAULT NULL,
  `status` varchar(20) NOT NULL,
  `session_notes` longtext DEFAULT NULL,
  `challenges` longtext DEFAULT NULL,
  `photo_urls` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`photo_urls`)),
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `facilitator_id` bigint(20) DEFAULT NULL,
  `module_id` bigint(20) NOT NULL,
  `program_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `session_id` (`session_id`),
  KEY `upg_training_sessions_facilitator_id_b5e32c1a_fk_upg_users_id` (`facilitator_id`),
  KEY `upg_training_session_module_id_0df12db4_fk_upg_train` (`module_id`),
  KEY `upg_training_sessions_program_id_470b8e2d_fk_upg_programs_id` (`program_id`),
  KEY `upg_training_sessions_status_f36a9826` (`status`),
  CONSTRAINT `upg_training_session_module_id_0df12db4_fk_upg_train` FOREIGN KEY (`module_id`) REFERENCES `upg_training_modules` (`id`),
  CONSTRAINT `upg_training_sessions_facilitator_id_b5e32c1a_fk_upg_users_id` FOREIGN KEY (`facilitator_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `upg_training_sessions_program_id_470b8e2d_fk_upg_programs_id` FOREIGN KEY (`program_id`) REFERENCES `upg_programs` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_training_sessions`
--

LOCK TABLES `upg_training_sessions` WRITE;
/*!40000 ALTER TABLE `upg_training_sessions` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_training_sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_trainings`
--

DROP TABLE IF EXISTS `upg_trainings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_trainings` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `module_id` varchar(50) NOT NULL,
  `time_taken` bigint(20) DEFAULT NULL,
  `description` longtext NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `assigned_mentor_id` bigint(20) DEFAULT NULL,
  `bm_cycle_id` bigint(20) DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `max_households` int(11) NOT NULL,
  `start_date` date DEFAULT NULL,
  `status` varchar(20) NOT NULL,
  `duration_hours` decimal(4,1) DEFAULT NULL,
  `location` varchar(200) NOT NULL,
  `module_number` int(11) DEFAULT NULL,
  `participant_count` int(11) DEFAULT NULL,
  `training_dates` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`training_dates`)),
  PRIMARY KEY (`id`),
  KEY `upg_trainin_bm_cycl_9dfb2a_idx` (`bm_cycle_id`),
  KEY `upg_trainin_assigne_a6b72e_idx` (`assigned_mentor_id`),
  KEY `upg_trainin_status_3833ba_idx` (`status`),
  KEY `upg_trainin_start_d_a0e09b_idx` (`start_date`),
  CONSTRAINT `upg_trainings_assigned_mentor_id_3a787975_fk_upg_users_id` FOREIGN KEY (`assigned_mentor_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `upg_trainings_bm_cycle_id_19eea5d3_fk_upg_busin` FOREIGN KEY (`bm_cycle_id`) REFERENCES `upg_business_mentor_cycles` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_trainings`
--

LOCK TABLES `upg_trainings` WRITE;
/*!40000 ALTER TABLE `upg_trainings` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_trainings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_user_alert_dismissals`
--

DROP TABLE IF EXISTS `upg_user_alert_dismissals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_user_alert_dismissals` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `dismissed_at` datetime(6) NOT NULL,
  `alert_id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `upg_user_alert_dismissals_user_id_alert_id_2989a529_uniq` (`user_id`,`alert_id`),
  KEY `upg_user_alert_dismi_alert_id_d8a97738_fk_upg_syste` (`alert_id`),
  CONSTRAINT `upg_user_alert_dismi_alert_id_d8a97738_fk_upg_syste` FOREIGN KEY (`alert_id`) REFERENCES `upg_system_alerts` (`id`),
  CONSTRAINT `upg_user_alert_dismissals_user_id_054920fb_fk_upg_users_id` FOREIGN KEY (`user_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_user_alert_dismissals`
--

LOCK TABLES `upg_user_alert_dismissals` WRITE;
/*!40000 ALTER TABLE `upg_user_alert_dismissals` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_user_alert_dismissals` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_user_profiles`
--

DROP TABLE IF EXISTS `upg_user_profiles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_user_profiles` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `avatar` varchar(100) NOT NULL,
  `bio` longtext NOT NULL,
  `last_activity` datetime(6) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  `supervisor_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`),
  KEY `upg_user_profiles_supervisor_id_1dddd882_fk_upg_users_id` (`supervisor_id`),
  CONSTRAINT `upg_user_profiles_supervisor_id_1dddd882_fk_upg_users_id` FOREIGN KEY (`supervisor_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `upg_user_profiles_user_id_015c2f6f_fk_upg_users_id` FOREIGN KEY (`user_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_user_profiles`
--

LOCK TABLES `upg_user_profiles` WRITE;
/*!40000 ALTER TABLE `upg_user_profiles` DISABLE KEYS */;
INSERT INTO `upg_user_profiles` VALUES
(1,'','','2026-02-22 22:11:20.739394',1,NULL),
(2,'','','2026-02-22 22:12:35.573773',2,NULL),
(3,'','','2026-02-27 08:03:10.396624',3,NULL),
(4,'','','2026-03-06 13:10:56.027854',4,NULL);
/*!40000 ALTER TABLE `upg_user_profiles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_user_profiles_assigned_villages`
--

DROP TABLE IF EXISTS `upg_user_profiles_assigned_villages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_user_profiles_assigned_villages` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `userprofile_id` bigint(20) NOT NULL,
  `village_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `upg_user_profiles_assign_userprofile_id_village_i_07b0a5c8_uniq` (`userprofile_id`,`village_id`),
  KEY `upg_user_profiles_as_village_id_b3856d96_fk_upg_villa` (`village_id`),
  CONSTRAINT `upg_user_profiles_as_userprofile_id_cbf75551_fk_upg_user_` FOREIGN KEY (`userprofile_id`) REFERENCES `upg_user_profiles` (`id`),
  CONSTRAINT `upg_user_profiles_as_village_id_b3856d96_fk_upg_villa` FOREIGN KEY (`village_id`) REFERENCES `upg_villages` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_user_profiles_assigned_villages`
--

LOCK TABLES `upg_user_profiles_assigned_villages` WRITE;
/*!40000 ALTER TABLE `upg_user_profiles_assigned_villages` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_user_profiles_assigned_villages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_user_settings`
--

DROP TABLE IF EXISTS `upg_user_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_user_settings` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `email_notifications` tinyint(1) NOT NULL,
  `sms_notifications` tinyint(1) NOT NULL,
  `dashboard_layout` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`dashboard_layout`)),
  `theme` varchar(20) NOT NULL,
  `language` varchar(10) NOT NULL,
  `timezone` varchar(50) NOT NULL,
  `two_factor_enabled` tinyint(1) NOT NULL,
  `last_password_change` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`),
  CONSTRAINT `upg_user_settings_user_id_08ce4773_fk_upg_users_id` FOREIGN KEY (`user_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_user_settings`
--

LOCK TABLES `upg_user_settings` WRITE;
/*!40000 ALTER TABLE `upg_user_settings` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_user_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_users`
--

DROP TABLE IF EXISTS `upg_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  `email` varchar(254) NOT NULL,
  `role` varchar(20) NOT NULL,
  `phone_number` varchar(15) NOT NULL,
  `office` varchar(100) NOT NULL,
  `country` varchar(50) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `custom_role_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`),
  KEY `upg_users_custom_role_id_1be62116_fk_upg_custom_roles_id` (`custom_role_id`),
  CONSTRAINT `upg_users_custom_role_id_1be62116_fk_upg_custom_roles_id` FOREIGN KEY (`custom_role_id`) REFERENCES `upg_custom_roles` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_users`
--

LOCK TABLES `upg_users` WRITE;
/*!40000 ALTER TABLE `upg_users` DISABLE KEYS */;
INSERT INTO `upg_users` VALUES
(1,'pbkdf2_sha256$1200000$QzNCnH98y6trcbq2CcFg9l$H78LAnIhvhjirZ+KYGorfYiGIhnY6Z8GMjp118jNOaQ=','2026-03-02 09:17:31.878556',1,'patterson','','',1,'2026-02-22 22:11:19.977410','pattersonroge@zohomail.com','mentor','','','Kenya',1,'2026-02-22 22:11:20.735325','2026-02-22 22:11:20.735344',NULL),
(2,'pbkdf2_sha256$1200000$bEIMPXd8Uwlwb4jB1aYuxM$83v0lpuyjdC0JgpVqVNmrWqRfzLd/uYFsO0vBV2pBmk=','2026-03-06 13:08:29.509804',1,'gilkichoi','','',1,'2026-02-22 22:12:34.679819','gilkichoi@taitataveta.go.ke','mentor','','','Kenya',1,'2026-02-22 22:12:35.568915','2026-02-22 22:12:35.568936',NULL),
(3,'pbkdf2_sha256$1200000$emRJwXgCIjHb8d8voG3wJD$0deash1WzZSU1wg48wOFGIH3Sgkw/lNuf/iCli9DaLI=','2026-03-06 13:09:01.145002',1,'ictdirector','','',1,'2026-02-22 22:13:44.107786','ictdirector@taitataveta.go.ke','ict_admin','','','Kenya',1,'2026-02-22 22:13:44.847884','2026-02-27 08:03:10.373448',NULL),
(4,'pbkdf2_sha256$1200000$YzkYtzYRC8aLbMiRoAWQgk$SXI83HqmARLFeVl72DJmOhC+24I4YairsA/kqIYFrRA=',NULL,0,'ckangero','Clifford','Kangero',0,'2026-03-06 13:10:55.344764','ckangero@taitataveta.go.ke','ict_admin','','','Kenya',1,'2026-03-06 13:10:56.021877','2026-03-06 13:10:56.021893',NULL);
/*!40000 ALTER TABLE `upg_users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_users_groups`
--

DROP TABLE IF EXISTS `upg_users_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_users_groups` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `upg_users_groups_user_id_group_id_db9187ca_uniq` (`user_id`,`group_id`),
  KEY `upg_users_groups_group_id_bd36eb90_fk_auth_group_id` (`group_id`),
  CONSTRAINT `upg_users_groups_group_id_bd36eb90_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `upg_users_groups_user_id_c53f1008_fk_upg_users_id` FOREIGN KEY (`user_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_users_groups`
--

LOCK TABLES `upg_users_groups` WRITE;
/*!40000 ALTER TABLE `upg_users_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_users_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_users_user_permissions`
--

DROP TABLE IF EXISTS `upg_users_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_users_user_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `upg_users_user_permissions_user_id_permission_id_73307641_uniq` (`user_id`,`permission_id`),
  KEY `upg_users_user_permi_permission_id_5de3bc20_fk_auth_perm` (`permission_id`),
  CONSTRAINT `upg_users_user_permi_permission_id_5de3bc20_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `upg_users_user_permissions_user_id_9747cd6e_fk_upg_users_id` FOREIGN KEY (`user_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_users_user_permissions`
--

LOCK TABLES `upg_users_user_permissions` WRITE;
/*!40000 ALTER TABLE `upg_users_user_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_users_user_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_verifications`
--

DROP TABLE IF EXISTS `upg_verifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_verifications` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `status` varchar(20) NOT NULL,
  `verification_type` varchar(50) NOT NULL,
  `verification_date` datetime(6) DEFAULT NULL,
  `checklist` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`checklist`)),
  `findings` longtext DEFAULT NULL,
  `recommendation` varchar(50) DEFAULT NULL,
  `latitude` double DEFAULT NULL,
  `longitude` double DEFAULT NULL,
  `photo_urls` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`photo_urls`)),
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `application_id` bigint(20) NOT NULL,
  `verified_by_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `upg_verifications_application_id_3846f842_fk_upg_enrol` (`application_id`),
  KEY `upg_verifications_verified_by_id_f22eb9e7_fk_upg_users_id` (`verified_by_id`),
  CONSTRAINT `upg_verifications_application_id_3846f842_fk_upg_enrol` FOREIGN KEY (`application_id`) REFERENCES `upg_enrollment_applications` (`id`),
  CONSTRAINT `upg_verifications_verified_by_id_f22eb9e7_fk_upg_users_id` FOREIGN KEY (`verified_by_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_verifications`
--

LOCK TABLES `upg_verifications` WRITE;
/*!40000 ALTER TABLE `upg_verifications` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_verifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upg_villages`
--

DROP TABLE IF EXISTS `upg_villages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `upg_villages` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `saturation` varchar(50) NOT NULL,
  `qualified_hhs_per_village` int(11) NOT NULL,
  `country` varchar(50) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `distance_to_market` int(11) NOT NULL,
  `is_program_area` tinyint(1) NOT NULL,
  `subcounty_obj_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `upg_villages_subcounty_obj_id_4a468c71_fk_upg_subcounties_id` (`subcounty_obj_id`),
  CONSTRAINT `upg_villages_subcounty_obj_id_4a468c71_fk_upg_subcounties_id` FOREIGN KEY (`subcounty_obj_id`) REFERENCES `upg_subcounties` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upg_villages`
--

LOCK TABLES `upg_villages` WRITE;
/*!40000 ALTER TABLE `upg_villages` DISABLE KEYS */;
/*!40000 ALTER TABLE `upg_villages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ve_api_keys`
--

DROP TABLE IF EXISTS `ve_api_keys`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `ve_api_keys` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `uuid` uuid NOT NULL,
  `name` varchar(100) NOT NULL,
  `key_hash` varchar(255) NOT NULL,
  `key_prefix` varchar(12) NOT NULL,
  `scopes` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`scopes`)),
  `is_active` tinyint(1) NOT NULL,
  `rate_limit_per_minute` int(11) NOT NULL,
  `expires_at` datetime(6) DEFAULT NULL,
  `last_used_at` datetime(6) DEFAULT NULL,
  `last_used_ip` varchar(50) DEFAULT NULL,
  `revoked_at` datetime(6) DEFAULT NULL,
  `revoke_reason` longtext DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `is_deleted` tinyint(1) NOT NULL,
  `created_by_id` bigint(20) DEFAULT NULL,
  `revoked_by_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uuid` (`uuid`),
  UNIQUE KEY `key_hash` (`key_hash`),
  KEY `ve_api_keys_created_by_id_2e36bc55_fk_upg_users_id` (`created_by_id`),
  KEY `ve_api_keys_revoked_by_id_40144238_fk_upg_users_id` (`revoked_by_id`),
  CONSTRAINT `ve_api_keys_created_by_id_2e36bc55_fk_upg_users_id` FOREIGN KEY (`created_by_id`) REFERENCES `upg_users` (`id`),
  CONSTRAINT `ve_api_keys_revoked_by_id_40144238_fk_upg_users_id` FOREIGN KEY (`revoked_by_id`) REFERENCES `upg_users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ve_api_keys`
--

LOCK TABLES `ve_api_keys` WRITE;
/*!40000 ALTER TABLE `ve_api_keys` DISABLE KEYS */;
/*!40000 ALTER TABLE `ve_api_keys` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'upg_production'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-03-06 16:19:24
