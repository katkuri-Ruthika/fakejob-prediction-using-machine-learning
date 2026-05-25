-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Mar 28, 2023 at 11:38 AM
-- Server version: 5.7.36
-- PHP Version: 7.4.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `fakejobdetectionproject`
--
CREATE DATABASE IF NOT EXISTS `fakejobdetectionproject` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `fakejobdetectionproject`;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
CREATE TABLE IF NOT EXISTS `auth_group` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
CREATE TABLE IF NOT EXISTS `auth_group_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissions_group_id_b120cbf9` (`group_id`),
  KEY `auth_group_permissions_permission_id_84c5c92e` (`permission_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
CREATE TABLE IF NOT EXISTS `auth_permission` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  KEY `auth_permission_content_type_id_2f476e4b` (`content_type_id`)
) ENGINE=MyISAM AUTO_INCREMENT=41 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add dataset', 7, 'add_dataset'),
(26, 'Can change dataset', 7, 'change_dataset'),
(27, 'Can delete dataset', 7, 'delete_dataset'),
(28, 'Can view dataset', 7, 'view_dataset'),
(29, 'Can add user model', 8, 'add_usermodel'),
(30, 'Can change user model', 8, 'change_usermodel'),
(31, 'Can delete user model', 8, 'delete_usermodel'),
(32, 'Can view user model', 8, 'view_usermodel'),
(33, 'Can add job model', 9, 'add_jobmodel'),
(34, 'Can change job model', 9, 'change_jobmodel'),
(35, 'Can delete job model', 9, 'delete_jobmodel'),
(36, 'Can view job model', 9, 'view_jobmodel'),
(37, 'Can add predict model', 10, 'add_predictmodel'),
(38, 'Can change predict model', 10, 'change_predictmodel'),
(39, 'Can delete predict model', 10, 'delete_predictmodel'),
(40, 'Can view predict model', 10, 'view_predictmodel');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
CREATE TABLE IF NOT EXISTS `auth_user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
CREATE TABLE IF NOT EXISTS `auth_user_groups` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_user_id_6a12ed8b` (`user_id`),
  KEY `auth_user_groups_group_id_97559544` (`group_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
CREATE TABLE IF NOT EXISTS `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permissions_user_id_a95ead1b` (`user_id`),
  KEY `auth_user_user_permissions_permission_id_1fbb5f2c` (`permission_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `dataset`
--

DROP TABLE IF EXISTS `dataset`;
CREATE TABLE IF NOT EXISTS `dataset` (
  `data_id` int(11) NOT NULL AUTO_INCREMENT,
  `data_set` varchar(100) NOT NULL,
  `dt_Accuracy` double DEFAULT NULL,
  `dt_Precision` double DEFAULT NULL,
  `dt_Recall` double DEFAULT NULL,
  `dt_F1_Score` double DEFAULT NULL,
  `dt_algo` varchar(50) DEFAULT NULL,
  `lr_Accuracy` double DEFAULT NULL,
  `lr_F1_Score` double DEFAULT NULL,
  `lr_Precision` double DEFAULT NULL,
  `lr_Recall` double DEFAULT NULL,
  `lr_algo` varchar(50) DEFAULT NULL,
  `nb_Accuracy` double DEFAULT NULL,
  `nb_F1_Score` double DEFAULT NULL,
  `nb_Precision` double DEFAULT NULL,
  `nb_Recall` double DEFAULT NULL,
  `nb_algo` varchar(50) DEFAULT NULL,
  `rf_Accuracy` double DEFAULT NULL,
  `rf_F1_Score` double DEFAULT NULL,
  `rf_Precision` double DEFAULT NULL,
  `rf_Recall` double DEFAULT NULL,
  `rf_algo` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`data_id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `dataset`
--

INSERT INTO `dataset` (`data_id`, `data_set`, `dt_Accuracy`, `dt_Precision`, `dt_Recall`, `dt_F1_Score`, `dt_algo`, `lr_Accuracy`, `lr_F1_Score`, `lr_Precision`, `lr_Recall`, `lr_algo`, `nb_Accuracy`, `nb_F1_Score`, `nb_Precision`, `nb_Recall`, `nb_algo`, `rf_Accuracy`, `rf_F1_Score`, `rf_Precision`, `rf_Recall`, `rf_algo`) VALUES
(1, 'files/fake_job_postings_kvMAcBa.csv', 0.9630872483221476, 0.7723023516871209, 0.7723023516871209, 0.7723023516871209, 'DecisionTreeClassifier', 0.9640193885160329, 0.6521628691089978, 0.6001535890177421, 0.8794955613034041, 'Logistic Regression', 0.9640193885160329, 0.6210487476238952, 0.5748898678414097, 0.9818949343339587, 'Naive-Bayes', 0.9724086502609992, 0.7981120175777674, 0.751905284199712, 0.8684344204002845, 'RandomForestClassifier'),
(2, 'files/fake_job_postings_0osfd3G.csv', 0.9630872483221476, 0.7744076617851485, 0.7721170322684887, 0.7732568863748155, 'DecisionTreeClassifier', 0.9640193885160329, 0.6521628691089978, 0.6001535890177421, 0.8794955613034041, 'Logistic Regression', 0.9640193885160329, 0.6210487476238952, 0.5748898678414097, 0.9818949343339587, 'Naive-Bayes', 0.9718493661446681, 0.7945404693360851, 0.7495079748803489, 0.8626280629159708, 'RandomForestClassifier');

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
CREATE TABLE IF NOT EXISTS `django_admin_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6` (`user_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
CREATE TABLE IF NOT EXISTS `django_content_type` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=MyISAM AUTO_INCREMENT=11 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(2, 'auth', 'permission'),
(3, 'auth', 'group'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(6, 'sessions', 'session'),
(7, 'adminapp', 'dataset'),
(8, 'mainapp', 'usermodel'),
(9, 'userapp', 'jobmodel'),
(10, 'userapp', 'predictmodel');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
CREATE TABLE IF NOT EXISTS `django_migrations` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=31 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2023-03-28 11:09:11.426439'),
(2, 'auth', '0001_initial', '2023-03-28 11:09:13.440740'),
(3, 'admin', '0001_initial', '2023-03-28 11:09:14.007511'),
(4, 'admin', '0002_logentry_remove_auto_add', '2023-03-28 11:09:14.014416'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2023-03-28 11:09:14.026175'),
(6, 'adminapp', '0001_initial', '2023-03-28 11:09:14.466726'),
(7, 'adminapp', '0002_rename_accuracy_dataset_dt_accuracy_and_more', '2023-03-28 11:09:16.027101'),
(8, 'adminapp', '0003_alter_dataset_dt_algo_alter_dataset_lr_algo_and_more', '2023-03-28 11:09:16.041941'),
(9, 'contenttypes', '0002_remove_content_type_name', '2023-03-28 11:09:16.145293'),
(10, 'auth', '0002_alter_permission_name_max_length', '2023-03-28 11:09:16.206756'),
(11, 'auth', '0003_alter_user_email_max_length', '2023-03-28 11:09:16.255684'),
(12, 'auth', '0004_alter_user_username_opts', '2023-03-28 11:09:16.262690'),
(13, 'auth', '0005_alter_user_last_login_null', '2023-03-28 11:09:16.317810'),
(14, 'auth', '0006_require_contenttypes_0002', '2023-03-28 11:09:16.319850'),
(15, 'auth', '0007_alter_validators_add_error_messages', '2023-03-28 11:09:16.327810'),
(16, 'auth', '0008_alter_user_username_max_length', '2023-03-28 11:09:16.389086'),
(17, 'auth', '0009_alter_user_last_name_max_length', '2023-03-28 11:09:16.448926'),
(18, 'auth', '0010_alter_group_name_max_length', '2023-03-28 11:09:16.499113'),
(19, 'auth', '0011_update_proxy_permissions', '2023-03-28 11:09:16.507120'),
(20, 'auth', '0012_alter_user_first_name_max_length', '2023-03-28 11:09:16.571489'),
(21, 'mainapp', '0001_initial', '2023-03-28 11:09:16.615095'),
(22, 'mainapp', '0002_remove_usermodel_user_address_and_more', '2023-03-28 11:09:16.829752'),
(23, 'mainapp', '0003_usermodel_user_status', '2023-03-28 11:09:16.936536'),
(24, 'sessions', '0001_initial', '2023-03-28 11:09:17.018404'),
(25, 'userapp', '0001_initial', '2023-03-28 11:09:17.064773'),
(26, 'userapp', '0002_jobmodel_user_url', '2023-03-28 11:09:17.155829'),
(27, 'userapp', '0003_predictmodel', '2023-03-28 11:09:17.514508'),
(28, 'userapp', '0004_jobmodel_job_status', '2023-03-28 11:09:17.651537'),
(29, 'userapp', '0005_alter_jobmodel_job_benefits_and_more', '2023-03-28 11:09:21.104641'),
(30, 'userapp', '0006_alter_jobmodel_job_benefits_and_more', '2023-03-28 11:09:23.421634');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
CREATE TABLE IF NOT EXISTS `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('9us6piv9uz94rm56ctyv9ngxyb4nel5q', 'eyJ1c2VyX2lkIjoxfQ:1ph7G0:StejApLU0jNa9_ZWkx61upUf_ftYk4k3ZgWV5cIyazo', '2023-04-11 11:12:52.581655');

-- --------------------------------------------------------

--
-- Table structure for table `job_details`
--

DROP TABLE IF EXISTS `job_details`;
CREATE TABLE IF NOT EXISTS `job_details` (
  `job_id` int(11) NOT NULL AUTO_INCREMENT,
  `job_title` longtext NOT NULL,
  `job_location` longtext NOT NULL,
  `job_dept` longtext NOT NULL,
  `job_com_profile` longtext NOT NULL,
  `job_description` longtext NOT NULL,
  `job_requirement` longtext NOT NULL,
  `job_benefits` longtext NOT NULL,
  `job_req_experience` longtext NOT NULL,
  `job_req_education` longtext NOT NULL,
  `job_industry` longtext NOT NULL,
  `job_function` longtext NOT NULL,
  `job_salary_range` longtext NOT NULL,
  `job_emp_type` longtext NOT NULL,
  `user_url_id` int(11) DEFAULT NULL,
  `job_status` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`job_id`),
  KEY `job_Details_user_url_id_8a7654f2` (`user_url_id`)
) ENGINE=MyISAM AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `job_details`
--

INSERT INTO `job_details` (`job_id`, `job_title`, `job_location`, `job_dept`, `job_com_profile`, `job_description`, `job_requirement`, `job_benefits`, `job_req_experience`, `job_req_education`, `job_industry`, `job_function`, `job_salary_range`, `job_emp_type`, `user_url_id`, `job_status`) VALUES
(1, 'IC&E Technician Mt Poso', 'US, NJ, JeUS, CA, Bakersfield, CA / Mt. Posorsey City', 'Oil & Energy', 'Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â Staffing &amp; Recruiting done right for the Oil &amp; Energy Industry!Represented candidates are automatically granted the following perks: Expert negotiations on your behalf, maximizing your compensation package and implimenting ongoing increasesÂ Significant signing bonus by Refined Resources (in addition to any potential signing bonuses our client companies offer)1 Year access to AnyPerk: significant corporate discounts on cell phones, event tickets, house cleaning and everything inbetween. Â You\'ll save thousands on daily expendituresÂ Professional Relocation Services for out of town candidates* All candidates are encouraged to participate in our Referral Bonus Program ranging anywhere from $500 - $1,000 for all successfully hired candidates... referred directly to the Refined Resources teamPlease submit referrals via online Referral FormThank you and we look forward to working with y', 'IC&amp;E Technician | Bakersfield, CA Mt. PosoPrincipal Duties and Responsibilities:Â Calibrates, tests, maintains, troubleshoots, and installs all power plant instrumentation, control systems and electrical equipment.Performs maintenance on motor control centers, motor operated valves, generators, excitation equipment and motors.Performs preventive, predictive and corrective maintenance on equipment, coordinating work with various team members.Designs and installs new equipment and/or system modifications.Troubleshoots and performs maintenance on DC backup power equipment, process controls, programmable logic controls (PLC), and emission monitoring equipment.Uses maintenance reporting system to record time and material use, problem identified and corrected, and further action required; provides complete history of maintenance on equipment.Schedule, coordinate, work with and monitor contractors on specific tasks, as required.Follows safe working practices at all times.Identifies safety hazards and recommends ', 'Â QualificationsKnowledge, Skills &amp; Abilities:Â A high school diploma or GED is required. Must have a valid driverâ€™s license. Ability to read, write, and communicate effectively in English.Â Â Good math skills.Â Four years of experience as an I&amp;C Technician and/or Electrician in a power plant environment, preferably with a strong electrical background, up to and including, voltages to 15 KV to provide the following:Demonstrated knowledge of electrical equipment, electronics, schematics, basics of chemistry and physics and controls and instrumentation.Demonstrated knowledge of safe work practices associated with a power plant environment.Demonstrated ability to calibrate I&amp;C systems and equipment, including analytic equipment.Demonstrated ability to configure and operate various test instruments and equipment, as necessary, to troubleshoot and repair plant equipment including, but not limited to, distributed control systems, programmable logic controllers, motor control centers, transformers, gen', 'BENEFITSWhat is offered:Competitive compensation package100% matched retirement fundAnnual vacations paid for by companySignificant bonus structureOpportunity for advancementÂ Full benefits packageAnnual performance reviews and base salary increasesAnnual cost of living increasesÂ Sound, clean, safe and enjoyable working environment &amp; Company CultureWorld renound management and executive team who promote from within, leverage careers and invest in employees for the long-term success of their careers and overall company/employee goalsPlease Apply for Immediate Consideration.Â Qualified candidates contact:Â Darren Lawson | VP of Recruiting |Â #EMAIL_395225df8eed70288fc67310349d63d49d5f2ca6bc14dbb5dcbf9296069ad88c#Â | #PHONE_70128aad0c118273b0c2198a08d528591b932924e165b6a8d1272a6f9e2763d1#Â Â Â Â ', 'Mid-Senior level', 'High School or equivalent', 'Oil & Energy', 'Other', '95000', 'Full-time', 1, '1'),
(2, 'Marketing Intern', 'US, NY, New York', 'Marketing', 'We help teachers get safe', 'Food52, a fast-growing', 'Experience with content management systems', 'food', '3years', 'Bachelor\'s Degree', 'IT', 'Sales', '95000-115000', 'Full-time', 1, '0'),
(3, 'IC&E Technician Mt Poso', 'US, NJ, JeUS, CA, Bakersfield, CA / Mt. Posorsey City', 'Oil & Energy', 'Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â  Â Staffing &amp; Recruiting done right for the Oil &amp; Energy Industry!Represented candidates are automatically granted the following perks: Expert negotiations on your behalf, maximizing your compensation package and implimenting ongoing increasesÂ Significant signing bonus by Refined Resources (in addition to any potential signing bonuses our client companies offer)1 Year access to AnyPerk: significant corporate discounts on cell phones, event tickets, house cleaning and everything inbetween. Â You\'ll save thousands on daily expendituresÂ Professional Relocation Services for out of town candidates* All candidates are encouraged to participate in our Referral Bonus Program ranging anywhere from $500 - $1,000 for all successfully hired candidates... referred directly to the Refined Resources teamPlease submit referrals via online Referral FormThank you and we look forward to working with y', 'IC&amp;E Technician | Bakersfield, CA Mt. PosoPrincipal Duties and Responsibilities:Â Calibrates, tests, maintains, troubleshoots, and installs all power plant instrumentation, control systems and electrical equipment.Performs maintenance on motor control centers, motor operated valves, generators, excitation equipment and motors.Performs preventive, predictive and corrective maintenance on equipment, coordinating work with various team members.Designs and installs new equipment and/or system modifications.Troubleshoots and performs maintenance on DC backup power equipment, process controls, programmable logic controls (PLC), and emission monitoring equipment.Uses maintenance reporting system to record time and material use, problem identified and corrected, and further action required; provides complete history of maintenance on equipment.Schedule, coordinate, work with and monitor contractors on specific tasks, as required.Follows safe working practices at all times.Identifies safety hazards and recommends ', 'Â QualificationsKnowledge, Skills &amp; Abilities:Â A high school diploma or GED is required. Must have a valid driverâ€™s license. Ability to read, write, and communicate effectively in English.Â Â Good math skills.Â Four years of experience as an I&amp;C Technician and/or Electrician in a power plant environment, preferably with a strong electrical background, up to and including, voltages to 15 KV to provide the following:Demonstrated knowledge of electrical equipment, electronics, schematics, basics of chemistry and physics and controls and instrumentation.Demonstrated knowledge of safe work practices associated with a power plant environment.Demonstrated ability to calibrate I&amp;C systems and equipment, including analytic equipment.Demonstrated ability to configure and operate various test instruments and equipment, as necessary, to troubleshoot and repair plant equipment including, but not limited to, distributed control systems, programmable logic controllers, motor control centers, transformers, gen', 'BENEFITSWhat is offered:Competitive compensation package100% matched retirement fundAnnual vacations paid for by companySignificant bonus structureOpportunity for advancementÂ Full benefits packageAnnual performance reviews and base salary increasesAnnual cost of living increasesÂ Sound, clean, safe and enjoyable working environment &amp; Company CultureWorld renound management and executive team who promote from within, leverage careers and invest in employees for the long-term success of their careers and overall company/employee goalsPlease Apply for Immediate Consideration.Â Qualified candidates contact:Â Darren Lawson | VP of Recruiting |Â #EMAIL_395225df8eed70288fc67310349d63d49d5f2ca6bc14dbb5dcbf9296069ad88c#Â | #PHONE_70128aad0c118273b0c2198a08d528591b932924e165b6a8d1272a6f9e2763d1#Â Â Â Â ', 'Mid-Senior level', 'High School or equivalent', 'Oil & Energy', 'Other', '95000', 'Full-time', 1, '1'),
(4, 'Marketing Intern', 'US, NY, New York', 'cse', 'codebook', 'looking for web development', 'Experience with content management systems', 'travel', '4years', 'btech', 'it', 'web development', '961112', 'part-time', 1, '1'),
(5, 'Marketing Intern', 'US, NY, New York', 'Marketing', 'We help teachers get safe', 'Food52, a fast-growing', 'Experience with content management systems', 'food', '3years', 'Bachelor\'s Degree', 'IT', 'Other', '95000-115000', 'part-time', 1, '0');

-- --------------------------------------------------------

--
-- Table structure for table `predict_details`
--

DROP TABLE IF EXISTS `predict_details`;
CREATE TABLE IF NOT EXISTS `predict_details` (
  `job_id` int(11) NOT NULL AUTO_INCREMENT,
  `job_title` varchar(100) NOT NULL,
  `job_location` varchar(100) NOT NULL,
  `job_dept` varchar(100) NOT NULL,
  `job_com_profile` varchar(100) NOT NULL,
  `job_description` varchar(100) NOT NULL,
  `job_requirement` varchar(100) NOT NULL,
  `job_benefits` varchar(100) NOT NULL,
  `job_req_experience` varchar(100) NOT NULL,
  `job_req_education` varchar(100) NOT NULL,
  `job_industry` varchar(100) NOT NULL,
  `job_function` varchar(100) NOT NULL,
  `job_salary_range` varchar(100) NOT NULL,
  `job_emp_type` varchar(100) NOT NULL,
  `user_id_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`job_id`),
  KEY `predict_Details_user_id_id_7d6fde9f` (`user_id_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `user_details`
--

DROP TABLE IF EXISTS `user_details`;
CREATE TABLE IF NOT EXISTS `user_details` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_username` varchar(100) NOT NULL,
  `user_email` varchar(100) NOT NULL,
  `user_password` varchar(100) NOT NULL,
  `user_contact` varchar(15) NOT NULL,
  `user_image` varchar(100) NOT NULL,
  `user_dob` date DEFAULT NULL,
  `user_occupation` longtext,
  `user_status` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`user_id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `user_details`
--

INSERT INTO `user_details` (`user_id`, `user_username`, `user_email`, `user_password`, `user_contact`, `user_image`, `user_dob`, `user_occupation`, `user_status`) VALUES
(1, 'user', 'user1@email.com', '0000', '9696969696', 'user/images/g1.jpg', '2023-03-01', 'hadhvjav', 'accepted');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
