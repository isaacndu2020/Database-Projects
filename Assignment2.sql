CREATE DATABASE  IF NOT EXISTS `universitydb` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `universitydb`;
-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: localhost    Database: universitydb
-- ------------------------------------------------------
-- Server version	9.3.0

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
-- Table structure for table `course`
--

DROP TABLE IF EXISTS `course`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `course` (
  `course_id` varchar(20) NOT NULL,
  `course_name` varchar(100) NOT NULL,
  `credit_unit` int NOT NULL,
  `department` varchar(50) NOT NULL,
  PRIMARY KEY (`course_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `course`
--

LOCK TABLES `course` WRITE;
/*!40000 ALTER TABLE `course` DISABLE KEYS */;
INSERT INTO `course` VALUES ('BIO101','General Biology',4,'Biology'),('BIO201','Genetics',3,'Biology'),('BIO202','Molecular Biology',3,'Biology'),('BIO203','Cell Biology',3,'Biology'),('BIO301','Ecology',3,'Biology'),('CHM101','General Chemistry',4,'Chemistry'),('CHM201','Organic Chemistry',3,'Chemistry'),('CHM202','Physical Chemistry',4,'Chemistry'),('CHM203','Inorganic Chemistry',3,'Chemistry'),('CHM301','Analytical Chemistry',3,'Chemistry'),('CHM302','Biochemistry',4,'Chemistry'),('CSC101','Introduction to Programming',3,'Computer Science'),('CSC201','Data Structures',3,'Computer Science'),('CSC202','Algorithms',3,'Computer Science'),('CSC203','Web Development',3,'Computer Science'),('CSC204','Mobile App Dev',3,'Computer Science'),('CSC301','Database Systems',3,'Computer Science'),('CSC302','Operating Systems',3,'Computer Science'),('CSC303','Computer Networks',3,'Computer Science'),('CSC304','Cloud Computing',3,'Computer Science'),('CSC305','Cybersecurity',3,'Computer Science'),('CSC306','Distributed Systems',3,'Computer Science'),('CSC307','Blockchain Tech',3,'Computer Science'),('CSC401','Software Engineering',3,'Computer Science'),('CSC402','Artificial Intelligence',4,'Computer Science'),('CSC403','Natural Language Processing',4,'Computer Science'),('CSC404','Deep Learning',4,'Computer Science'),('CSC405','Optimization Methods',3,'Computer Science'),('CSC406','Applied Mathematics for AI',4,'Computer Science'),('CSC407','Reinforcement Learning',4,'Computer Science'),('CSC408','AI Ethics',2,'Computer Science'),('CSC409','Large Language Models',4,'Computer Science'),('CSC410','Machine Learning',4,'Computer Science'),('CSC411','Computer Graphics',3,'Computer Science'),('CSC420','Computer Vision',4,'Computer Science'),('MAT101','Calculus I',3,'Mathematics'),('MAT201','Linear Algebra',3,'Mathematics'),('MAT202','Probability & Statistics',3,'Mathematics'),('MAT203','Statistical Inference',3,'Mathematics'),('MAT301','Differential Equations',3,'Mathematics'),('MAT302','Numerical Analysis',3,'Mathematics'),('MAT303','Discrete Mathematics',3,'Mathematics'),('MAT304','Mathematical Modeling',3,'Mathematics'),('MAT401','Optimization Theory',3,'Mathematics'),('PHY101','General Physics I',4,'Physics'),('PHY201','Modern Physics',3,'Physics'),('PHY202','Quantum Mechanics',4,'Physics'),('PHY203','Electromagnetism',4,'Physics'),('PHY301','Thermodynamics',3,'Physics'),('PHY302','Solid State Physics',3,'Physics');
/*!40000 ALTER TABLE `course` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `enrollment`
--

DROP TABLE IF EXISTS `enrollment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `enrollment` (
  `enroll_id` varchar(20) NOT NULL,
  `student_id` varchar(20) NOT NULL,
  `course_id` varchar(20) NOT NULL,
  `semester` varchar(20) NOT NULL,
  `session` varchar(20) NOT NULL,
  `grade` char(2) DEFAULT NULL,
  PRIMARY KEY (`enroll_id`),
  KEY `fk_student` (`student_id`),
  KEY `fk_course` (`course_id`),
  CONSTRAINT `fk_course` FOREIGN KEY (`course_id`) REFERENCES `course` (`course_id`),
  CONSTRAINT `fk_student` FOREIGN KEY (`student_id`) REFERENCES `student` (`student_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `enrollment`
--

LOCK TABLES `enrollment` WRITE;
/*!40000 ALTER TABLE `enrollment` DISABLE KEYS */;
INSERT INTO `enrollment` VALUES ('ENR001','STU001','CSC406','Fall','2024/2025','A'),('ENR002','STU002','CSC406','Fall','2024/2025','B+'),('ENR003','STU005','CSC406','Fall','2024/2025','A-'),('ENR004','STU007','CSC406','Fall','2024/2025','B'),('ENR005','STU009','CSC406','Fall','2024/2025','A'),('ENR006','STU011','CSC406','Fall','2024/2025','B+'),('ENR007','STU013','CSC406','Fall','2024/2025','A-'),('ENR008','STU015','CSC406','Fall','2024/2025','B'),('ENR009','STU017','CSC406','Fall','2024/2025','A'),('ENR010','STU019','CSC406','Fall','2024/2025','B+'),('ENR011','STU021','CSC406','Fall','2024/2025','A-'),('ENR012','STU023','CSC406','Fall','2024/2025','B'),('ENR013','STU025','CSC406','Fall','2024/2025','A'),('ENR014','STU027','CSC406','Fall','2024/2025','B+'),('ENR015','STU029','CSC406','Fall','2024/2025','A-'),('ENR016','STU031','CSC406','Fall','2024/2025','B'),('ENR017','STU033','CSC406','Fall','2024/2025','A'),('ENR018','STU035','CSC406','Fall','2024/2025','B+'),('ENR019','STU037','CSC406','Fall','2024/2025','A-'),('ENR020','STU039','CSC406','Fall','2024/2025','B'),('ENR021','STU041','CSC406','Fall','2024/2025','A'),('ENR022','STU043','CSC406','Fall','2024/2025','B+'),('ENR023','STU045','CSC406','Fall','2024/2025','A-'),('ENR024','STU047','CSC406','Fall','2024/2025','B'),('ENR025','STU049','CSC406','Fall','2024/2025','A'),('ENR026','STU001','CSC410','Fall','2024/2025','A-'),('ENR027','STU002','CSC402','Fall','2024/2025','B+'),('ENR028','STU003','MAT201','Fall','2024/2025','A'),('ENR029','STU004','PHY101','Fall','2024/2025','B'),('ENR030','STU006','CHM101','Fall','2024/2025','A-'),('ENR031','STU008','BIO101','Fall','2024/2025','B+'),('ENR032','STU010','MAT201','Fall','2024/2025','A'),('ENR033','STU012','PHY101','Fall','2024/2025','B'),('ENR034','STU014','CHM101','Fall','2024/2025','A-'),('ENR035','STU016','BIO101','Fall','2024/2025','B+'),('ENR036','STU018','MAT201','Fall','2024/2025','A'),('ENR037','STU020','PHY101','Fall','2024/2025','B'),('ENR038','STU022','CHM101','Fall','2024/2025','A-'),('ENR039','STU024','BIO101','Fall','2024/2025','B+'),('ENR040','STU026','MAT201','Fall','2024/2025','A'),('ENR041','STU028','PHY101','Fall','2024/2025','B'),('ENR042','STU030','CHM101','Fall','2024/2025','A-'),('ENR043','STU032','BIO101','Fall','2024/2025','B+'),('ENR044','STU034','MAT201','Fall','2024/2025','A'),('ENR045','STU036','PHY101','Fall','2024/2025','B'),('ENR046','STU038','CHM101','Fall','2024/2025','A-'),('ENR047','STU040','BIO101','Fall','2024/2025','B+'),('ENR048','STU042','MAT201','Fall','2024/2025','A'),('ENR049','STU044','PHY101','Fall','2024/2025','B'),('ENR050','STU046','CHM101','Fall','2024/2025','A-'),('ENR051','STU048','BIO101','Fall','2024/2025','B+'),('ENR052','STU050','MAT201','Fall','2024/2025','A'),('ENR053','STU051','CSC406','Fall','2024/2025','A');
/*!40000 ALTER TABLE `enrollment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student`
--

DROP TABLE IF EXISTS `student`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student` (
  `student_id` varchar(20) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `department` varchar(50) NOT NULL,
  `level` int NOT NULL,
  PRIMARY KEY (`student_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student`
--

LOCK TABLES `student` WRITE;
/*!40000 ALTER TABLE `student` DISABLE KEYS */;
INSERT INTO `student` VALUES ('STU001','John','Doe','johndoe@univ.edu','Computer Science',400),('STU002','Jane','Smith','janesmith@univ.edu','Computer Science',400),('STU003','Michael','Brown','michaelb@univ.edu','Mathematics',300),('STU004','Emily','Davis','emilyd@univ.edu','Physics',200),('STU005','David','Wilson','davidw@univ.edu','Computer Science',400),('STU006','Sarah','Miller','sarahm@univ.edu','Chemistry',300),('STU007','James','Taylor','jamest@univ.edu','Computer Science',400),('STU008','Linda','Anderson','lindaa@univ.edu','Biology',200),('STU009','Robert','Thomas','robertt@univ.edu','Computer Science',400),('STU010','Patricia','Jackson','patriciaj@univ.edu','Mathematics',300),('STU011','Charles','White','charlesw@univ.edu','Computer Science',400),('STU012','Barbara','Harris','barbarah@univ.edu','Physics',200),('STU013','Joseph','Martin','josephm@univ.edu','Computer Science',400),('STU014','Elizabeth','Thompson','elizabetht@univ.edu','Chemistry',300),('STU015','Thomas','Garcia','thomasg@univ.edu','Computer Science',400),('STU016','Susan','Martinez','susannm@univ.edu','Biology',200),('STU017','Daniel','Robinson','danielr@univ.edu','Computer Science',400),('STU018','Jessica','Clark','jessicac@univ.edu','Mathematics',300),('STU019','Paul','Rodriguez','paulr@univ.edu','Computer Science',400),('STU020','Karen','Lewis','karenl@univ.edu','Physics',200),('STU021','Mark','Lee','markl@univ.edu','Computer Science',400),('STU022','Nancy','Walker','nancyw@univ.edu','Chemistry',300),('STU023','Donald','Hall','donaldh@univ.edu','Computer Science',400),('STU024','Lisa','Allen','lisaa@univ.edu','Biology',200),('STU025','George','Young','georgey@univ.edu','Computer Science',400),('STU026','Betty','Hernandez','bettyh@univ.edu','Mathematics',300),('STU027','Kenneth','King','kennethk@univ.edu','Computer Science',400),('STU028','Helen','Wright','helenw@univ.edu','Physics',200),('STU029','Steven','Lopez','stevenl@univ.edu','Computer Science',400),('STU030','Sandra','Hill','sandrah@univ.edu','Chemistry',300),('STU031','Edward','Scott','edwards@univ.edu','Computer Science',400),('STU032','Donna','Green','donnag@univ.edu','Biology',200),('STU033','Brian','Adams','briana@univ.edu','Computer Science',400),('STU034','Carol','Baker','carolb@univ.edu','Mathematics',300),('STU035','Ronald','Gonzalez','ronaldg@univ.edu','Computer Science',400),('STU036','Ruth','Nelson','ruthn@univ.edu','Physics',200),('STU037','Anthony','Carter','anthonyc@univ.edu','Computer Science',400),('STU038','Sharon','Mitchell','sharonm@univ.edu','Chemistry',300),('STU039','Kevin','Perez','kevinp@univ.edu','Computer Science',400),('STU040','Michelle','Roberts','micheller@univ.edu','Biology',200),('STU041','Jason','Turner','jasont@univ.edu','Computer Science',400),('STU042','Laura','Phillips','laurap@univ.edu','Mathematics',300),('STU043','Matthew','Campbell','matthewc@univ.edu','Computer Science',400),('STU044','Stephanie','Parker','stephaniep@univ.edu','Physics',200),('STU045','Gary','Evans','garye@univ.edu','Computer Science',400),('STU046','Deborah','Edwards','deborahed@univ.edu','Chemistry',300),('STU047','Timothy','Collins','timothyc@univ.edu','Computer Science',400),('STU048','Cynthia','Stewart','cynthias@univ.edu','Biology',200),('STU049','Jeffrey','Sanchez','jeffreys@univ.edu','Computer Science',400),('STU050','Kathleen','Morris','kathleenm@univ.edu','Mathematics',300),('STU051','Ryan','Rogers','ryanr@univ.edu','Computer Science',400);
/*!40000 ALTER TABLE `student` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-28 15:55:11
