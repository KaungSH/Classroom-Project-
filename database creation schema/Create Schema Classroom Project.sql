CREATE DATABASE  IF NOT EXISTS `classroomdb2` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `classroomdb2`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: classroomdb2
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `announcements`
--

DROP TABLE IF EXISTS `announcements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `announcements` (
  `announcement_id` varchar(50) NOT NULL,
  `content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `edited_at` datetime DEFAULT NULL,
  `classroom_id` varchar(50) NOT NULL,
  `membership_id` varchar(50) NOT NULL,
  `is_deleted` tinyint NOT NULL DEFAULT '0',
  `deleted_at` datetime(6) DEFAULT NULL,
  `deleted_by` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`announcement_id`),
  KEY `fk_announcements_memberships1_idx` (`membership_id`,`classroom_id`),
  KEY `FKoqxl5t27gochken1ugxvys3dc` (`classroom_id`),
  KEY `FKnc1b08601b7t4rwoosn1wsdyi` (`deleted_by`),
  CONSTRAINT `fk_announcements_memberships1` FOREIGN KEY (`membership_id`, `classroom_id`) REFERENCES `memberships` (`membership_id`, `classroom_id`),
  CONSTRAINT `FKnc1b08601b7t4rwoosn1wsdyi` FOREIGN KEY (`deleted_by`) REFERENCES `memberships` (`membership_id`),
  CONSTRAINT `FKoqxl5t27gochken1ugxvys3dc` FOREIGN KEY (`classroom_id`) REFERENCES `classrooms` (`classroom_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `assignments`
--

DROP TABLE IF EXISTS `assignments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `assignments` (
  `assignment_id` varchar(50) NOT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text,
  `max_score` decimal(6,2) NOT NULL DEFAULT '0.00',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `due_date` date NOT NULL,
  `allow_late_sub` tinyint NOT NULL DEFAULT '0',
  `is_open` tinyint NOT NULL DEFAULT '1',
  `is_deleted` tinyint NOT NULL DEFAULT '0',
  `is_added` tinyint NOT NULL DEFAULT '0',
  `added_at` datetime DEFAULT NULL,
  `classroom_id` varchar(50) NOT NULL,
  `membership_id` varchar(50) NOT NULL,
  `deleted_at` datetime(6) DEFAULT NULL,
  `deleted_by` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`assignment_id`),
  KEY `fk_assignments_memberships1_idx` (`membership_id`,`classroom_id`),
  KEY `FKbc73d2na4mq587q3y5nfuouli` (`classroom_id`),
  KEY `FK8geqajmn85hh03nb0gbem8pw8` (`deleted_by`),
  CONSTRAINT `FK8geqajmn85hh03nb0gbem8pw8` FOREIGN KEY (`deleted_by`) REFERENCES `memberships` (`membership_id`),
  CONSTRAINT `fk_assignments_memberships1` FOREIGN KEY (`membership_id`, `classroom_id`) REFERENCES `memberships` (`membership_id`, `classroom_id`),
  CONSTRAINT `FKbc73d2na4mq587q3y5nfuouli` FOREIGN KEY (`classroom_id`) REFERENCES `classrooms` (`classroom_id`),
  CONSTRAINT `positive_max_score` CHECK ((`max_score` >= 0)),
  CONSTRAINT `positive_max_scores` CHECK ((`max_score` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `attachments`
--

DROP TABLE IF EXISTS `attachments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attachments` (
  `attachment_id` varchar(50) NOT NULL,
  `filename` varchar(255) NOT NULL,
  `uploaded_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `announcement_id` varchar(50) DEFAULT NULL,
  `submission_id` varchar(50) DEFAULT NULL,
  `assignment_id` varchar(50) DEFAULT NULL,
  `filepath` varchar(255) NOT NULL,
  PRIMARY KEY (`attachment_id`),
  KEY `fk_announcement_attachments_announcements1_idx` (`announcement_id`),
  KEY `fk_attachments_submissions1_idx` (`submission_id`),
  KEY `fk_attachments_assignments1_idx` (`assignment_id`),
  CONSTRAINT `fk_announcement_attachments_announcements10` FOREIGN KEY (`announcement_id`) REFERENCES `announcements` (`announcement_id`),
  CONSTRAINT `fk_attachments_assignments1` FOREIGN KEY (`assignment_id`) REFERENCES `assignments` (`assignment_id`),
  CONSTRAINT `fk_attachments_submissions1` FOREIGN KEY (`submission_id`) REFERENCES `submissions` (`submission_id`),
  CONSTRAINT `exactly_one_parent_attachments` CHECK (((((`announcement_id` is not null) + (`assignment_id` is not null)) + (`submission_id` is not null)) = 1))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `classrooms`
--

DROP TABLE IF EXISTS `classrooms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `classrooms` (
  `classroom_id` varchar(50) NOT NULL,
  `name` varchar(45) NOT NULL,
  `description` text,
  `subject` varchar(45) NOT NULL,
  `student_code` varchar(45) NOT NULL,
  `teacher_code` varchar(45) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` varchar(50) NOT NULL,
  `mark_visibility` enum('ALLHIDDEN','ALLSHOWN','TOTALHIDDEN','TOTALSHOWN') NOT NULL DEFAULT 'ALLHIDDEN',
  `classroom_status` enum('REMOVED','SUSPENDED','NORMAL','ARCHIVED') NOT NULL DEFAULT 'NORMAL',
  `classroom_banner_path` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`classroom_id`),
  UNIQUE KEY `student_code_UNIQUE` (`student_code`),
  UNIQUE KEY `teacher_code_UNIQUE` (`teacher_code`),
  KEY `fk_classrooms_users_idx` (`created_by`),
  CONSTRAINT `fk_classrooms_users` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `comments`
--

DROP TABLE IF EXISTS `comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comments` (
  `comment_id` varchar(50) NOT NULL,
  `membership_id` varchar(50) NOT NULL,
  `content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `edited_at` datetime DEFAULT NULL,
  `is_private` tinyint NOT NULL DEFAULT '0',
  `announcement_id` varchar(50) DEFAULT NULL,
  `assignment_id` varchar(50) DEFAULT NULL,
  `parent_comment_id` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`comment_id`),
  KEY `fk_announcement_comments_announcements1_idx` (`announcement_id`),
  KEY `fk_announcement_comments_memberships1_idx` (`membership_id`),
  KEY `fk_comments_assignments1_idx` (`assignment_id`),
  KEY `fk_comments_comments1_idx` (`parent_comment_id`),
  CONSTRAINT `fk_announcement_comments_announcements10` FOREIGN KEY (`announcement_id`) REFERENCES `announcements` (`announcement_id`),
  CONSTRAINT `fk_announcement_comments_memberships10` FOREIGN KEY (`membership_id`) REFERENCES `memberships` (`membership_id`),
  CONSTRAINT `fk_comments_assignments1` FOREIGN KEY (`assignment_id`) REFERENCES `assignments` (`assignment_id`),
  CONSTRAINT `fk_comments_comments1` FOREIGN KEY (`parent_comment_id`) REFERENCES `comments` (`comment_id`),
  CONSTRAINT `exactly_one_parent_comment` CHECK (((((`announcement_id` is not null) + (`assignment_id` is not null)) + (`parent_comment_id` is not null)) = 1))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `filetypes`
--

DROP TABLE IF EXISTS `filetypes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `filetypes` (
  `filetype_id` varchar(50) NOT NULL,
  `name` varchar(45) NOT NULL,
  `description` text,
  `is_active` tinyint NOT NULL DEFAULT '1',
  `is_deleted` tinyint NOT NULL DEFAULT '0',
  PRIMARY KEY (`filetype_id`),
  UNIQUE KEY `name_UNIQUE` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `memberships`
--

DROP TABLE IF EXISTS `memberships`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `memberships` (
  `membership_id` varchar(50) NOT NULL,
  `classroom_id` varchar(50) NOT NULL,
  `user_id` varchar(50) NOT NULL,
  `role` enum('OWNER','TEACHER','STUDENT') NOT NULL DEFAULT 'STUDENT',
  `status` enum('NORMAL','BANNED','SUSPENDED') NOT NULL DEFAULT 'NORMAL',
  `is_unjoined` tinyint NOT NULL DEFAULT '0',
  PRIMARY KEY (`membership_id`),
  UNIQUE KEY `u_member_per_classroom` (`classroom_id`,`user_id`) /*!80000 INVISIBLE */,
  UNIQUE KEY `u_member_classroom` (`membership_id`,`classroom_id`),
  KEY `fk_classrooms_has_users_users1_idx` (`user_id`),
  KEY `fk_classrooms_has_users_classrooms1_idx` (`classroom_id`),
  CONSTRAINT `fk_classrooms_has_users_classrooms1` FOREIGN KEY (`classroom_id`) REFERENCES `classrooms` (`classroom_id`),
  CONSTRAINT `fk_classrooms_has_users_users1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `otps`
--

DROP TABLE IF EXISTS `otps`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `otps` (
  `otp_id` varchar(50) NOT NULL,
  `attempts` int NOT NULL,
  `consumed_at` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `expires_at` datetime(6) NOT NULL,
  `otp_hash` varchar(64) NOT NULL,
  `purpose` varchar(30) NOT NULL,
  `user_id` varchar(50) NOT NULL,
  PRIMARY KEY (`otp_id`),
  KEY `FKseso6nlp9f5fbuilrngn3pbyi` (`user_id`),
  CONSTRAINT `FKseso6nlp9f5fbuilrngn3pbyi` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `remember_tokens`
--

DROP TABLE IF EXISTS `remember_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `remember_tokens` (
  `token_id` varchar(32) NOT NULL,
  `user_id` varchar(50) NOT NULL,
  `token_hash` char(64) NOT NULL,
  `expires_at` datetime NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`token_id`),
  KEY `idx_remember_user` (`user_id`),
  KEY `idx_remember_expiry` (`expires_at`),
  CONSTRAINT `fk_remember_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `submissions`
--

DROP TABLE IF EXISTS `submissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `submissions` (
  `submission_id` varchar(50) NOT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `marks` decimal(6,2) NOT NULL DEFAULT '0.00',
  `is_graded` tinyint NOT NULL DEFAULT '0',
  `feedback` text,
  `submitted_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `assignment_id` varchar(50) NOT NULL,
  `membership_id` varchar(50) NOT NULL,
  `status` enum('SUBMITTED','AUTOSUBMITTED','HISTORY') NOT NULL,
  `graded_by` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`submission_id`),
  KEY `fk_submissions_assignments1_idx` (`assignment_id`),
  KEY `fk_submissions_memberships1_idx` (`membership_id`),
  KEY `FKb80rhxv8oc8mec50bmp5jpwhn` (`graded_by`),
  CONSTRAINT `fk_submissions_assignments1` FOREIGN KEY (`assignment_id`) REFERENCES `assignments` (`assignment_id`),
  CONSTRAINT `fk_submissions_memberships1` FOREIGN KEY (`membership_id`) REFERENCES `memberships` (`membership_id`),
  CONSTRAINT `FKb80rhxv8oc8mec50bmp5jpwhn` FOREIGN KEY (`graded_by`) REFERENCES `memberships` (`membership_id`),
  CONSTRAINT `positive_mark` CHECK ((`marks` >= 0)),
  CONSTRAINT `positive_marks` CHECK ((`marks` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `test`
--

DROP TABLE IF EXISTS `test`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `test` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` varchar(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(125) NOT NULL,
  `profile_img_path` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `is_removed` tinyint NOT NULL DEFAULT '0',
  `is_suspended` tinyint NOT NULL DEFAULT '0',
  `admin_status` enum('USER','ADMIN','SUPERADMIN') NOT NULL DEFAULT 'USER',
  `suspension_end_date` datetime DEFAULT NULL,
  `is_lightmode` tinyint NOT NULL DEFAULT '1',
  `email_verified` bit(1) NOT NULL,
  `background_path` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email_UNIQUE` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Temporary view structure for view `v_classroom`
--

DROP TABLE IF EXISTS `v_classroom`;
/*!50001 DROP VIEW IF EXISTS `v_classroom`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_classroom` AS SELECT 
 1 AS `view_id`,
 1 AS `classroom_id`,
 1 AS `name`,
 1 AS `description`,
 1 AS `subject`,
 1 AS `student_code`,
 1 AS `teacher_code`,
 1 AS `created_at`,
 1 AS `created_by`,
 1 AS `mark_visibility`,
 1 AS `classroom_status`,
 1 AS `membership_id`,
 1 AS `role`,
 1 AS `status`,
 1 AS `user_id`,
 1 AS `username`,
 1 AS `email`,
 1 AS `profile_img_path`,
 1 AS `u_created_at`,
 1 AS `is_removed`,
 1 AS `admin_status`,
 1 AS `suspension_end_date`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_comments`
--

DROP TABLE IF EXISTS `v_comments`;
/*!50001 DROP VIEW IF EXISTS `v_comments`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_comments` AS SELECT 
 1 AS `comment_id`,
 1 AS `membership_id`,
 1 AS `content`,
 1 AS `created_at`,
 1 AS `edited_at`,
 1 AS `is_private`,
 1 AS `announcement_id`,
 1 AS `assignment_id`,
 1 AS `parent_comment_id`,
 1 AS `root_comment_id`,
 1 AS `depth`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_comments_comments`
--

DROP TABLE IF EXISTS `v_comments_comments`;
/*!50001 DROP VIEW IF EXISTS `v_comments_comments`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_comments_comments` AS SELECT 
 1 AS `comment_id`,
 1 AS `membership_id`,
 1 AS `content`,
 1 AS `created_at`,
 1 AS `edited_at`,
 1 AS `is_private`,
 1 AS `parent_comment_id`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_memberships`
--

DROP TABLE IF EXISTS `v_memberships`;
/*!50001 DROP VIEW IF EXISTS `v_memberships`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_memberships` AS SELECT 
 1 AS `view_id`,
 1 AS `user_id`,
 1 AS `username`,
 1 AS `email`,
 1 AS `password`,
 1 AS `profile_img_path`,
 1 AS `created_at`,
 1 AS `is_removed`,
 1 AS `is_suspended`,
 1 AS `admin_status`,
 1 AS `suspension_end_date`,
 1 AS `membership_id`,
 1 AS `classroom_id`,
 1 AS `role`,
 1 AS `status`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_scores`
--

DROP TABLE IF EXISTS `v_scores`;
/*!50001 DROP VIEW IF EXISTS `v_scores`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_scores` AS SELECT 
 1 AS `view_id`,
 1 AS `membership_id`,
 1 AS `assignment_id`,
 1 AS `max_score`,
 1 AS `marks`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_userlist`
--

DROP TABLE IF EXISTS `v_userlist`;
/*!50001 DROP VIEW IF EXISTS `v_userlist`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_userlist` AS SELECT 
 1 AS `view_id`,
 1 AS `user_id`,
 1 AS `username`,
 1 AS `email`,
 1 AS `profile_img_path`,
 1 AS `created_at`,
 1 AS `is_removed`,
 1 AS `is_suspended`,
 1 AS `admin_status`,
 1 AS `suspension_end_date`,
 1 AS `membership_id`,
 1 AS `classroom_id`,
 1 AS `role`,
 1 AS `status`,
 1 AS `c_name`,
 1 AS `c_created_at`,
 1 AS `c_created_by`,
 1 AS `c_status`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping events for database 'classroomdb2'
--

--
-- Dumping routines for database 'classroomdb2'
--
/*!50003 DROP PROCEDURE IF EXISTS `new_procedure` */;
ALTER DATABASE `classroomdb2` CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `new_procedure`(IN p_classroom_id VARCHAR(50))
BEGIN
	SELECT
        vs.membership_id,
        SUM(vs.max_score) AS total_max_score,
        SUM(COALESCE(vs.marks, 0)) AS total_marks,

        CASE
            WHEN SUM(vs.max_score) = 0 THEN 0
            ELSE
                (SUM(COALESCE(vs.marks, 0))
                / SUM(vs.max_score)) * 100
        END AS mark_percentage

    FROM v_scores vs

    INNER JOIN memberships m
        ON m.membership_id = vs.membership_id

    WHERE m.classroom_id = p_classroom_id
      AND m.role = 'STUDENT'

    GROUP BY vs.membership_id;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
ALTER DATABASE `classroomdb2` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ;
/*!50003 DROP PROCEDURE IF EXISTS `score_procedure` */;
ALTER DATABASE `classroomdb2` CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `score_procedure`(IN p_classroom_id VARCHAR(50))
BEGIN
	SELECT
        vs.membership_id,
        SUM(vs.max_score) AS total_max_score,
        SUM(COALESCE(vs.marks, 0)) AS total_marks,

        CASE
            WHEN SUM(vs.max_score) = 0 THEN 0
            ELSE
                (SUM(COALESCE(vs.marks, 0))
                / SUM(vs.max_score)) * 100
        END AS mark_percentage

    FROM v_scores vs

    INNER JOIN memberships m
        ON m.membership_id = vs.membership_id

    WHERE m.classroom_id = p_classroom_id
      AND m.role = 'STUDENT'

    GROUP BY vs.membership_id;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
ALTER DATABASE `classroomdb2` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ;

--
-- Final view structure for view `v_classroom`
--

/*!50001 DROP VIEW IF EXISTS `v_classroom`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_classroom` AS select concat(`c`.`classroom_id`,':',coalesce(`m`.`membership_id`,'')) AS `view_id`,`c`.`classroom_id` AS `classroom_id`,`c`.`name` AS `name`,`c`.`description` AS `description`,`c`.`subject` AS `subject`,`c`.`student_code` AS `student_code`,`c`.`teacher_code` AS `teacher_code`,`c`.`created_at` AS `created_at`,`c`.`created_by` AS `created_by`,`c`.`mark_visibility` AS `mark_visibility`,`c`.`classroom_status` AS `classroom_status`,`m`.`membership_id` AS `membership_id`,`m`.`role` AS `role`,`m`.`status` AS `status`,`u`.`user_id` AS `user_id`,`u`.`username` AS `username`,`u`.`email` AS `email`,`u`.`profile_img_path` AS `profile_img_path`,`u`.`created_at` AS `u_created_at`,`u`.`is_removed` AS `is_removed`,`u`.`admin_status` AS `admin_status`,`u`.`suspension_end_date` AS `suspension_end_date` from ((`classrooms` `c` left join `memberships` `m` on((`m`.`classroom_id` = `c`.`classroom_id`))) left join `users` `u` on((`u`.`user_id` = `m`.`user_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_comments`
--

/*!50001 DROP VIEW IF EXISTS `v_comments`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_comments` AS with recursive `comment_tree` as (select `c`.`comment_id` AS `comment_id`,`c`.`membership_id` AS `membership_id`,`c`.`content` AS `content`,`c`.`created_at` AS `created_at`,`c`.`edited_at` AS `edited_at`,`c`.`is_private` AS `is_private`,`c`.`announcement_id` AS `announcement_id`,`c`.`assignment_id` AS `assignment_id`,`c`.`parent_comment_id` AS `parent_comment_id`,`c`.`comment_id` AS `root_comment_id`,0 AS `depth` from `comments` `c` where (`c`.`parent_comment_id` is null) union all select `child`.`comment_id` AS `comment_id`,`child`.`membership_id` AS `membership_id`,`child`.`content` AS `content`,`child`.`created_at` AS `created_at`,`child`.`edited_at` AS `edited_at`,`child`.`is_private` AS `is_private`,`child`.`announcement_id` AS `announcement_id`,`child`.`assignment_id` AS `assignment_id`,`child`.`parent_comment_id` AS `parent_comment_id`,`parent`.`root_comment_id` AS `root_comment_id`,(`parent`.`depth` + 1) AS `parent.depth + 1` from (`comments` `child` join `comment_tree` `parent` on((`child`.`parent_comment_id` = `parent`.`comment_id`)))) select `comment_tree`.`comment_id` AS `comment_id`,`comment_tree`.`membership_id` AS `membership_id`,`comment_tree`.`content` AS `content`,`comment_tree`.`created_at` AS `created_at`,`comment_tree`.`edited_at` AS `edited_at`,`comment_tree`.`is_private` AS `is_private`,`comment_tree`.`announcement_id` AS `announcement_id`,`comment_tree`.`assignment_id` AS `assignment_id`,`comment_tree`.`parent_comment_id` AS `parent_comment_id`,`comment_tree`.`root_comment_id` AS `root_comment_id`,`comment_tree`.`depth` AS `depth` from `comment_tree` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_comments_comments`
--

/*!50001 DROP VIEW IF EXISTS `v_comments_comments`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_comments_comments` AS select `c`.`comment_id` AS `comment_id`,`c`.`membership_id` AS `membership_id`,`c`.`content` AS `content`,`c`.`created_at` AS `created_at`,`c`.`edited_at` AS `edited_at`,`c`.`is_private` AS `is_private`,`c`.`parent_comment_id` AS `parent_comment_id` from (`comments` `pc` join `comments` `c` on((`c`.`parent_comment_id` = `pc`.`comment_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_memberships`
--

/*!50001 DROP VIEW IF EXISTS `v_memberships`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_memberships` AS select concat(`u`.`user_id`,':',coalesce(`m`.`membership_id`,'')) AS `view_id`,`u`.`user_id` AS `user_id`,`u`.`username` AS `username`,`u`.`email` AS `email`,`u`.`password` AS `password`,`u`.`profile_img_path` AS `profile_img_path`,`u`.`created_at` AS `created_at`,`u`.`is_removed` AS `is_removed`,`u`.`is_suspended` AS `is_suspended`,`u`.`admin_status` AS `admin_status`,`u`.`suspension_end_date` AS `suspension_end_date`,`m`.`membership_id` AS `membership_id`,`m`.`classroom_id` AS `classroom_id`,`m`.`role` AS `role`,`m`.`status` AS `status` from (`users` `u` left join `memberships` `m` on((`m`.`user_id` = `u`.`user_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_scores`
--

/*!50001 DROP VIEW IF EXISTS `v_scores`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_scores` AS select concat(`m`.`membership_id`,':',`a`.`assignment_id`) AS `view_id`,`m`.`membership_id` AS `membership_id`,`a`.`assignment_id` AS `assignment_id`,`a`.`max_score` AS `max_score`,`s`.`marks` AS `marks` from ((`memberships` `m` join `assignments` `a` on((`a`.`classroom_id` = `m`.`classroom_id`))) left join `submissions` `s` on(((`s`.`assignment_id` = `a`.`assignment_id`) and (`s`.`membership_id` = `m`.`membership_id`)))) where ((`a`.`is_added` = true) and (`a`.`is_deleted` = false) and ((`s`.`status` is null) or (`s`.`status` <> 'HISTORY'))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_userlist`
--

/*!50001 DROP VIEW IF EXISTS `v_userlist`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_userlist` AS select concat(`u`.`user_id`,':',coalesce(`m`.`membership_id`,'')) AS `view_id`,`u`.`user_id` AS `user_id`,`u`.`username` AS `username`,`u`.`email` AS `email`,`u`.`profile_img_path` AS `profile_img_path`,`u`.`created_at` AS `created_at`,`u`.`is_removed` AS `is_removed`,`u`.`is_suspended` AS `is_suspended`,`u`.`admin_status` AS `admin_status`,`u`.`suspension_end_date` AS `suspension_end_date`,`m`.`membership_id` AS `membership_id`,`m`.`classroom_id` AS `classroom_id`,`m`.`role` AS `role`,`m`.`status` AS `status`,`c`.`name` AS `c_name`,`c`.`created_at` AS `c_created_at`,`c`.`created_by` AS `c_created_by`,`c`.`classroom_status` AS `c_status` from ((`users` `u` left join `memberships` `m` on((`m`.`user_id` = `u`.`user_id`))) left join `classrooms` `c` on((`m`.`classroom_id` = `c`.`classroom_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-14  6:20:17
