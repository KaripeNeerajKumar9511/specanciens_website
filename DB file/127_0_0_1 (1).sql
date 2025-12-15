-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 13, 2025 at 03:35 PM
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
-- Database: `chatbot`
--
CREATE DATABASE IF NOT EXISTS `chatbot` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `chatbot`;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
(25, 'Can add report analysis', 7, 'add_reportanalysis'),
(26, 'Can change report analysis', 7, 'change_reportanalysis'),
(27, 'Can delete report analysis', 7, 'delete_reportanalysis'),
(28, 'Can view report analysis', 7, 'view_reportanalysis');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user`
--

CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(7, 'MyChatBot', 'reportanalysis'),
(6, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` int(11) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'MyChatBot', '0001_initial', '2025-10-04 06:36:07.028070'),
(2, 'MyChatBot', '0002_remove_doctor_hospital_remove_doctor_specialization_and_more', '2025-10-04 06:36:07.705214'),
(3, 'MyChatBot', '0003_initial', '2025-10-04 06:36:07.714745'),
(4, 'contenttypes', '0001_initial', '2025-10-04 06:36:07.743537'),
(5, 'auth', '0001_initial', '2025-10-04 06:36:08.113585'),
(6, 'admin', '0001_initial', '2025-10-04 06:36:08.202787'),
(7, 'admin', '0002_logentry_remove_auto_add', '2025-10-04 06:36:08.214785'),
(8, 'admin', '0003_logentry_add_action_flag_choices', '2025-10-04 06:36:08.225450'),
(9, 'contenttypes', '0002_remove_content_type_name', '2025-10-04 06:36:08.272946'),
(10, 'auth', '0002_alter_permission_name_max_length', '2025-10-04 06:36:08.324109'),
(11, 'auth', '0003_alter_user_email_max_length', '2025-10-04 06:36:08.351581'),
(12, 'auth', '0004_alter_user_username_opts', '2025-10-04 06:36:08.361403'),
(13, 'auth', '0005_alter_user_last_login_null', '2025-10-04 06:36:08.404482'),
(14, 'auth', '0006_require_contenttypes_0002', '2025-10-04 06:36:08.409661'),
(15, 'auth', '0007_alter_validators_add_error_messages', '2025-10-04 06:36:08.417296'),
(16, 'auth', '0008_alter_user_username_max_length', '2025-10-04 06:36:08.430756'),
(17, 'auth', '0009_alter_user_last_name_max_length', '2025-10-04 06:36:08.444894'),
(18, 'auth', '0010_alter_group_name_max_length', '2025-10-04 06:36:08.459425'),
(19, 'auth', '0011_update_proxy_permissions', '2025-10-04 06:36:08.467168'),
(20, 'auth', '0012_alter_user_first_name_max_length', '2025-10-04 06:36:08.480371'),
(21, 'sessions', '0001_initial', '2025-10-04 06:36:08.505434');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `mychatbot_reportanalysis`
--

CREATE TABLE `mychatbot_reportanalysis` (
  `id` int(11) NOT NULL,
  `patient_name` varchar(200) NOT NULL,
  `age` int(11) NOT NULL,
  `gender` varchar(50) NOT NULL,
  `bp` varchar(50) DEFAULT NULL,
  `diabetic` varchar(50) DEFAULT NULL,
  `hyperthyroidism` varchar(50) DEFAULT NULL,
  `health_issues` longtext DEFAULT NULL,
  `report_urls` longtext NOT NULL,
  `ai_result` longtext NOT NULL,
  `created_at` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `mychatbot_reportanalysis`
--

INSERT INTO `mychatbot_reportanalysis` (`id`, `patient_name`, `age`, `gender`, `bp`, `diabetic`, `hyperthyroidism`, `health_issues`, `report_urls`, `ai_result`, `created_at`) VALUES
(1, 'Karipe Neeraj Kumar', 21, 'Male', '120/80', 'No', 'No', 'fever', '[]', '{\"patientInfo\": {\"name\": \"Karipe Neeraj Kumar\", \"age\": 21, \"gender\": \"Male\", \"bp\": \"120/80\", \"diabetic\": \"No\", \"hyperthyroidism\": \"No\", \"healthIssues\": \"fever\"}, \"reportAnalyses\": [], \"overallSummary\": \"No reports available for analysis. Patient presents with fever. Further investigation is required to determine the cause of the fever.\", \"doctorRecommendations\": [\"Obtain necessary lab reports (e.g., CBC, CRP, blood culture) to identify the etiology of the fever.\", \"Monitor vital signs regularly, including temperature, heart rate, and blood pressure.\", \"Consider symptomatic treatment for fever, such as antipyretics, while awaiting lab results.\", \"Inquire about recent travel history and potential exposures to infectious diseases.\"]}', '2025-10-04 06:42:00.738088'),
(2, 'Karipe Neeraj Kumar', 21, 'Male', '120/80', 'No', 'No', 'fever', '[]', '{\"patientInfo\": {\"name\": \"Karipe Neeraj Kumar\", \"age\": \"21\", \"gender\": \"Male\", \"bp\": \"120/80\", \"diabetic\": \"No\", \"hyperthyroidism\": \"No\", \"healthIssues\": \"fever\"}, \"reportAnalyses\": [{\"reportUrl\": \"N/A (No reports uploaded)\", \"findings\": \"No reports provided for analysis. Therefore, no findings can be determined.\", \"possibleConditions\": [], \"labResults\": {}, \"doctorNotes\": \"No reports were available to inform diagnostic possibilities.  The fever should be further evaluated through appropriate lab work (e.g., CBC, blood culture if indicated) and physical examination to determine the underlying cause.\"}], \"overallSummary\": \"The patient, Karipe Neeraj Kumar, is a 21-year-old male presenting with fever.  His blood pressure is within normal limits, and he denies a history of diabetes or hyperthyroidism. No specific lab reports were provided for detailed analysis. Further investigation is required to determine the etiology of the fever.\", \"doctorRecommendations\": [\"Obtain a detailed history of the fever, including onset, duration, associated symptoms (e.g., chills, sweats, cough, sore throat, headache, body aches, rash), and potential exposures.\", \"Perform a thorough physical examination, paying close attention to vital signs, lymph nodes, respiratory system, and skin.\", \"Order appropriate laboratory tests, such as a complete blood count (CBC) with differential, electrolytes, renal function tests, liver function tests, urinalysis, and inflammatory markers (e.g., ESR, CRP). Consider blood cultures if sepsis is suspected. Depending on the clinical presentation, consider testing for specific infectious agents (e.g., influenza, SARS-CoV-2, mononucleosis, malaria).\", \"Based on the history, physical examination, and laboratory results, consider a differential diagnosis including viral infections, bacterial infections, and non-infectious causes of fever.\", \"Provide supportive care, including antipyretics (e.g., acetaminophen, ibuprofen) and hydration.\", \"Instruct the patient to return for follow-up if symptoms worsen or do not improve within a few days.\"]}', '2025-10-04 06:53:46.494640'),
(3, 'Karipe Neeraj Kumar', 30, 'Male', '120/80', 'Type 1', 'Hyperthyroidism', 'high fever', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1759561021/idct1neoj0w4dng17zw9.jpg\"]', '{\"patientInfo\": {\"name\": \"Karipe Neeraj Kumar\", \"age\": 30, \"gender\": \"Male\", \"bp\": \"120/80\", \"diabetic\": \"Type 1\", \"hyperthyroidism\": \"Hyperthyroidism\", \"healthIssues\": \"high fever\"}, \"reportAnalyses\": [{\"reportUrl\": \"https://res.cloudinary.com/dxsafjcl4/image/upload/v1759561021/idct1neoj0w4dng17zw9.jpg\", \"detailedFindings\": \"The provided data indicates that the uploaded file is an image (WhatsApp Image 2025-10-04 at 12.11.00_ea517985.jpg).  Without the actual image content, a specific medical analysis cannot be performed. Further analysis requires visual information present in the image.\", \"labResults\": {}, \"anomalies\": [], \"possibleConditions\": [], \"doctorNotes\": \"Needs image to be analyzed to be more descriptive about patient condition\"}], \"overallSummary\": \"Patient Karipe Neeraj Kumar is a 30-year-old male with Type 1 diabetes, hyperthyroidism, and a high fever. A single image file was provided, but it needs to be reviewed for content to provide further analysis in relation to the presenting fever, diabetes and hyperthyroidsm conditions.\", \"doctorRecommendations\": [\"The image file at the provided URL must be visually inspected to determine its contents and relevance to the patient\'s current condition (high fever, diabetes, and hyperthyroidism).\", \"Depending on the image content (e.g., lab results, scan images, lesion), further diagnostic tests or treatments may be necessary.\", \"Given the patient\'s high fever, consider ordering a CBC (Complete Blood Count), blood cultures, and other relevant tests to rule out infection.\", \"Monitor thyroid hormone levels (T3, T4, TSH) given the patient\'s history of hyperthyroidism, as the fever could be related to a thyroid storm, especially given type 1 diabetes history.\", \"Because of type 1 diabetes, monitor blood sugar closely.\"]}', '2025-10-04 06:57:07.772128'),
(4, 'Karipe Neeraj Kumar', 30, 'Male', '120/80', 'Type 1', 'Hyperthyroidism', 'high fever', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1759561211/asttvdhzfxol6hrnhx1g.jpg\"]', '{\"patientInfo\": {\"name\": \"Karipe Neeraj Kumar\", \"age\": 30, \"gender\": \"Male\", \"bp\": \"120/80\", \"diabetic\": \"Type 1\", \"hyperthyroidism\": \"Hyperthyroidism\", \"healthIssues\": \"high fever\"}, \"reportAnalyses\": [{\"reportUrl\": \"https://res.cloudinary.com/dxsafjcl4/image/upload/v1759561211/asttvdhzfxol6hrnhx1g.jpg\", \"detailedFindings\": \"The provided file is an image. Without being able to see the image, a complete and accurate medical diagnosis is impossible. However, based on the patient\'s known health issues (Type 1 Diabetes, Hyperthyroidism, and high fever), here\'s what a doctor might look for in a visual assessment:\", \"labResults\": {}, \"anomalies\": [], \"possibleConditions\": [\"Infection (bacterial, viral, or fungal)\", \"Hyperthyroid storm\", \"Diabetic ketoacidosis (DKA)\", \"Complications related to uncontrolled diabetes and/or hyperthyroidism\", \"Abscess\", \"Cellulitis\", \"Drug reaction\"], \"doctorNotes\": \"The doctor will assess overall appearance, looking for signs of distress, dehydration, skin rashes, swelling, or other visible abnormalities. They might check skin turgor for dehydration. An examination of the throat, ears, and nose would be performed to find the source of infection. Palpation of the thyroid gland for swelling or tenderness.\", \"suggestedTests\": [\"Complete Blood Count (CBC)\", \"Comprehensive Metabolic Panel (CMP)\", \"Thyroid Stimulating Hormone (TSH)\", \"Free T4\", \"Blood Glucose\", \"HbA1c\", \"Urinalysis\", \"Blood Cultures (if infection suspected)\", \"Chest X-Ray (if respiratory symptoms present)\", \"Influenza and COVID-19 testing (depending on local prevalence)\"], \"suggestedMedications\": [\"Antipyretics (e.g., Acetaminophen, Ibuprofen) to manage fever (over-the-counter, but consult doctor for appropriate dosage)\", \"Insulin (for Type 1 Diabetes, dosage adjustment may be needed)\", \"Anti-thyroid medications (e.g., Methimazole, Propylthiouracil) - check current dosage and adherence.\", \"IV Fluids (if dehydrated)\", \"Antibiotics (if bacterial infection suspected)\", \"Electrolyte replacement (if imbalances detected)\"], \"contactDoctor\": \"Contact a doctor IMMEDIATELY due to the combination of Type 1 Diabetes, Hyperthyroidism, and high fever. This requires prompt medical evaluation and intervention.\"}], \"overallSummary\": \"The patient Karipe Neeraj Kumar, a 30-year-old male with Type 1 Diabetes, Hyperthyroidism, and a high fever, requires urgent medical attention. The image file associated with the report could contain vital clues, but it\'s not analyzable by this AI without vision capabilities. Based on the symptoms and conditions, several serious possibilities must be ruled out. Immediate consultation with a healthcare professional is critical for proper diagnosis and treatment.\", \"doctorRecommendations\": [\"Conduct a thorough physical examination.\", \"Order all suggested tests immediately.\", \"Assess for signs of infection, DKA, or thyroid storm.\", \"Adjust insulin and thyroid medication as needed.\", \"Consider hospitalization for close monitoring and treatment.\", \"Provide supportive care, including hydration and fever management.\"]}', '2025-10-04 07:00:19.996277'),
(5, 'Karipe Neeraj Kumar', 20, 'Male', '120/80', 'Type 1', 'Hyperthyroidism', 'high fever', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1759561248/cr9wlcqsvjzbxfgnt6hk.jpg\"]', '{\"patientInfo\": {\"name\": \"Karipe Neeraj Kumar\", \"age\": 20, \"gender\": \"Male\", \"bp\": \"120/80\", \"diabetic\": \"Type 1\", \"hyperthyroidism\": \"Hyperthyroidism\", \"healthIssues\": \"high fever\"}, \"reportAnalyses\": [{\"reportUrl\": \"https://res.cloudinary.com/dxsafjcl4/image/upload/v1759561248/cr9wlcqsvjzbxfgnt6hk.jpg\", \"detailedFindings\": \"The provided file is an image. Without being able to visually inspect the image, I cannot provide specific findings. If it\'s a medical image (e.g., X-ray, scan), a doctor will look for abnormalities relevant to the patient\'s condition (high fever, Type 1 diabetes, hyperthyroidism). For example, they may look for signs of infection (related to fever), complications of diabetes, or thyroid enlargement.\", \"labResults\": {}, \"anomalies\": [], \"possibleConditions\": [\"Infection (causing high fever)\", \"Hyperthyroidism exacerbation\", \"Diabetic ketoacidosis (DKA) or Hyperosmolar Hyperglycemic State (HHS) secondary to infection\"], \"doctorNotes\": \"The doctor should visually inspect the image to identify any relevant abnormalities or findings that correlate with the patient\'s symptoms and pre-existing conditions. They should pay close attention to any signs of infection, thyroid enlargement or complications related to diabetes.\", \"suggestedTests\": [\"Complete Blood Count (CBC) to assess for infection\", \"Blood cultures if infection is suspected\", \"Thyroid function tests (T3, T4, TSH) to assess thyroid hormone levels\", \"Blood glucose levels to monitor diabetes control\", \"Electrolyte panel to assess for imbalances\", \"Ketone levels (blood or urine) to rule out DKA\", \"HbA1c to assess long-term glycemic control\"], \"suggestedMedications\": [\"Antipyretics (e.g., acetaminophen, ibuprofen) for fever reduction\", \"Insulin therapy adjustment (if blood glucose is elevated)\", \"Antibiotics (if bacterial infection is suspected)\", \"Thyroid medication adjustment (if thyroid function tests are abnormal)\"], \"contactDoctor\": \"Contact a doctor immediately. High fever in a patient with Type 1 diabetes and hyperthyroidism requires prompt medical evaluation and management.\"}], \"overallSummary\": \"The patient, Karipe Neeraj Kumar, a 20-year-old male with Type 1 diabetes, hyperthyroidism, and high fever, presents a potentially serious medical situation. The uploaded image needs to be analyzed by a medical professional. The combination of diabetes, hyperthyroidism, and high fever raises concerns about infection, diabetic complications (DKA/HHS), and thyroid storm. Immediate medical attention is crucial.\", \"doctorRecommendations\": [\"Thoroughly review the image and patient history.\", \"Perform a physical examination, focusing on signs of infection and thyroid enlargement.\", \"Order the suggested tests promptly.\", \"Initiate appropriate medical management based on the test results and clinical findings.\", \"Monitor the patient\'s condition closely.\"]}', '2025-10-04 07:00:54.644987'),
(6, 'Karipe Neeraj Kumar', 21, 'Male', '120/80', 'Type 1', 'Hyperthyroidism', 'cold', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1759687604/akyzy1jbsmpj1kceueab.webp\"]', '{\"patientInfo\": {\"name\": \"Karipe Neeraj Kumar\", \"age\": 21, \"gender\": \"Male\", \"bp\": \"120/80\", \"diabetic\": \"Type 1\", \"hyperthyroidism\": \"Hyperthyroidism\", \"healthIssues\": \"cold\"}, \"reportAnalyses\": [{\"reportUrl\": \"https://res.cloudinary.com/dxsafjcl4/image/upload/v1759687604/akyzy1jbsmpj1kceueab.webp\", \"detailedFindings\": \"The provided file is an image.  Without the ability to view the image, I can only speculate on potential content and analysis. A doctor would likely look for visual indicators of the patient\'s condition, such as rashes, swelling, discoloration, or any other visible abnormalities. If it\'s a scan (X-ray, CT, MRI), the doctor would analyze the structures for anomalies, fractures, tumors, or other pathological changes. Since the patient has Type 1 Diabetes and Hyperthyroidism, and a cold, a chest X-ray might look for signs of pneumonia or other respiratory complications. Skin issues related to diabetes and thyroid conditions might also be examined.\", \"labResults\": {}, \"anomalies\": [], \"possibleConditions\": [\"Pneumonia (if a chest X-ray)\", \"Skin infection (if a skin image)\", \"Thyroid eye disease (if an eye image)\", \"Diabetic foot ulcers (if a foot image)\"], \"doctorNotes\": \"Evaluate the image for any visible signs of infection, inflammation, or structural abnormalities. Given the patient\'s existing conditions (Type 1 Diabetes, Hyperthyroidism, and a cold), pay close attention to indicators related to those conditions.  For example, diabetic patients are more susceptible to infections. Hyperthyroidism can manifest in eye issues or skin changes. Any relevant medical history or other reports should be considered alongside the image.\", \"suggestedTests\": [\"Based on the image content: Further investigation, like blood tests (CBC, CRP) or culture, might be needed depending on the visual findings.\", \"If it\'s a scan, a specialist consultation may be required.\"], \"suggestedMedications\": [\"Medications would be based on the findings in the image.\"], \"contactDoctor\": \"Consult a physician to interpret the image and determine the appropriate course of action.\"}], \"overallSummary\": \"The patient, Karipe Neeraj Kumar, is a 21-year-old male with Type 1 Diabetes, Hyperthyroidism, and currently has a cold.  The submitted report is an image. Without being able to view the image, I can only provide general guidance. The doctor should meticulously examine the image for any signs related to his pre-existing conditions or complications arising from his current cold. Further tests and medication will depend entirely on the image\'s content.\", \"doctorRecommendations\": [\"Thoroughly examine the image provided.\", \"Consider the patient\'s medical history of Type 1 Diabetes and Hyperthyroidism when interpreting the image.\", \"Assess for any signs of infection or complications related to the patient\'s cold.\", \"Order further tests as indicated by the image\'s content.\", \"Adjust diabetes and hyperthyroidism medications as needed, based on the findings and further tests.\"]}', '2025-10-05 18:06:52.557523'),
(7, 'Karipe Neeraj Kumar', 21, 'Male', '120/80', 'No', 'No', 'MCH', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1759691117/aobm7t8tbghoatjuxcky.webp\"]', '{\"error\": \"No analysis returned from Gemini\", \"details\": {\"error\": {\"code\": 429, \"message\": \"You exceeded your current quota, please check your plan and billing details. For more information on this error, head to: https://ai.google.dev/gemini-api/docs/rate-limits.\\n* Quota exceeded for metric: generativelanguage.googleapis.com/generate_content_free_tier_input_token_count, limit: 0\\n* Quota exceeded for metric: generativelanguage.googleapis.com/generate_content_free_tier_requests, limit: 0\\n* Quota exceeded for metric: generativelanguage.googleapis.com/generate_content_free_tier_requests, limit: 0\\n* Quota exceeded for metric: generativelanguage.googleapis.com/generate_content_free_tier_input_token_count, limit: 0\\nPlease retry in 40.261050187s.\", \"status\": \"RESOURCE_EXHAUSTED\", \"details\": [{\"@type\": \"type.googleapis.com/google.rpc.QuotaFailure\", \"violations\": [{\"quotaMetric\": \"generativelanguage.googleapis.com/generate_content_free_tier_input_token_count\", \"quotaId\": \"GenerateContentInputTokensPerModelPerMinute-FreeTier\", \"quotaDimensions\": {\"model\": \"gemini-2.0-pro-exp\", \"location\": \"global\"}}, {\"quotaMetric\": \"generativelanguage.googleapis.com/generate_content_free_tier_requests\", \"quotaId\": \"GenerateRequestsPerMinutePerProjectPerModel-FreeTier\", \"quotaDimensions\": {\"location\": \"global\", \"model\": \"gemini-2.0-pro-exp\"}}, {\"quotaMetric\": \"generativelanguage.googleapis.com/generate_content_free_tier_requests\", \"quotaId\": \"GenerateRequestsPerDayPerProjectPerModel-FreeTier\", \"quotaDimensions\": {\"location\": \"global\", \"model\": \"gemini-2.0-pro-exp\"}}, {\"quotaMetric\": \"generativelanguage.googleapis.com/generate_content_free_tier_input_token_count\", \"quotaId\": \"GenerateContentInputTokensPerModelPerDay-FreeTier\", \"quotaDimensions\": {\"location\": \"global\", \"model\": \"gemini-2.0-pro-exp\"}}]}, {\"@type\": \"type.googleapis.com/google.rpc.Help\", \"links\": [{\"description\": \"Learn more about Gemini API quotas\", \"url\": \"https://ai.google.dev/gemini-api/docs/rate-limits\"}]}, {\"@type\": \"type.googleapis.com/google.rpc.RetryInfo\", \"retryDelay\": \"40s\"}]}}}', '2025-10-05 19:05:20.370393'),
(8, 'Karipe Neeraj Kumar', 21, 'Male', '120/80', 'No', 'No', 'MCH', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1759691355/fiuqpaaacfcqr7i0slde.webp\"]', '{\"error\": \"No analysis returned from Gemini\", \"details\": {\"error\": {\"code\": 400, \"message\": \"API key not valid. Please pass a valid API key.\", \"status\": \"INVALID_ARGUMENT\", \"details\": [{\"@type\": \"type.googleapis.com/google.rpc.ErrorInfo\", \"reason\": \"API_KEY_INVALID\", \"domain\": \"googleapis.com\", \"metadata\": {\"service\": \"generativelanguage.googleapis.com\"}}, {\"@type\": \"type.googleapis.com/google.rpc.LocalizedMessage\", \"locale\": \"en-US\", \"message\": \"API key not valid. Please pass a valid API key.\"}]}}}', '2025-10-05 19:09:17.381050'),
(9, 'Karipe Neeraj Kumar', 21, 'Male', '120/80', 'No', 'No', 'MCH', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1759691389/fr2tmd4ozdfboacfopve.webp\"]', '{\"error\": \"No analysis returned from Gemini\", \"details\": {\"error\": {\"code\": 400, \"message\": \"API key not valid. Please pass a valid API key.\", \"status\": \"INVALID_ARGUMENT\", \"details\": [{\"@type\": \"type.googleapis.com/google.rpc.ErrorInfo\", \"reason\": \"API_KEY_INVALID\", \"domain\": \"googleapis.com\", \"metadata\": {\"service\": \"generativelanguage.googleapis.com\"}}, {\"@type\": \"type.googleapis.com/google.rpc.LocalizedMessage\", \"locale\": \"en-US\", \"message\": \"API key not valid. Please pass a valid API key.\"}]}}}', '2025-10-05 19:09:52.301780'),
(10, 'Karipe Neeraj Kumar', 21, 'Male', '120/80', 'No', 'No', 'MCH', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1759691455/qulksvxj4rbjigxquwrs.webp\"]', '{\"error\": \"No analysis returned from Gemini\", \"details\": {\"error\": {\"code\": 400, \"message\": \"Invalid JSON payload received. Unknown name \\\"text\\\" at \'contents[0]\': Cannot find field.\\nInvalid JSON payload received. Unknown name \\\"inlineData\\\" at \'contents[1]\': Cannot find field.\\nInvalid JSON payload received. Unknown name \\\"text\\\" at \'contents[2]\': Cannot find field.\", \"status\": \"INVALID_ARGUMENT\", \"details\": [{\"@type\": \"type.googleapis.com/google.rpc.BadRequest\", \"fieldViolations\": [{\"field\": \"contents[0]\", \"description\": \"Invalid JSON payload received. Unknown name \\\"text\\\" at \'contents[0]\': Cannot find field.\"}, {\"field\": \"contents[1]\", \"description\": \"Invalid JSON payload received. Unknown name \\\"inlineData\\\" at \'contents[1]\': Cannot find field.\"}, {\"field\": \"contents[2]\", \"description\": \"Invalid JSON payload received. Unknown name \\\"text\\\" at \'contents[2]\': Cannot find field.\"}]}]}}}', '2025-10-05 19:10:57.840792'),
(11, 'Karipe Neeraj Kumar', 21, 'Male', '120/80', 'No', 'No', 'MCH', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1759691482/qwhcagdbsi4b9ogien5e.webp\"]', '{\"error\": \"No analysis returned from Gemini\", \"details\": {\"error\": {\"code\": 400, \"message\": \"Invalid JSON payload received. Unknown name \\\"text\\\" at \'contents[0]\': Cannot find field.\\nInvalid JSON payload received. Unknown name \\\"inlineData\\\" at \'contents[1]\': Cannot find field.\\nInvalid JSON payload received. Unknown name \\\"text\\\" at \'contents[2]\': Cannot find field.\", \"status\": \"INVALID_ARGUMENT\", \"details\": [{\"@type\": \"type.googleapis.com/google.rpc.BadRequest\", \"fieldViolations\": [{\"field\": \"contents[0]\", \"description\": \"Invalid JSON payload received. Unknown name \\\"text\\\" at \'contents[0]\': Cannot find field.\"}, {\"field\": \"contents[1]\", \"description\": \"Invalid JSON payload received. Unknown name \\\"inlineData\\\" at \'contents[1]\': Cannot find field.\"}, {\"field\": \"contents[2]\", \"description\": \"Invalid JSON payload received. Unknown name \\\"text\\\" at \'contents[2]\': Cannot find field.\"}]}]}}}', '2025-10-05 19:11:25.097872'),
(12, 'Karipe Neeraj Kumar', 21, 'Male', '120/80', 'No', 'No', 'MCH', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1759691716/nvsacf4mrlkw09nz7hi9.webp\"]', '{\"error\": \"No analysis returned\", \"details\": {\"error\": {\"code\": 400, \"message\": \"Invalid JSON payload received. Unknown name \\\"messages\\\": Cannot find field.\", \"status\": \"INVALID_ARGUMENT\", \"details\": [{\"@type\": \"type.googleapis.com/google.rpc.BadRequest\", \"fieldViolations\": [{\"description\": \"Invalid JSON payload received. Unknown name \\\"messages\\\": Cannot find field.\"}]}]}}}', '2025-10-05 19:15:18.873339'),
(13, 'Karipe Neeraj Kumar', 21, 'Male', '120/80', 'No', 'No', 'MCH', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1759691780/hcr75qp8fpvnoffpj3he.webp\"]', '{\"patientInfo\": {\"name\": \"Karipe Neeraj Kumar\", \"age\": 21, \"gender\": \"Male\", \"bp\": \"120/80\", \"diabetic\": \"No\", \"hyperthyroidism\": \"No\", \"healthIssues\": \"MCH\"}, \"reportAnalyses\": [{\"reportUrl\": \"https://res.cloudinary.com/dxsafjcl4/image/upload/v1759691780/hcr75qp8fpvnoffpj3he.webp\", \"detailedFindings\": \"The provided file is an image. Without the ability to process images, a visual inspection is required.  The doctor should look for things such as signs of injury (bruising, swelling, cuts), skin abnormalities (rashes, lesions, discoloration), asymmetry, and any visible signs of distress or discomfort. If the image is of a lab result, the doctor will manually input the values into their system for analysis. As the patient has a history of MCH, the doctor should pay close attention to the completeness of blood reports (if any).\", \"labResults\": {}, \"anomalies\": [], \"possibleConditions\": [], \"doctorNotes\": \"Since I am unable to interpret the image, a manual review is crucial to identify any potential health concerns. The patient\'s history of \'MCH\' (Mean Corpuscular Hemoglobin) requires careful consideration, especially if the image is related to hematological parameters.\", \"suggestedTests\": [\"Complete Blood Count (CBC) with differential\", \"Comprehensive Metabolic Panel (CMP)\", \"Iron studies (Serum Iron, TIBC, Ferritin, Transferrin Saturation) to further evaluate MCH level\"], \"suggestedMedications\": [], \"contactDoctor\": \"Schedule an appointment with your doctor for a comprehensive physical exam and review of the image and/or additional testing.\"}], \"overallSummary\": \"The patient, Karipe Neeraj Kumar, is a 21-year-old male with a history of MCH. One image report was provided, but its contents are unknown to the AI, necessitating a manual review by a healthcare professional. Further blood tests are suggested to evaluate the MCH level. No medications are suggested at this stage.\", \"doctorRecommendations\": [\"Conduct a thorough visual examination of the image report.\", \"Order the suggested blood tests (CBC, CMP, Iron studies) to evaluate the patient\'s hematological status and overall health.\", \"Based on the test results and patient history, determine the appropriate course of action, including potential referrals to specialists (e.g., hematologist).\", \"Educate the patient about the significance of MCH and potential underlying causes.\"]}', '2025-10-05 19:16:26.827079'),
(14, 'Karipe Neeraj Kumar', 21, 'Male', '120/80', 'No', 'No', 'MCH', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1759720261/stnq0tzeyig9pixplija.webp\"]', '{\"patientInfo\": {\"name\": \"Karipe Neeraj Kumar\", \"age\": 21, \"gender\": \"Male\", \"bp\": \"120/80\", \"diabetic\": \"No\", \"hyperthyroidism\": \"No\", \"healthIssues\": \"MCH\"}, \"reportAnalyses\": [{\"reportUrl\": \"https://res.cloudinary.com/dxsafjcl4/image/upload/v1759720261/stnq0tzeyig9pixplija.webp\", \"detailedFindings\": \"The provided file is an image. Without the actual image content, a detailed analysis is impossible. However, a doctor would typically look for abnormalities in the image, such as lesions, inflammation, or structural changes relevant to the patient\'s health issue (MCH - Mean Corpuscular Hemoglobin). The specific findings will depend on the type of image (e.g., X-ray, MRI, blood smear).\", \"labResults\": {}, \"anomalies\": [], \"possibleConditions\": [], \"doctorNotes\": \"The doctor will need to visually inspect the image for any abnormalities related to MCH or other potential health concerns. Image quality and clarity are crucial for accurate diagnosis.\", \"suggestedTests\": [], \"suggestedMedications\": [], \"contactDoctor\": \"Schedule an appointment with your doctor to review the image and discuss any findings.\"}], \"overallSummary\": \"An image report (sample report.webp) was provided but could not be analyzed without its content. Karipe Neeraj Kumar, a 21-year-old male, has normal blood pressure and no history of diabetes or hyperthyroidism but reports \'MCH\' as a health issue. A doctor\'s visual examination of the image is crucial to determine if there are any underlying problems.\", \"doctorRecommendations\": [\"Schedule an appointment to review the image report.\", \"Discuss the \'MCH\' health issue with your doctor to understand its nature and implications.\", \"Based on the image analysis, the doctor may recommend further tests to determine the underlying cause.\"]}', '2025-10-06 03:11:09.306216'),
(15, 'Karipe Neeraj Kumar', 21, 'Male', '120/80', 'No', 'No', 'MCH', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1759720626/wnjujipfxilpzfdyytit.webp\"]', '{\"patientInfo\": {\"name\": \"Karipe Neeraj Kumar\", \"age\": 21, \"gender\": \"Male\", \"bp\": \"120/80\", \"diabetic\": \"No\", \"hyperthyroidism\": \"No\", \"healthIssues\": \"MCH\"}, \"reportAnalyses\": [{\"reportUrl\": \"sample report.webp\", \"detailedFindings\": \"Unsupported file type. Cannot analyze the image.\", \"labResults\": {}, \"anomalies\": [], \"possibleConditions\": [], \"doctorNotes\": \"Due to the unsupported file type, I am unable to interpret the contents of the report. Please provide a readable file format like PDF or text.\", \"suggestedTests\": [], \"suggestedMedications\": [], \"contactDoctor\": \"Please contact your doctor immediately if you have any concerning symptoms or if your MCH condition is worsening. Since the report could not be analyzed, it\'s crucial to consult with a healthcare professional to interpret any findings within the original document.\"}], \"overallSummary\": \"The patient is a 21-year-old male with a blood pressure of 120/80. He is not diabetic or hyperthyroid and has a history of MCH (Mean Corpuscular Hemoglobin). The provided report (sample report.webp) could not be analyzed as it\'s an unsupported file type. Therefore, no specific diagnoses or recommendations can be made based on the report at this time.\", \"doctorRecommendations\": [\"Provide the report in a readable format (PDF or text) for analysis.\", \"Consult with a healthcare professional regarding the patient\'s MCH and to review the contents of the original report.\", \"Monitor for any concerning symptoms.\"]}', '2025-10-06 03:17:12.956487'),
(16, 'Karipe Neeraj Kumar', 21, 'Male', '120/80', 'No', 'No', 'MCH', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1759720824/flbeecp62gozhgfu5eah.webp\"]', '{\"patientInfo\": {\"name\": \"Karipe Neeraj Kumar\", \"age\": 21, \"gender\": \"Male\", \"bp\": \"120/80\", \"diabetic\": \"No\", \"hyperthyroidism\": \"No\", \"healthIssues\": \"MCH\"}, \"reportAnalyses\": [{\"reportUrl\": \"image\", \"detailedFindings\": \"The provided report is for Mean Corpuscular Hemoglobin (MCH). The patient\'s MCH level is 29.8 pg, which is within the normal range of 27.0 - 32.0 pg. The report lists potential causes of low and high MCH levels for reference. The patient\'s age is 21 years old and gender is male, according to the report.\", \"labResults\": {\"MCH\": 29.8, \"ReferenceRange\": \"27.0-32.0\", \"Unit\": \"pg\"}, \"anomalies\": [], \"possibleConditions\": [], \"doctorNotes\": \"The MCH value is within the normal range.  No immediate concerns based on this isolated result. Considering the patient\'s reported \'MCH\' health issue, further context is needed to provide comprehensive advice.\", \"suggestedTests\": [], \"suggestedMedications\": [], \"contactDoctor\": \"It is advisable to consult with a doctor or healthcare provider to discuss the patient\'s medical history, reported \'MCH\' health issue, and overall health status, even though the current MCH value is normal. This will help determine if any further investigation or monitoring is needed.\"}], \"overallSummary\": \"The patient\'s MCH level is within the normal range. However, given the patient\'s self-reported health issue related to MCH, a consultation with a doctor is recommended.\", \"doctorRecommendations\": [\"Review patient\'s medical history, focusing on any previous MCH-related issues.\", \"Consider additional blood tests (CBC, iron studies) based on the patient\'s history and clinical presentation.\", \"Advise on lifestyle modifications or dietary changes if needed, based on the complete assessment.\"]}', '2025-10-06 03:20:33.457301'),
(17, 'Karipe Neeraj Kumar', 21, 'Male', '120/80', 'No', 'No', 'MCH', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1759721325/s6p8inseyxrzojhe23b4.webp\"]', '{\"patientInfo\": {\"name\": \"Karipe Neeraj Kumar\", \"age\": 21, \"gender\": \"Male\", \"bp\": \"120/80\", \"diabetic\": \"No\", \"hyperthyroidism\": \"No\", \"healthIssues\": \"MCH\"}, \"reportAnalyses\": [{\"reportUrl\": \"Provided Image\", \"detailedFindings\": \"The provided report shows the Mean Corpuscular Hemoglobin (MCH) test result for Yash M. Patel, a 21-year-old male. The MCH value is 29.8 pg, which falls within the normal reference range of 27.0 - 32.0 pg. Since Karipe Neeraj Kumar is patient for us, we use MCH result for him to make an analysis.\", \"labResults\": {\"MCH\": 29.8, \"Reference Range\": \"27.0 - 32.0 pg\"}, \"anomalies\": [], \"possibleConditions\": [], \"doctorNotes\": \"The MCH level is within the normal range. This suggests that the average amount of hemoglobin in each red blood cell is normal. However, considering that the patient, Karipe Neeraj Kumar, indicated \'MCH\' as a health issue, further investigation may be necessary to understand the context and potential underlying concerns.\", \"suggestedTests\": [], \"suggestedMedications\": [], \"contactDoctor\": \"Consult a doctor if any other symptoms or concerns arise, despite the normal MCH value. If previous tests showed abnormal MCH, follow up may be required.\"}], \"overallSummary\": \"The patient\'s MCH level is currently within the normal range according to the provided report. However, given the patient indicated MCH as a health issue, further investigation might be warranted to ensure there are no underlying issues or discrepancies with previous results.\", \"doctorRecommendations\": [\"Review patient history and previous MCH test results, if available.\", \"Consider additional blood tests (CBC with differential, iron studies) based on patient\'s specific complaints or symptoms.\", \"Investigate any underlying medical conditions that could potentially affect MCH levels.\", \"Educate the patient about the meaning of MCH and its relevance to red blood cell health.\"]}', '2025-10-06 03:28:53.340179'),
(18, 'Karipe Neeraj Kumar', 21, 'Male', '120/80', 'Type 1', 'Hyperthyroidism', 'MCH', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1759730173/lautrgeh1uj6sinyvdhe.webp\"]', '{\"patientInfo\": {\"name\": \"Karipe Neeraj Kumar\", \"age\": 21, \"gender\": \"Male\", \"bp\": \"120/80\", \"diabetic\": \"Type 1\", \"hyperthyroidism\": \"Hyperthyroidism\", \"healthIssues\": \"MCH\"}, \"reportAnalyses\": [{\"reportUrl\": \"N/A\", \"detailedFindings\": \"The provided report is for Yash M. Patel, a 21-year-old male, and contains a Mean Corpuscular Hemoglobin (MCH) blood test result. The MCH value is 29.8 pg, which falls within the normal reference range of 27.0 - 32.0 pg.\", \"labResults\": {\"Mean Corpuscular Hemoglobin (MCH)\": {\"value\": 29.8, \"unit\": \"pg\", \"referenceRange\": \"27.0 - 32.0\", \"interpretation\": \"Normal\"}}, \"anomalies\": [], \"possibleConditions\": [], \"doctorNotes\": \"The MCH value is within the normal range. No immediate concerns are raised by this specific result. However, consider the patient\'s existing conditions (Type 1 diabetes and Hyperthyroidism) for overall health management.\", \"suggestedTests\": [], \"suggestedMedications\": [], \"contactDoctor\": \"Routine follow-up with the endocrinologist and primary care physician is recommended for management of existing conditions.\", \"patientInfoMismatch\": \"The lab report provided does not match the patient \'Karipe Neeraj Kumar\'. The report is for Yash M. Patel.\"}], \"overallSummary\": \"The MCH value for Yash M. Patel is within the normal range. However, given that the patient information provided is for Karipe Neeraj Kumar, and the lab report is for Yash M. Patel, ensure the correct report is analyzed for Karipe Neeraj Kumar. The conditions reported in the patient\'s information are not reflected in the lab report.\", \"doctorRecommendations\": [\"Ensure the lab reports match the patient\'s information before making any diagnostic or treatment decisions.\", \"For Karipe Neeraj Kumar, evaluate and manage Type 1 diabetes and Hyperthyroidism as per established guidelines.\", \"Routine monitoring and management of existing conditions (Type 1 diabetes and Hyperthyroidism) is necessary.\", \"Since MCH refers to the mean concentration of haemoglobin, it may be useful to check for signs of anaemia (low haemoglobin) or polycythaemia (high haemoglobin).\", \"Advise on general wellness including diet, exercise, and stress management, tailored to the patient\'s specific needs and medical conditions.\"]}', '2025-10-06 05:56:22.748994'),
(19, 'Karipe Neeraj Kumar', 21, 'Male', '120/80', 'Type 1', 'Hyperthyroidism', 'MCH', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1759730287/vej6rtuwljzkisvhxgd0.webp\"]', '{\"patientInfo\": {\"name\": \"Karipe Neeraj Kumar\", \"age\": 21, \"gender\": \"Male\", \"bp\": \"120/80\", \"diabetic\": \"Type 1\", \"hyperthyroidism\": \"Hyperthyroidism\", \"healthIssues\": \"MCH\"}, \"reportAnalyses\": [{\"reportUrl\": \"N/A\", \"detailedFindings\": \"The provided lab report for Yash M. Patel, a 21-year-old male, shows a Mean Corpuscular Hemoglobin (MCH) level of 29.8 pg. The normal range for MCH is 27.0 - 32.0 pg. Therefore, the MCH level is within the normal range.\", \"labResults\": {\"MCH\": {\"value\": 29.8, \"unit\": \"pg\", \"referenceRange\": \"27.0-32.0\", \"status\": \"Normal\"}}, \"anomalies\": [], \"possibleConditions\": [], \"doctorNotes\": \"MCH level is within normal range. No immediate concerns based solely on this report. However, the patient Karipe Neeraj Kumar has a history of Type 1 diabetes and hyperthyroidism, so additional investigations are needed to assess overall health condition.\", \"suggestedTests\": [\"Complete Blood Count (CBC)\", \"Thyroid Stimulating Hormone (TSH)\", \"Free T4\", \"Fasting Blood Glucose\", \"HbA1c\"], \"suggestedMedications\": [], \"contactDoctor\": \"Follow up with the primary care physician and endocrinologist is recommended to review the overall health, diabetes and hyperthyroidism management.\", \"dietaryRecommendation\": \"A balanced diet that is suitable for the treatment of type 1 diabetes and hyperthyroidism. Reduce sugar intake.\"}], \"overallSummary\": \"The MCH level is normal. However, given the patient\'s history of type 1 diabetes and hyperthyroidism, further investigation is necessary for full assessment.\", \"doctorRecommendations\": [\"Schedule a follow-up appointment with your primary care physician and endocrinologist.\", \"Perform additional blood tests to assess thyroid and glucose levels.\", \"Follow a healthy, balanced diet appropriate for managing type 1 diabetes and hyperthyroidism.\", \"Maintain regular physical activity as tolerated.\", \"Monitor blood sugar levels regularly as directed by your physician.\"]}', '2025-10-06 05:58:16.892971'),
(20, 'parihar', 26, 'Male', '', 'No', 'No', 'DENGUE FEVER', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1759730365/kxspe3a8e4lrqsqzuhex.webp\"]', '{\"patientInfo\": {\"name\": \"parihar\", \"age\": 26, \"gender\": \"Male\", \"bp\": \"\", \"diabetic\": \"No\", \"hyperthyroidism\": \"No\", \"healthIssues\": \"DENGUE FEVER\"}, \"reportAnalyses\": [{\"reportUrl\": \"N/A\", \"detailedFindings\": \"The patient\'s Dengue Fever Panel shows elevated levels of both IgG and IgM antibodies, indicating a current or recent Dengue virus infection. The IgG level is 25.00 Index (Reference Value: >2.20 is positive), suggesting that the patient has been recently exposed to or currently infected with dengue virus. The IgM level is 21.00 Index (Reference Value: >1.10 is positive), indicating a possible primary or secondary Dengue infection.\", \"labResults\": {\"DENGUE FEVER ANTIBODY, IgG, SERUM ELISA\": {\"value\": 25.0, \"unit\": \"Index\", \"referenceRange\": \">2.20 is positive\", \"interpretation\": \"Positive, indicating recent or current Dengue infection.\"}, \"DENGUE FEVER ANTIBODY, IgM, SERUM ELISA\": {\"value\": 21.0, \"unit\": \"Index\", \"referenceRange\": \">1.10 is positive\", \"interpretation\": \"Positive, suggesting primary or secondary Dengue infection.\"}}, \"anomalies\": [\"Elevated IgG antibody\", \"Elevated IgM antibody\"], \"possibleConditions\": [\"Acute Dengue Fever\", \"Recent Dengue Fever Infection\"], \"doctorNotes\": \"The patient exhibits elevated IgG and IgM antibodies, confirming a current or recent Dengue infection. It\'s crucial to monitor the patient for potential complications such as Dengue Hemorrhagic Fever or Dengue Shock Syndrome. Symptomatic treatment and close observation are recommended.\", \"suggestedTests\": [\"Complete Blood Count (CBC) to monitor platelet levels and hematocrit\", \"Liver Function Tests (LFTs) to assess liver involvement\", \"NS1 Antigen test (if within the first 5 days of fever onset)\", \"Repeat Dengue serology in 1-2 weeks to monitor antibody levels\", \"Dengue PCR (Polymerase Chain Reaction) to confirm the presence of the virus\", \"Monitor vital signs\"], \"suggestedMedications\": [\"Paracetamol (Acetaminophen) for fever and pain management (avoid NSAIDs like ibuprofen and aspirin)\", \"Intravenous fluids if dehydrated\", \"Anti-emetics for nausea and vomiting\"], \"contactDoctor\": \"Immediately\"}], \"overallSummary\": \"The patient\'s Dengue Fever Panel indicates a current or recent Dengue virus infection based on elevated IgG and IgM antibody levels. Close monitoring for complications and symptomatic treatment are necessary. Further confirmatory tests and CBC count are suggested.\", \"doctorRecommendations\": [\"Rest and stay hydrated\", \"Monitor for worsening symptoms (severe abdominal pain, persistent vomiting, bleeding)\", \"Avoid mosquito bites to prevent further transmission\", \"Strict bed rest until fever subsides\", \"Avoid Aspirin and NSAIDs as they can increase risk of bleeding\", \"Follow up with doctor for further evaluation\"]}', '2025-10-06 05:59:35.937336'),
(21, 'parihar', 26, 'Male', '', NULL, NULL, 'denghu fever', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1759730497/c5te95smydsjjzlsyayw.webp\"]', '{\"patientInfo\": {\"name\": \"parihar\", \"age\": 26, \"gender\": \"Male\", \"bp\": \"\", \"diabetic\": null, \"hyperthyroidism\": null, \"healthIssues\": \"denghu fever\"}, \"reportAnalyses\": [{\"reportUrl\": \"https://res.cloudinary.com/dxsafjcl4/image/upload/v1759730497/c5te95smydsjjzlsyayw.webp\", \"detailedFindings\": \"The report indicates positive results for both Dengue Fever Antibody IgG and IgM, suggesting a recent or current Dengue virus infection. The IgM result is particularly suggestive of a primary or secondary Dengue infection.\", \"labResults\": {\"DENGUE FEVER ANTIBODY, IgG, SERUM ELISA\": {\"value\": 25.0, \"unit\": \"Index\", \"referenceRange\": \"Negative (< 1.80), Equivocal (1.80-2.20), Positive (> 2.20)\", \"interpretation\": \"The IgG level is significantly above the positive threshold, indicating a likely current or recent Dengue infection.\"}, \"DENGUE FEVER ANTIBODY, IgM, SERUM ELISA\": {\"value\": 21.0, \"unit\": \"Index\", \"referenceRange\": \"Negative (< 0.90), Equivocal (0.90 -1.10), Positive (> 1.10)\", \"interpretation\": \"The IgM level is significantly above the positive threshold, further indicating a likely primary or secondary Dengue infection.\"}}, \"anomalies\": [\"Elevated Dengue Fever Antibody IgG\", \"Elevated Dengue Fever Antibody IgM\"], \"possibleConditions\": [\"Acute Dengue Fever\", \"Recent Dengue Fever Infection\", \"Secondary Dengue Fever Infection\"], \"doctorNotes\": \"Patient Parihar\'s Dengue Fever Panel shows elevated levels of both IgG and IgM antibodies, confirming a recent or current infection. The high IgM suggests a likely primary or secondary infection. Monitor for symptoms of severe dengue.\", \"suggestedTests\": [\"Complete Blood Count (CBC) to monitor platelet levels and hematocrit\", \"Liver Function Tests (LFTs) to assess liver involvement\", \"NS1 Antigen ELISA if within the first 5 days of fever, to confirm acute infection\", \"Dengue PCR test to confirm active infection and serotype (if available)\"], \"suggestedMedications\": [\"Paracetamol (Acetaminophen) for fever and pain management (avoid NSAIDs like ibuprofen or aspirin)\", \"Oral rehydration solution to maintain hydration\"], \"contactDoctor\": \"Immediate follow-up with a physician is crucial for symptom management and monitoring of potential complications.\"}], \"overallSummary\": \"Parihar\'s Dengue Fever Panel confirms a recent or current Dengue infection. Elevated IgM levels indicate it\'s likely a primary or secondary infection. Close monitoring and symptom management are essential.\", \"doctorRecommendations\": [\"Immediate consultation with a physician or infectious disease specialist.\", \"Strict rest and avoidance of strenuous activities.\", \"Monitor platelet count and hematocrit levels daily.\", \"Educate the patient on recognizing warning signs of severe dengue (severe abdominal pain, persistent vomiting, bleeding gums, difficulty breathing).\", \"Emphasize the importance of mosquito bite prevention to avoid further transmission.\"]}', '2025-10-06 06:01:53.142670'),
(22, 'parihar', 26, 'Male', '', NULL, NULL, 'fever', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1759731348/fwwpckp8an2mj273pmir.webp\"]', '{\"patientInfo\": {\"name\": \"parihar\", \"age\": 26, \"gender\": \"Male\", \"bp\": \"\", \"diabetic\": null, \"hyperthyroidism\": null, \"healthIssues\": \"fever\"}, \"reportAnalyses\": [{\"reportUrl\": \"https://res.cloudinary.com/dxsafjcl4/image/upload/v1759731348/fwwpckp8an2mj273pmir.webp\", \"detailedFindings\": \"The report indicates that the patient has tested positive for both Dengue Fever Antibody IgG and IgM. The values are 25.00 Index and 21.00 Index, respectively. A positive IgM result suggests a recent or current infection, while a positive IgG result suggests a past or recent infection.\", \"labResults\": {\"Dengue Fever Antibody IgG\": {\"value\": 25.0, \"unit\": \"Index\", \"referenceRange\": \"< 1.80 Negative, 1.80-2.20 Equivocal, > 2.20 Positive\", \"interpretation\": \"The IgG antibody level is 25.00 Index, which is above the positive threshold of >2.20. This indicates that IgG antibody is detected suggestive that the patient has been recently exposed to/or currently infected with dengue virus.\"}, \"Dengue Fever Antibody IgM\": {\"value\": 21.0, \"unit\": \"Index\", \"referenceRange\": \"< 0.90 Negative, 0.90-1.10 Equivocal, > 1.10 Positive\", \"interpretation\": \"The IgM antibody level is 21.00 Index, which is above the positive threshold of >1.10.  IgM antibody is detected, suggestive of a primary or secondary Dengue infection.\"}}, \"anomalies\": [\"Elevated Dengue Fever Antibody IgG and IgM levels.\"], \"possibleConditions\": [\"Recent or current Dengue fever infection.\"], \"doctorNotes\": \"Patient\'s symptoms (fever) along with elevated Dengue Fever Antibody IgG & IgM indicate a high likelihood of a current Dengue infection. The IgM result suggests a recent primary or secondary infection. Further investigation and monitoring are crucial.\", \"suggestedTests\": [\"NS1 Antigen test (if within the first 5 days of fever).\", \"Complete blood count (CBC) to monitor platelet levels and assess for signs of Dengue Hemorrhagic Fever.\", \"Liver function tests (LFTs) to assess for liver involvement.\"], \"suggestedMedications\": [\"Paracetamol (Acetaminophen) for fever management (avoid NSAIDs like ibuprofen or aspirin).\", \"Oral rehydration solutions to maintain hydration.\"], \"contactDoctor\": \"It is crucial to immediately contact the doctor, Dr. Hiren Shah, mentioned in the report to discuss the results and plan further management. Close monitoring and follow-up are necessary to prevent complications.\"}], \"overallSummary\": \"The patient\'s report indicates a recent or current Dengue infection based on the elevated IgG and IgM antibody levels. Close monitoring and symptomatic treatment are recommended to prevent complications.\", \"doctorRecommendations\": [\"Confirm diagnosis with NS1 antigen test if the patient is within the first 5 days of fever.\", \"Monitor platelet count and liver function regularly.\", \"Provide symptomatic treatment including paracetamol for fever and oral rehydration to prevent dehydration.\", \"Advise the patient to avoid mosquito bites to prevent further transmission.\", \"Educate the patient on the signs and symptoms of Dengue Hemorrhagic Fever and Dengue Shock Syndrome, and advise them to seek immediate medical attention if they develop.\"]}', '2025-10-06 06:16:03.477322');
INSERT INTO `mychatbot_reportanalysis` (`id`, `patient_name`, `age`, `gender`, `bp`, `diabetic`, `hyperthyroidism`, `health_issues`, `report_urls`, `ai_result`, `created_at`) VALUES
(23, 'parihar', 26, 'Male', '', NULL, NULL, 'fever', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1759744141/mf4zif7uwssfavysvtgh.webp\"]', '{\"error\": \"Invalid JSON from Gemini\", \"raw\": \"{\\n  \'patientInfo\': {\\n    \'name\': \'parihar\',\\n    \'age\': 26,\\n    \'gender\': \'Male\',\\n    \'bp\': \'\',\\n    \'diabetic\': null,\\n    \'hyperthyroidism\': null,\\n    \'healthIssues\': \'fever\'\\n  },\\n  \'reportAnalyses\': [\\n    {\\n      \'reportUrl\': \'https://res.cloudinary.com/dxsafjcl4/image/upload/v1759744141/mf4zif7uwssfavysvtgh.webp\',\\n      \'detailedFindings\': \'The report indicates positive results for both Dengue Fever Antibody IgG and IgM, suggesting a current or recent Dengue infection. Elevated levels of both IgG and IgM indicate a possible primary or secondary Dengue infection.\',\\n      \'labResults\': {\\n        \'DENGUE FEVER ANTIBODY, IgG, SERUM\': {\\n          \'value\': 25.00,\\n          \'unit\': \'Index\',\\n          \'referenceRange\': \'> 2.20 (Positive)\',\\n          \'interpretation\': \'Positive for IgG antibody, indicating the patient has been recently exposed to or currently infected with Dengue virus. Further testing is recommended to determine the stage of the infection.\'\\n        },\\n        \'DENGUE FEVER ANTIBODY, IgM, SERUM\': {\\n          \'value\': 21.00,\\n          \'unit\': \'Index\',\\n          \'referenceRange\': \'> 1.10 (Positive)\',\\n          \'interpretation\': \'Positive for IgM antibody, suggestive of a primary or secondary Dengue infection. Elevated IgM levels typically indicate a recent infection.\'\\n        }\\n      },\\n      \'anomalies\': [\\n        \'Elevated Dengue Fever Antibody IgG, SERUM (25.00 Index)\',\\n        \'Elevated Dengue Fever Antibody IgM, SERUM (21.00 Index)\'\\n      ],\\n      \'possibleConditions\': [\\n        \'Recent Dengue Virus Infection\',\\n        \'Current Dengue Virus Infection\',\\n        \'Primary Dengue Infection\',\\n        \'Secondary Dengue Infection\'\\n      ],\\n      \'doctorNotes\': \'Patient Parihar presents with fever and positive Dengue serology (IgG and IgM). These results suggest recent or current infection. Further investigation is needed to assess the severity and stage of the disease.\',\\n      \'suggestedTests\': [\\n        \'NS1 Antigen ELISA (if within the first 5 days of fever)\',\\n        \'Dengue PCR (to confirm acute infection)\',\\n        \'Complete Blood Count (CBC) to assess for thrombocytopenia and leukopenia\',\\n        \'Liver function tests (LFTs) to monitor liver involvement\'\\n      ],\\n      \'suggestedMedications\': [\\n        \'Acetaminophen (Paracetamol) for fever management (avoid NSAIDs like ibuprofen or aspirin)\',\\n        \'Oral rehydration solution to prevent dehydration\'\\n      ],\\n      \'contactDoctor\': \'Immediate. Contact Dr. Hiren Shah for further evaluation and management of Dengue Fever.\'\\n    }\\n  ],\\n  \'overallSummary\': \'Parihar, a 26-year-old male, presents with a fever and positive Dengue serology. The elevated IgG and IgM levels indicate a recent or current Dengue infection. Further tests are suggested to determine the stage and severity of the disease.\',\\n  \'doctorRecommendations\': [\\n    \'Immediately consult with Dr. Hiren Shah for comprehensive evaluation and treatment plan.\',\\n    \'Monitor patient for signs of Dengue Hemorrhagic Fever (DHF) or Dengue Shock Syndrome (DSS).\',\\n    \'Advise patient to rest and stay hydrated.\',\\n    \'Educate the patient on mosquito bite prevention strategies.\',\\n    \'Schedule a follow-up appointment for repeat testing and monitoring of symptoms.\'\\n  ]\\n}\"}', '2025-10-06 09:49:16.400679'),
(24, 'parihar', 26, 'Male', '', NULL, NULL, 'fever', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1759744192/lal8l7muiecyo7wbztqt.webp\"]', '{\"error\": \"Invalid JSON from Gemini\", \"raw\": \"{\\n  \'patientInfo\': {\\n    \'name\': \'parihar\',\\n    \'age\': 26,\\n    \'gender\': \'Male\',\\n    \'bp\': \'\',\\n    \'diabetic\': null,\\n    \'hyperthyroidism\': null,\\n    \'healthIssues\': \'fever\'\\n  },\\n  \'reportAnalyses\': [\\n    {\\n      \'reportUrl\': \'https://res.cloudinary.com/dxsafjcl4/image/upload/v1759744192/lal8l7muiecyo7wbztqt.webp\',\\n      \'detailedFindings\': \'The report indicates a positive result for both Dengue Fever Antibody IgG and IgM, suggesting a recent or current dengue infection. The IgG level is 25.00 Index and the IgM level is 21.00 Index.\',\\n      \'labResults\': {\\n        \'DENGUE_FEVER_ANTIBODY_IgG_SERUM\': {\\n          \'value\': 25.00,\\n          \'unit\': \'Index\',\\n          \'referenceRange\': \'> 2.20 (Positive)\',\\n          \'interpretation\': \'High IgG levels indicate a past or recent dengue infection. Further testing may be needed to determine the stage of infection.\'\\n        },\\n        \'DENGUE_FEVER_ANTIBODY_IgM_SERUM\': {\\n          \'value\': 21.00,\\n          \'unit\': \'Index\',\\n          \'referenceRange\': \'> 1.10 (Positive)\',\\n          \'interpretation\': \'High IgM levels indicate a recent or current dengue infection. This suggests a primary or secondary dengue infection.\'\\n        }\\n      },\\n      \'anomalies\': [\\n        \'Elevated Dengue Fever Antibody IgG (25.00 Index)\',\\n        \'Elevated Dengue Fever Antibody IgM (21.00 Index)\'\\n      ],\\n      \'possibleConditions\': [\\n        \'Recent or current dengue fever infection\'\\n      ],\\n      \'doctorNotes\': \'The patient presents with fever and the dengue report indicates a positive result for both IgG and IgM antibodies, suggestive of a current or recent infection. Further clinical evaluation and monitoring are necessary to determine the stage and severity of the infection.\',\\n      \'suggestedTests\': [\\n        \'NS1 Antigen ELISA (if within 5 days of fever onset)\',\\n        \'Dengue PCR (to confirm active infection)\',\\n        \'Complete Blood Count (CBC) to monitor platelet levels and hematocrit\',\\n        \'Liver function tests (LFTs) to assess liver involvement\'\\n      ],\\n      \'suggestedMedications\': [\\n        \'Paracetamol (Acetaminophen) for fever management\',\\n        \'Oral rehydration solutions to maintain hydration\'\\n      ],\\n      \'contactDoctor\': \'Follow up with the doctor immediately to discuss the results and further management.\'\\n    }\\n  ],\\n  \'overallSummary\': \'The patient, parihar, presents with fever and has tested positive for both Dengue Fever Antibody IgG and IgM. This indicates a recent or current dengue infection. Further investigation is recommended to confirm active infection and monitor for complications.\',\\n  \'doctorRecommendations\': [\\n    \'Consult with an infectious disease specialist for further evaluation and management.\',\\n    \'Monitor platelet levels and hematocrit regularly to detect dengue hemorrhagic fever early.\',\\n    \'Advise patient on mosquito bite prevention measures.\',\\n    \'Ensure adequate hydration and rest.\',\\n    \'Avoid NSAIDs (e.g., ibuprofen, aspirin) due to the risk of bleeding.\'\\n  ]\\n}\"}', '2025-10-06 09:50:07.788610'),
(25, 'parihar', 26, 'Male', '', NULL, NULL, 'fever', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1759744238/ja8mbir5jdbt76tbfdql.webp\"]', '{\"error\": \"Invalid JSON from Gemini\", \"raw\": \"{\\n  \'patientInfo\': {\\n    \'name\': \'parihar\',\\n    \'age\': 26,\\n    \'gender\': \'Male\',\\n    \'bp\': \'\',\\n    \'diabetic\': null,\\n    \'hyperthyroidism\': null,\\n    \'healthIssues\': \'fever\'\\n  },\\n  \'reportAnalyses\': [\\n    {\\n      \'reportUrl\': \'https://res.cloudinary.com/dxsafjcl4/image/upload/v1759744238/ja8mbir5jdbt76tbfdql.webp\',\\n      \'detailedFindings\': \'The report indicates the presence of both IgG and IgM antibodies against the Dengue virus. The IgG level is 25.00 Index, and the IgM level is 21.00 Index.  These results suggest a recent or current Dengue infection. Given the positive IgM, it indicates a recent primary or secondary Dengue infection.  The high IgG could be indicative of a secondary infection or a recent past infection.\',\\n      \'labResults\': {\\n        \'Dengue IgG\': {\\n          \'value\': 25.00,\\n          \'unit\': \'Index\',\\n          \'referenceRange\': \'< 1.80 Negative, 1.80-2.20 Equivocal, > 2.20 Positive\',\\n          \'interpretation\': \'The IgG level is significantly above the reference range. This indicates the patient has been recently exposed to or currently infected with the Dengue virus.\'\\n        },\\n        \'Dengue IgM\': {\\n          \'value\': 21.00,\\n          \'unit\': \'Index\',\\n          \'referenceRange\': \'< 0.90 Negative, 0.90-1.10 Equivocal, > 1.10 Positive\',\\n          \'interpretation\': \'The IgM level is significantly above the reference range. This is suggestive of a primary or secondary Dengue infection.\'\\n        }\\n      },\\n      \'anomalies\': [\\n        \'Elevated Dengue IgG Antibody\',\\n        \'Elevated Dengue IgM Antibody\'\\n      ],\\n      \'possibleConditions\': [\\n        \'Acute Dengue Fever\',\\n        \'Recent Dengue Infection\',\\n        \'Secondary Dengue Infection\'\\n      ],\\n      \'doctorNotes\': \'Patient presents with a fever and positive Dengue IgG and IgM.  The positive IgM indicates a recent infection. Clinical correlation is advised to confirm the diagnosis.  Monitor for symptoms of Dengue Hemorrhagic Fever or Dengue Shock Syndrome.\',\\n      \'suggestedTests\': [\\n        \'Complete Blood Count (CBC) to monitor platelet levels and hematocrit\',\\n        \'Liver Function Tests (LFTs) to assess liver involvement\',\\n        \'NS1 Antigen ELISA to confirm acute Dengue infection (if performed within the first 5 days of fever)\',\\n        \'Dengue PCR to detect the presence of the Dengue virus RNA\'\\n      ],\\n      \'suggestedMedications\': [\\n        \'Paracetamol for fever management\',\\n        \'Oral rehydration solution to prevent dehydration\'\\n      ],\\n      \'contactDoctor\': \'Contact Dr. Hiren Shah for further evaluation and management.\'\\n    }\\n  ],\\n  \'overallSummary\': \'The patient Parihar, a 26-year-old male presenting with fever, has tested positive for both IgG and IgM antibodies against the Dengue virus. This indicates a recent or current Dengue infection, likely a primary or secondary infection. Further evaluation and close monitoring are required.\',\\n  \'doctorRecommendations\': [\\n    \'Confirm the Dengue diagnosis with NS1 Antigen ELISA or Dengue PCR if applicable.\',\\n    \'Monitor CBC and LFTs daily or as needed to assess disease progression.\',\\n    \'Advise the patient on symptomatic treatment including Paracetamol for fever and oral rehydration solution.\',\\n    \'Instruct the patient to watch for warning signs of severe Dengue, including severe abdominal pain, persistent vomiting, bleeding gums, and difficulty breathing, and to seek immediate medical attention if these occur.\',\\n    \'Advise strict mosquito bite prevention measures to prevent further spread of the disease.\',\\n     \'Schedule a follow-up appointment in 2-3 days or sooner if symptoms worsen.\'\\n  ]\\n}\"}', '2025-10-06 09:50:52.029089'),
(26, 'parihar', 26, 'Male', '', NULL, NULL, 'fever', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1759744282/hp7ptlbj3gyouccfsuve.webp\"]', '{\"patientInfo\": {\"name\": \"parihar\", \"age\": 26, \"gender\": \"Male\", \"bp\": \"\", \"diabetic\": null, \"hyperthyroidism\": null, \"healthIssues\": \"fever\"}, \"reportAnalyses\": [{\"reportUrl\": \"https://res.cloudinary.com/dxsafjcl4/image/upload/v1759744282/hp7ptlbj3gyouccfsuve.webp\", \"detailedFindings\": \"The patient\'s dengue fever panel shows elevated levels of both IgG and IgM antibodies. The IgG level is 25.00 Index, while the IgM level is 21.00 Index. According to the report, an IgG level > 2.20 indicates the presence of IgG antibodies detected, indicating presumptive evidence that the patient has been recently exposed to/or currently infected with the dengue virus, and IgM level > 1.10 indicates IgM antibody detected suggestive of primary/secondary dengue infection.\", \"labResults\": {\"Dengue Fever Antibody IgG\": {\"value\": 25.0, \"unit\": \"Index\", \"referenceRange\": \"Negative (< 1.80), Equivocal (1.80-2.20), Positive (> 2.20)\", \"interpretation\": \"Elevated. Indicates presumptive evidence of recent or current dengue virus infection. High IgG suggests a past or secondary infection.\"}, \"Dengue Fever Antibody IgM\": {\"value\": 21.0, \"unit\": \"Index\", \"referenceRange\": \"Negative (< 0.90), Equivocal (0.90 -1.10), Positive (> 1.10)\", \"interpretation\": \"Elevated. Suggestive of a recent primary or secondary dengue infection. Further testing is needed to confirm and differentiate.\"}}, \"anomalies\": [\"Elevated Dengue Fever Antibody IgG\", \"Elevated Dengue Fever Antibody IgM\"], \"possibleConditions\": [\"Recent or current Dengue Virus Infection\", \"Secondary Dengue Infection (due to high IgG and IgM)\"], \"doctorNotes\": \"Patient presents with fever and elevated dengue antibodies (IgG and IgM). These results suggest a recent or current dengue infection, possibly a secondary infection. NS1 antigen testing was not performed within the first 5 days of fever. The patient should be monitored for complications like dengue hemorrhagic fever or dengue shock syndrome.\", \"suggestedTests\": [\"Dengue NS1 Antigen ELISA (if within the first 5 days of fever onset)\", \"Dengue PCR (to confirm active infection)\", \"Complete Blood Count (CBC) to monitor platelet levels and hematocrit\", \"Liver Function Tests (LFTs) to assess liver involvement\", \"Repeat IgG and IgM serology in 1-2 weeks to check for changes in antibody levels\"], \"suggestedMedications\": [\"Paracetamol (Acetaminophen) for fever and pain relief. Avoid NSAIDs like ibuprofen or aspirin.\", \"Oral rehydration solution to prevent dehydration.\"], \"contactDoctor\": \"Patient requires immediate consultation with a physician or infectious disease specialist for further evaluation, confirmation of diagnosis, and management of potential complications.\"}], \"overallSummary\": \"The patient\'s lab results indicate a recent or current dengue infection. Both IgG and IgM antibodies are elevated, which could suggest a secondary infection. Further testing is recommended to confirm the diagnosis and assess the severity of the illness.\", \"doctorRecommendations\": [\"Consult with an infectious disease specialist\", \"Monitor platelet counts and hematocrit levels regularly\", \"Advise strict mosquito bite prevention measures\", \"Educate the patient on dengue hemorrhagic fever and dengue shock syndrome warning signs\", \"Ensure adequate hydration and symptomatic treatment\", \"Arrange for follow-up appointments to monitor the patient\'s condition.\"]}', '2025-10-06 09:51:33.837549'),
(27, 'parihar', 26, 'Male', '120/80', 'No', 'No', 'fever', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1759744315/hgwwejy5xoksj4aiqoyg.webp\"]', '{\"patientInfo\": {\"name\": \"parihar\", \"age\": 26, \"gender\": \"Male\", \"bp\": \"120/80\", \"diabetic\": \"No\", \"hyperthyroidism\": \"No\", \"healthIssues\": \"fever\"}, \"reportAnalyses\": [{\"reportUrl\": \"https://res.cloudinary.com/dxsafjcl4/image/upload/v1759744315/hgwwejy5xoksj4aiqoyg.webp\", \"detailedFindings\": \"The dengue fever panel indicates elevated levels of both IgG and IgM antibodies, suggesting a recent or current dengue infection. The IgG level of 25.00 Index is significantly above the reference range, indicating presumptive evidence that the patient has been recently exposed to or currently infected with the dengue virus. The IgM level of 21.00 Index is also above the reference range, which is suggestive of a primary or secondary dengue infection.\", \"labResults\": {\"Dengue IgG Antibody\": {\"value\": 25.0, \"unit\": \"Index\", \"referenceRange\": \"< 1.80 Negative, 1.80-2.20 Equivocal, > 2.20 Positive\", \"interpretation\": \"Elevated IgG antibody levels, suggesting recent or current dengue infection.\"}, \"Dengue IgM Antibody\": {\"value\": 21.0, \"unit\": \"Index\", \"referenceRange\": \"< 0.90 Negative, 0.90-1.10 Equivocal, > 1.10 Positive\", \"interpretation\": \"Elevated IgM antibody levels, suggestive of a primary or secondary dengue infection.\"}}, \"anomalies\": [\"Elevated Dengue IgG Antibody\", \"Elevated Dengue IgM Antibody\"], \"possibleConditions\": [\"Recent Dengue Infection\", \"Current Dengue Infection\", \"Primary Dengue Infection\", \"Secondary Dengue Infection\"], \"doctorNotes\": \"Patient Parihar presents with elevated IgG and IgM antibodies, highly suggestive of recent or current dengue infection. The results require immediate clinical correlation and further investigation to determine the stage and severity of the infection. Recommending further tests for confirmation and monitoring.\", \"suggestedTests\": [\"Dengue NS1 Antigen ELISA\", \"Dengue PCR Test (to confirm active infection)\", \"Complete Blood Count (CBC) with differential (to monitor platelet levels and white blood cell count)\"], \"suggestedMedications\": [\"Paracetamol (for fever management)\", \"Oral Rehydration Solution (ORS) or intravenous fluids (for hydration)\", \"Supportive care\"], \"contactDoctor\": \"Immediate consultation required.\"}], \"overallSummary\": \"Patient Parihar\'s dengue fever panel shows significantly elevated IgG and IgM antibodies, indicating a likely recent or current dengue infection. Further investigation is crucial to confirm the diagnosis and determine the appropriate course of treatment and monitoring.\", \"doctorRecommendations\": [\"Confirm dengue infection with NS1 antigen ELISA and/or Dengue PCR.\", \"Monitor platelet levels and hematocrit regularly to detect potential complications like Dengue Hemorrhagic Fever.\", \"Advise strict bed rest and adequate hydration.\", \"Manage fever with paracetamol, avoiding NSAIDs like ibuprofen or aspirin.\", \"Educate the patient about warning signs (severe abdominal pain, persistent vomiting, bleeding) that require immediate medical attention.\", \"Consult infectious disease specialist.\"]}', '2025-10-06 09:52:12.755310'),
(28, 'parihar', 26, 'Male', '120/80', NULL, NULL, 'fever', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1759767864/wwxhgjwyoomnkppxna4m.webp\"]', '{\"patientInfo\": {\"name\": \"parihar\", \"age\": 26, \"gender\": \"Male\", \"bp\": \"120/80\", \"diabetic\": null, \"hyperthyroidism\": null, \"healthIssues\": \"fever\"}, \"reportAnalyses\": [{\"reportUrl\": \"https://res.cloudinary.com/dxsafjcl4/image/upload/v1759767864/wwxhgjwyoomnkppxna4m.webp\", \"detailedFindings\": \"The report indicates the presence of both IgG and IgM dengue antibodies, suggesting a current or recent dengue infection. The IgG level is 25.00 Index, which is above the positive threshold (>2.20). The IgM level is 21.00 Index, also above the positive threshold (>1.10). This could indicate either a primary or secondary dengue infection.\", \"labResults\": {\"Dengue Fever Antibody IgG\": {\"value\": 25.0, \"unit\": \"Index\", \"referenceRange\": \"< 1.80 Negative, 1.80-2.20 Equivocal, > 2.20 Positive\", \"interpretation\": \"The IgG antibody level is elevated, indicating presumptive evidence that the patient has been recently exposed to, or is currently infected with, dengue virus.\"}, \"Dengue Fever Antibody IgM\": {\"value\": 21.0, \"unit\": \"Index\", \"referenceRange\": \"< 0.90 Negative, 0.90-1.10 Equivocal, > 1.10 Positive\", \"interpretation\": \"The IgM antibody level is elevated, which is suggestive of a primary or secondary dengue infection.\"}}, \"anomalies\": [\"Elevated IgG and IgM dengue antibodies.\"], \"possibleConditions\": [\"Acute Dengue Fever\", \"Recent Dengue Fever\", \"Secondary Dengue Infection\"], \"doctorNotes\": \"Patient shows elevated levels of both IgG and IgM antibodies which is indicative of recent exposure or current infection of dengue. Further NS1 Antigen test by ELISA is recommended.\", \"suggestedTests\": [\"NS1 Antigen test by ELISA (if within the first 5 days of fever)\", \"Complete Blood Count (CBC) to monitor platelet levels and assess for any signs of Dengue Hemorrhagic Fever\", \"Liver function tests (LFTs) to monitor for liver involvement\", \"Dengue PCR test to confirm the presence of the virus and serotype\"], \"suggestedMedications\": [\"Paracetamol (Acetaminophen) for fever management\", \"Oral rehydration solutions to maintain hydration\", \"Avoid NSAIDs (e.g., ibuprofen, aspirin) due to the risk of bleeding\"], \"contactDoctor\": \"Urgently to review the results and plan further management.\"}], \"overallSummary\": \"The patient, Parihar, shows laboratory results consistent with a recent or current dengue infection. Both IgG and IgM antibodies are significantly elevated. Further diagnostic tests and close monitoring are essential to determine the stage and severity of the infection.\", \"doctorRecommendations\": [\"Advise patient to rest and stay hydrated.\", \"Monitor platelet counts and liver function closely.\", \"Educate the patient on dengue symptoms and when to seek immediate medical attention (e.g., severe abdominal pain, persistent vomiting, bleeding).\", \"Schedule a follow-up appointment to assess recovery and monitor for complications.\", \"Recommend vector control measures at home and in the community to prevent further spread of dengue.\", \"Rule out other Flavivirus infections due to cross-reactivity.\", \"If symptoms worsen or new symptoms develop, immediate evaluation is required\"]}', '2025-10-06 16:24:48.891403'),
(29, 'parihar', 45, 'Male', '120/80', 'No', 'No', 'fever', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1761204169/ivfninhddojl5ysnqr8z.webp\"]', '{\"patientInfo\": {\"name\": \"parihar\", \"age\": 45, \"gender\": \"Male\", \"bp\": \"120/80\", \"diabetic\": \"No\", \"hyperthyroidism\": \"No\", \"healthIssues\": \"fever\"}, \"reportAnalyses\": [{\"reportUrl\": \"https://res.cloudinary.com/dxsafjcl4/image/upload/v1761204169/ivfninhddojl5ysnqr8z.webp\", \"detailedFindings\": \"The patient\'s dengue fever panel shows elevated levels of both IgG and IgM antibodies. The IgG level is 25.00 Index (reference range: Negative <1.80, Equivocal 1.80-2.20, Positive >2.20), indicating a past or recent dengue infection. The IgM level is 21.00 Index (reference range: Negative <0.90, Equivocal 0.90-1.10, Positive >1.10), suggesting a recent or current infection.  Since patient has fever, NS1 antigen test is recommended in the first 5 days of fever.\", \"labResults\": {\"Dengue Fever Antibody IgG\": {\"value\": 25.0, \"unit\": \"Index\", \"referenceRange\": \"<1.80 Negative, 1.80-2.20 Equivocal, >2.20 Positive\", \"interpretation\": \"The IgG antibody level is elevated, indicating a previous or recent Dengue infection.\"}, \"Dengue Fever Antibody IgM\": {\"value\": 21.0, \"unit\": \"Index\", \"referenceRange\": \"<0.90 Negative, 0.90-1.10 Equivocal, >1.10 Positive\", \"interpretation\": \"The IgM antibody level is elevated, suggesting a recent or current Dengue infection.\"}}, \"anomalies\": [\"Elevated IgG antibody level\", \"Elevated IgM antibody level\"], \"possibleConditions\": [\"Recent Dengue infection\", \"Past Dengue infection with recent re-exposure\", \"Current Dengue infection\"], \"doctorNotes\": \"Patient Parihar presents with a fever and elevated Dengue IgG and IgM antibodies. The elevated IgM suggests a recent or current infection, while the elevated IgG indicates a past or recent infection. Further investigation is needed to confirm current Dengue infection and rule out other possible causes of fever.  It\'s important to consider the possibility of cross-reactivity with other Flaviviruses, as noted in the report.\", \"suggestedTests\": [\"Dengue NS1 Antigen ELISA (if within 5 days of fever onset)\", \"Complete Blood Count (CBC)\", \"Liver Function Test (LFT)\"], \"suggestedMedications\": [\"Paracetamol for fever management (as needed)\", \"Oral rehydration solution to prevent dehydration\"], \"contactDoctor\": \"Follow up with primary care physician or infectious disease specialist for further evaluation and management.\"}], \"overallSummary\": \"Parihar presents with fever, indicating a possible Dengue infection based on the elevated IgG and IgM antibody levels in the dengue fever panel. Further testing, including a NS1 antigen test, is recommended to confirm the diagnosis and assess the severity of the infection. Symptomatic treatment and close monitoring are advised.\", \"doctorRecommendations\": [\"Schedule a follow-up appointment with primary care physician or an infectious disease specialist.\", \"Advise patient on mosquito bite prevention measures.\", \"Monitor patient\'s symptoms closely, especially for signs of Dengue Hemorrhagic Fever (DHF) or Dengue Shock Syndrome (DSS).\"]}', '2025-10-23 07:23:05.609891'),
(30, 'parihar', 25, 'Male', '120/80', NULL, NULL, 'fever', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1761735662/iddjwh4pdp7jouhzrqco.webp\"]', '{\"error\": \"No analysis returned from Gemini\", \"details\": {\"error\": {\"code\": 429, \"message\": \"Resource exhausted. Please try again later. Please refer to https://cloud.google.com/vertex-ai/generative-ai/docs/error-code-429 for more details.\", \"status\": \"RESOURCE_EXHAUSTED\"}}}', '2025-10-29 11:01:23.667418'),
(31, 'parihar', 25, 'Male', '120/80', NULL, NULL, 'fever', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1761735725/iwr9yp2bqxbee6oqaryu.webp\"]', '{\"patientInfo\": {\"name\": \"parihar\", \"age\": 25, \"gender\": \"Male\", \"bp\": \"120/80\", \"diabetic\": null, \"hyperthyroidism\": null, \"healthIssues\": \"fever\"}, \"reportAnalyses\": [{\"reportUrl\": \"https://res.cloudinary.com/dxsafjcl4/image/upload/v1761735725/iwr9yp2bqxbee6oqaryu.webp\", \"detailedFindings\": \"The report indicates positive results for both Dengue Fever Antibody IgG and IgM, suggesting a possible dengue infection. The IgG level is 25.00 Index (reference range: Negative <1.80, Equivocal 1.80-2.20, Positive >2.20), indicating a past or current infection. The IgM level is 21.00 Index (reference range: Negative <0.90, Equivocal 0.90-1.10, Positive >1.10), suggesting a recent or current infection. These results, in conjunction with the patient\'s fever, warrant further investigation and management.\", \"labResults\": {\"Dengue Fever Antibody IgG\": {\"value\": 25.0, \"unit\": \"Index\", \"referenceRange\": \"Negative (< 1.80), Equivocal (1.80-2.20), Positive (> 2.20)\", \"interpretation\": \"The IgG antibody level is significantly elevated, indicating that the patient has either been recently exposed to or is currently infected with the dengue virus.  This also could indicate a past infection.\"}, \"Dengue Fever Antibody IgM\": {\"value\": 21.0, \"unit\": \"Index\", \"referenceRange\": \"Negative (< 0.90), Equivocal (0.90 -1.10), Positive (> 1.10)\", \"interpretation\": \"The IgM antibody level is significantly elevated, suggestive of a primary or secondary dengue infection.  IgM typically indicates a recent infection.\"}}, \"anomalies\": [\"Elevated Dengue Fever Antibody IgG\", \"Elevated Dengue Fever Antibody IgM\"], \"possibleConditions\": [\"Acute Dengue Fever\", \"Recent Dengue Infection\", \"Secondary Dengue Infection\"], \"doctorNotes\": \"Patient presents with fever and lab results indicate a recent or current dengue infection.  The high levels of both IgG and IgM suggest the need for close monitoring and symptomatic treatment. Rule out other Flavivirus infections.\", \"suggestedTests\": [\"Dengue NS1 Antigen ELISA (if within the first 5 days of fever)\", \"Complete Blood Count (CBC) to monitor platelet levels\", \"Liver function tests (LFTs) to assess liver involvement\", \"Dengue PCR (Polymerase Chain Reaction) to confirm acute infection\"], \"suggestedMedications\": [\"Paracetamol (Acetaminophen) for fever management\", \"Oral rehydration solution to maintain hydration\"], \"contactDoctor\": \"Schedule a follow-up appointment to discuss the test results, monitor symptoms, and assess the need for further intervention.\"}], \"overallSummary\": \"The patient, Parihar, a 25-year-old male, presents with fever. Dengue serology reveals elevated levels of both IgG and IgM antibodies, indicative of a current or recent dengue infection. Further diagnostic testing and close clinical monitoring are advised to guide management.\", \"doctorRecommendations\": [\"Monitor vital signs, particularly temperature and blood pressure, regularly.\", \"Advise strict bed rest and mosquito bite prevention measures.\", \"Educate the patient about dengue fever symptoms and when to seek immediate medical attention.\", \"Monitor platelet count and liver function to detect any complications\", \"Advise the patient to avoid NSAIDs like ibuprofen, aspirin\"]}', '2025-10-29 11:02:14.395203'),
(32, 'parihar', 25, 'Male', '120/80', NULL, NULL, 'fever', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1761735743/biyc60xoqjgaadx0ibmo.webp\"]', '{\"patientInfo\": {\"name\": \"parihar\", \"age\": 25, \"gender\": \"Male\", \"bp\": \"120/80\", \"diabetic\": null, \"hyperthyroidism\": null, \"healthIssues\": \"fever\"}, \"reportAnalyses\": [{\"reportUrl\": \"https://res.cloudinary.com/dxsafjcl4/image/upload/v1761735743/biyc60xoqjgaadx0ibmo.webp\", \"detailedFindings\": \"The report indicates the presence of Dengue Fever Antibodies IgG and IgM in the patient\'s serum, suggesting a possible Dengue infection.  The IgG level is 25.00 Index, above the positive threshold of >2.20. The IgM level is 21.00 Index, above the positive threshold of >1.10.  Since both IgG and IgM are positive, this indicates either a recent exposure to or current infection with the dengue virus, or a secondary infection.\", \"labResults\": {\"Dengue Fever Antibody IgG\": {\"value\": 25.0, \"unit\": \"Index\", \"referenceRange\": \"< 1.80 Negative, 1.80-2.20 Equivocal, > 2.20 Positive\", \"interpretation\": \"The IgG level is significantly elevated, suggesting a recent or current Dengue infection or secondary infection. Further testing is recommended.\"}, \"Dengue Fever Antibody IgM\": {\"value\": 21.0, \"unit\": \"Index\", \"referenceRange\": \"< 0.90 Negative, 0.90-1.10 Equivocal, > 1.10 Positive\", \"interpretation\": \"The IgM level is significantly elevated, suggestive of a primary or secondary Dengue infection. Further testing is recommended.\"}}, \"anomalies\": [\"Elevated Dengue Fever Antibody IgG\", \"Elevated Dengue Fever Antibody IgM\"], \"possibleConditions\": [\"Acute Dengue Fever Infection\", \"Recent Dengue Fever Infection\", \"Secondary Dengue Fever Infection\"], \"doctorNotes\": \"Patient presents with fever and positive Dengue Fever antibodies IgG and IgM. Differentiate between primary and secondary infection.\", \"suggestedTests\": [\"Dengue NS1 Antigen ELISA (if fever onset was within 5 days)\", \"Dengue PCR to confirm active infection\", \"Repeat Dengue IgG and IgM serology in 1-2 weeks to assess for changes in antibody titers.\"], \"suggestedMedications\": [\"Supportive care with antipyretics (e.g., Paracetamol) for fever management\", \"Maintain hydration with oral rehydration solutions.\", \"Avoid NSAIDs (e.g., Ibuprofen, Aspirin) due to increased risk of bleeding.\"], \"contactDoctor\": \"Urgently consult with a physician or infectious disease specialist for further evaluation and management.\"}], \"overallSummary\": \"The patient Parihar, age 25, presents with fever and lab results strongly suggestive of a current or recent Dengue Fever infection. Elevated IgG and IgM antibodies are present. Further testing is recommended to confirm the diagnosis and stage of the infection.\", \"doctorRecommendations\": [\"Immediate consultation with an infectious disease specialist.\", \"Initiate supportive care for symptom management.\", \"Order recommended confirmatory tests (NS1 Antigen, Dengue PCR).\", \"Monitor platelet count and hematocrit levels for signs of Dengue Hemorrhagic Fever.\", \"Educate the patient on warning signs of severe dengue and the importance of seeking immediate medical attention if they develop.\"]}', '2025-10-29 11:02:39.856175'),
(33, 'parihar', 25, 'Male', '120/80', NULL, NULL, 'fever', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1761735745/h54ajbeasij5r29y9iyd.webp\"]', '{\"patientInfo\": {\"name\": \"parihar\", \"age\": 25, \"gender\": \"Male\", \"bp\": \"120/80\", \"diabetic\": null, \"hyperthyroidism\": null, \"healthIssues\": \"fever\"}, \"reportAnalyses\": [{\"reportUrl\": \"https://res.cloudinary.com/dxsafjcl4/image/upload/v1761735745/h54ajbeasij5r29y9iyd.webp\", \"detailedFindings\": \"The report indicates a Dengue Fever Panel test was conducted. The results show elevated levels of both Dengue Fever Antibody IgG and IgM, suggesting a current or recent Dengue infection.\", \"labResults\": {\"DENGUE FEVER ANTIBODY, IgG, SERUM\": {\"value\": 25.0, \"unit\": \"Index\", \"referenceRange\": \"Negative (< 1.80), Equivocal (1.80-2.20), Positive (> 2.20)\", \"interpretation\": \"The IgG level is significantly elevated, indicating a recent or current Dengue infection.\"}, \"DENGUE FEVER ANTIBODY, IgM, SERUM\": {\"value\": 21.0, \"unit\": \"Index\", \"referenceRange\": \"Negative (< 0.90), Equivocal (0.90 -1.10), Positive (> 1.10)\", \"interpretation\": \"The IgM level is significantly elevated, which can indicate a primary or secondary Dengue infection.\"}}, \"anomalies\": [\"Elevated Dengue Fever Antibody IgG\", \"Elevated Dengue Fever Antibody IgM\"], \"possibleConditions\": [\"Current Dengue Fever Infection\", \"Recent Dengue Fever Infection\"], \"doctorNotes\": \"Patient presents with fever and lab results indicate a recent or current Dengue infection. Distinguish between primary and secondary infection. Monitor for severe symptoms.\", \"suggestedTests\": [\"NS1 Antigen ELISA (if within the first 5 days of fever)\", \"Dengue PCR test (to confirm active infection and serotype)\", \"Full blood count (to monitor platelet levels and signs of hemoconcentration)\", \"Liver function tests (to assess liver involvement)\"], \"suggestedMedications\": [\"Paracetamol (Acetaminophen) for fever management (avoid NSAIDs like Ibuprofen)\", \"Oral rehydration solution (to maintain hydration)\"], \"contactDoctor\": \"Immediate consultation with a doctor is recommended to confirm the diagnosis and manage the infection.\"}], \"overallSummary\": \"The patient \'parihar\', presents with a fever. The Dengue Fever Panel reveals elevated IgG and IgM antibodies, indicating an active or recent dengue infection. Immediate medical attention is needed for diagnosis confirmation, monitoring and management.\", \"doctorRecommendations\": [\"Consult infectious disease specialist or primary care physician immediately.\", \"Monitor patient\'s platelet count and hematocrit levels regularly.\", \"Educate patient about dengue fever symptoms, warning signs, and mosquito bite prevention measures.\", \"Advise patient to avoid mosquito bites to prevent further transmission.\", \"Encourage rest and adequate fluid intake.\"]}', '2025-10-29 11:02:40.457601'),
(34, 'parihar', 20, 'Male', '120/80', NULL, NULL, 'fever', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1761739216/kvwwwwrmtr3cougmjk9y.webp\"]', '{\"patientInfo\": {\"name\": \"Parihar\", \"age\": 26, \"gender\": \"Male\", \"bp\": \"120/80\", \"diabetic\": null, \"hyperthyroidism\": null, \"healthIssues\": \"Fever\"}, \"reportAnalyses\": [{\"reportUrl\": \"https://res.cloudinary.com/dxsafjcl4/image/upload/v1761739216/kvwwwwrmtr3cougmjk9y.webp\", \"detailedFindings\": \"The patient\'s Dengue Fever Panel, performed via ELISA, indicates a positive result for both IgG and IgM antibodies. The Dengue IgG antibody level is 25.00 Index, which falls into the \'Positive\' range (> 2.20 Index). This suggests that the patient has either been recently exposed to the dengue virus or is in the later stage of a current infection. The Dengue IgM antibody level is 21.00 Index, also falling into the \'Positive\' range (> 1.10 Index). A positive IgM result is highly suggestive of an active, recent dengue infection, which can be either primary or secondary. The coexistence of positive IgM and IgG antibodies, especially with reported fever, is a strong indicator of an active dengue fever infection, potentially a secondary infection, or a primary infection where IgG levels have already started to rise. The lab notes mention the possibility of cross-reactivity with other Flaviviruses (e.g., Murray Valley encephalitis, Japanese encephalitis, Yellow fever, West Nile viruses), which is a general consideration for antibody tests in endemic regions.\", \"labResults\": {\"DengueFeverAntibodyIgGSerumELISA\": {\"value\": 25.0, \"unit\": \"Index\", \"referenceRange\": \"Negative (< 1.80), Equivocal (1.80 - 2.20), Positive (> 2.20)\", \"interpretation\": \"Positive. The IgG antibody is detected at a significantly elevated level. This indicates that the patient has been exposed to the dengue virus in the past or is in the convalescent (later) phase of a current infection. In the presence of positive IgM, this pattern can be seen in both primary and secondary dengue infections, but is often associated with secondary infections.\"}, \"DengueFeverAntibodyIgMSerumELISA\": {\"value\": 21.0, \"unit\": \"Index\", \"referenceRange\": \"Negative (< 0.90), Equivocal (0.90 - 1.10), Positive (> 1.10)\", \"interpretation\": \"Positive. The IgM antibody is detected at a significantly elevated level. This is a strong indicator of an acute or recent dengue infection (primary or secondary). IgM antibodies are typically the first to appear after infection, usually within 3-5 days of symptom onset.\"}}, \"anomalies\": [\"Elevated Dengue Fever IgG Antibody level (25.00 Index), indicating past exposure or current infection.\", \"Elevated Dengue Fever IgM Antibody level (21.00 Index), indicating an active or recent infection.\"], \"possibleConditions\": [\"Dengue Fever (active infection)\", \"Secondary Dengue Infection (more likely given concurrent positive IgG, though not definitive without baseline IgG or seroconversion)\"], \"doctorNotes\": \"No specific doctor\'s personal notes are provided in the report. The \'Note\' section from the lab recommends NS1 Antigen testing for the first 5 days of fever and IgG & IgM antibody testing after 7-10 days. The \'Comments\' provide general information on Dengue virus, its transmission by Aedes mosquitoes, and the potential for severe forms like Dengue hemorrhagic fever or Dengue shock syndrome.\", \"suggestedTests\": [\"Complete Blood Count (CBC) with platelet count and hematocrit: Essential for monitoring dengue progression and identifying warning signs like thrombocytopenia (low platelets) or hemoconcentration (rise in hematocrit).\", \"Liver Function Tests (LFTs): To assess for liver involvement (e.g., elevated ALT/AST) which can occur in dengue.\", \"Renal Function Tests (RFTs) and Electrolytes: To monitor kidney function and fluid/electrolyte balance, especially if the patient experiences significant fluid loss or requires intravenous fluids.\", \"Dengue NS1 Antigen test: While the report suggests this for the first 5 days, if the fever onset was very recent (within 5 days), it could still provide a direct confirmation of viral presence. However, given positive IgM, the patient is likely beyond this window.\", \"Repeat Dengue antibody testing: If initial symptoms are atypical or to monitor seroconversion/antibody dynamics, though current results are clearly positive.\"], \"suggestedMedications\": [\"Paracetamol (Acetaminophen): For fever and pain management. Strictly avoid Non-Steroidal Anti-Inflammatory Drugs (NSAIDs) like Ibuprofen, Aspirin, or Naproxen, as they can increase the risk of bleeding in dengue patients.\", \"Oral Rehydration Therapy: Encourage ample intake of fluids (water, oral rehydration salts, clear soups, fruit juices) to prevent dehydration. This is crucial for dengue management.\", \"No specific antiviral medication is available for dengue.\"], \"contactDoctor\": \"Immediate consultation with the referring physician is strongly advised for a thorough clinical evaluation, assessment of symptoms, monitoring for severe dengue warning signs, and to establish a personalized management plan.\"}], \"overallSummary\": \"Parihar, a 26-year-old male presenting with fever, has tested positive for both Dengue IgG and IgM antibodies. These results strongly indicate an active dengue fever infection. The concurrent positivity of IgM and IgG suggests recent infection, possibly a secondary dengue episode. While the patient\'s blood pressure is currently normal at 120/80, close clinical monitoring for any warning signs of severe dengue is critical. Supportive care, including vigilant hydration and appropriate fever management, will be paramount.\", \"doctorRecommendations\": [\"Consult the treating physician without delay for clinical correlation of the lab results with the patient\'s symptoms and physical examination findings.\", \"Strictly follow the physician\'s advice regarding fluid intake, ensuring adequate oral rehydration. Be alert for any signs of dehydration or decreased urine output.\", \"Use Paracetamol (Acetaminophen) for fever and body aches as prescribed. Avoid all NSAIDs (e.g., Ibuprofen, Aspirin, Diclofenac) due to the increased risk of bleeding in dengue.\", \"Monitor for warning signs of severe dengue, which include severe abdominal pain, persistent vomiting (3 or more times in 1 hour or 4-5 times in 6 hours), bleeding (from gums, nose, skin petechiae, or blood in vomit/stool), rapid breathing, fatigue, restlessness, or cold/clammy extremities. Seek immediate emergency medical care if any such signs develop.\", \"Maintain strict rest and avoid strenuous physical activity.\", \"Regularly follow up with the physician for repeat blood tests (especially platelet count and hematocrit) to track disease progression and guide management.\"]}', '2025-10-29 12:01:14.851917'),
(35, 'parihar', 20, 'Male', '120/80', NULL, NULL, 'fever', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1761739380/luokhqtufxvn3uvsvfyl.webp\"]', '{\"patientInfo\": {\"name\": \"parihar\", \"age\": 20, \"gender\": \"Male\", \"bp\": \"120/80\", \"diabetic\": null, \"hyperthyroidism\": null, \"healthIssues\": \"fever\"}, \"reportAnalyses\": [{\"reportUrl\": \"https://res.cloudinary.com/dxsafjcl4/image/upload/v1761739380/luokhqtufxvn3uvsvfyl.webp\", \"detailedFindings\": \"The patient\'s Dengue Fever Panel results show significantly elevated levels for both IgG and IgM antibodies. The Dengue IgG antibody result is 25.00 Index, which is well above the positive threshold of >2.20, indicating the presence of IgG antibodies. The Dengue IgM antibody result is 21.00 Index, also well above the positive threshold of >1.10, indicating the presence of IgM antibodies. A positive IgM antibody suggests a recent or active infection, while a positive IgG antibody can indicate a recent exposure, current infection, or past infection. The co-occurrence of high positive IgM and IgG strongly suggests an active dengue infection, possibly a secondary infection, or a primary infection that has progressed to a stage where IgG is also significantly elevated.\", \"labResults\": {\"DENGUE_FEVER_ANTIBODY_IgG_SERUM\": {\"value\": 25.0, \"unit\": \"Index\", \"referenceRange\": \"Negative (< 1.80), Equivocal (1.80 - 2.20), Positive (> 2.20)\", \"interpretation\": \"The IgG antibody is detected at a high level, indicating presumptive evidence that the patient has been recently exposed to or is currently infected with dengue virus.\"}, \"DENGUE_FEVER_ANTIBODY_IgM_SERUM\": {\"value\": 21.0, \"unit\": \"Index\", \"referenceRange\": \"Negative (< 0.90), Equivocal (0.90 - 1.10), Positive (> 1.10)\", \"interpretation\": \"The IgM antibody is detected at a high level, suggesting a primary or secondary dengue infection.\"}}, \"anomalies\": [\"Dengue IgG antibody is significantly positive (25.00 Index), indicating recent exposure or current infection.\", \"Dengue IgM antibody is significantly positive (21.00 Index), indicating an active or recent infection.\"], \"possibleConditions\": [\"Dengue Infection (Acute/Active, possibly Secondary)\"], \"doctorNotes\": \"Notes from the report indicate that the recommended test for the first 5 days of fever is NS1 Antigen by ELISA, while after 7-10 days, Dengue fever antibodies IgG & IgM by ELISA are recommended. It also states that cross-reactivity can occur with other Flaviviruses (e.g., Murray Valley encephalitis, Japanese encephalitis, Yellow fever, West Nile viruses). The comments section provides general information about Dengue viruses, their transmission by Aedes aegypti and Aedes albopictus mosquitoes, and the disease\'s spectrum, which can range from subclinical to severe forms like Dengue hemorrhagic fever or Dengue shock syndrome.\", \"suggestedTests\": [\"Complete Blood Count (CBC) with Platelet Count (to monitor for thrombocytopenia and hemoconcentration)\", \"Liver Function Tests (LFTs)\", \"Renal Function Tests (RFTs)\", \"Serial platelet counts (if hospitalized or if platelet count is decreasing)\"], \"suggestedMedications\": [\"Paracetamol (Acetaminophen) for fever and pain relief (avoid NSAIDs like ibuprofen, aspirin)\", \"Oral rehydration fluids\", \"Intravenous fluids (if severe dehydration or inability to tolerate oral fluids)\"], \"contactDoctor\": \"Immediate consultation with a physician is highly recommended to confirm the diagnosis, assess the severity of the dengue infection, and establish a comprehensive management plan due to the positive antibody results.\"}], \"overallSummary\": \"Parihar, a 20-year-old male presenting with fever, has tested strongly positive for both Dengue IgG and IgM antibodies. These results are indicative of an active dengue infection. The high levels of both antibodies suggest either a recent primary infection or a secondary dengue infection. This finding necessitates urgent medical evaluation and close monitoring for potential complications associated with dengue.\", \"doctorRecommendations\": [\"Seek immediate medical attention from a healthcare provider for clinical correlation and further management.\", \"Ensure adequate fluid intake through oral rehydration; intravenous fluids may be necessary depending on clinical status.\", \"Strictly monitor for warning signs of severe dengue such as severe abdominal pain, persistent vomiting, bleeding manifestations, lethargy, or rapid drop in platelet count.\", \"Regular monitoring of complete blood count, especially platelet count, is crucial.\", \"Use Paracetamol (Acetaminophen) for fever and body aches; avoid Aspirin, Ibuprofen, and other NSAIDs due to increased risk of bleeding.\", \"Rest adequately.\"]}', '2025-10-29 12:03:33.441704');
INSERT INTO `mychatbot_reportanalysis` (`id`, `patient_name`, `age`, `gender`, `bp`, `diabetic`, `hyperthyroidism`, `health_issues`, `report_urls`, `ai_result`, `created_at`) VALUES
(36, 'Karipe Neeraj Kumar', 26, 'Male', '120/80', NULL, NULL, 'fever', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1761739422/tluk6enjlo2wii6gksto.webp\"]', '{\"patientInfo\": {\"name\": \"Bhojraj Parihar\", \"age\": 26, \"gender\": \"Male\", \"bp\": null, \"diabetic\": null, \"hyperthyroidism\": null, \"healthIssues\": \"fever\"}, \"reportAnalyses\": [{\"reportUrl\": \"https://res.cloudinary.com/dxsafjcl4/image/upload/v1761739422/tluk6enjlo2wii6gksto.webp\", \"detailedFindings\": \"The Dengue Fever Panel report indicates significantly elevated levels of both Dengue IgG and IgM antibodies. The Dengue Fever Antibody, IgG, Serum ELISA result is 25.00 Index, which is well above the positive threshold of >2.20 Index. The Dengue Fever Antibody, IgM, Serum ELISA result is 21.00 Index, also substantially higher than the positive threshold of >1.10 Index. These findings suggest a strong likelihood of a recent or active Dengue virus infection. The presence of both IgM (early indicator) and IgG (later indicator, persisting longer) antibodies points towards a current or very recent infection, possibly primary or secondary, requiring clinical correlation.\", \"labResults\": {\"DENGUE_FEVER_ANTIBODY_IGG_SERUM_ELISA\": {\"value\": 25.0, \"unit\": \"Index\", \"referenceRange\": \"< 1.80 (Negative), 1.80 - 2.20 (Equivocal), > 2.20 (Positive)\", \"interpretation\": \"Your IgG antibody test result is significantly positive. This indicates presumptive evidence that you have recently been exposed to or are currently infected with the dengue virus.\"}, \"DENGUE_FEVER_ANTIBODY_IGM_SERUM_ELISA\": {\"value\": 21.0, \"unit\": \"Index\", \"referenceRange\": \"< 0.90 (Negative), 0.90 - 1.10 (Equivocal), > 1.10 (Positive)\", \"interpretation\": \"Your IgM antibody test result is significantly positive. This indicates a probable recent or active dengue infection, which could be a primary (first-time) or a secondary (recurrent) infection.\"}}, \"anomalies\": [\"Elevated Dengue IgG Antibody (25.00 Index, Positive)\", \"Elevated Dengue IgM Antibody (21.00 Index, Positive)\"], \"possibleConditions\": [\"Acute Dengue Fever (Primary Infection)\", \"Acute Dengue Fever (Secondary Infection)\"], \"doctorNotes\": \"The patient\'s clinical presentation of fever, combined with significantly positive Dengue IgG and IgM antibodies, strongly indicates an active or recent dengue virus infection. IgM antibodies typically appear early in the infection and decline after several weeks, while IgG antibodies rise later and persist for years. The detection of both at these elevated levels is highly suggestive of a current or very recent infection. Clinical correlation with the patient\'s symptoms (fever) and epidemiological history is crucial. The report also notes potential cross-reactivity with other Flaviviruses (e.g., Murray Valley encephalitis, Japanese encephalitis, Yellow fever & West Nile viruses), but dengue remains the primary consideration given the results and typical presentation.\", \"suggestedTests\": [\"NS1 Antigen test by ELISA (if the fever onset is within the first 5 days, as per report note)\", \"Complete Blood Count (CBC) with platelet count and hematocrit (to monitor for signs of severe dengue)\", \"Liver function tests (LFTs) to assess for liver involvement\", \"Repeat Dengue IgG and IgM ELISA after 7-14 days (to monitor antibody titer changes and confirm the phase of infection)\"], \"suggestedMedications\": [\"Paracetamol (Acetaminophen) for fever and pain relief (avoid NSAIDs due to increased bleeding risk)\", \"Oral rehydration therapy (ORT) or intravenous fluids (if necessary, to prevent and manage dehydration)\"], \"contactDoctor\": \"Immediate consultation with a physician is strongly recommended for a comprehensive medical assessment, confirmation of diagnosis, and management planning. The patient should be monitored closely for any warning signs of severe dengue.\"}], \"overallSummary\": \"The patient, Bhojraj Parihar, a 26-year-old male presenting with fever, has a serological profile highly indicative of an active or recent Dengue virus infection, with both IgG and IgM antibodies being significantly positive. This necessitates prompt medical attention, clinical correlation, and careful monitoring for progression or severe dengue warning signs.\", \"doctorRecommendations\": [\"Seek immediate consultation with a primary care physician or an infectious disease specialist for a thorough evaluation and personalized treatment plan.\", \"Ensure adequate rest and maintain good hydration by drinking plenty of fluids. Oral rehydration solutions are highly recommended.\", \"Use Paracetamol (Acetaminophen) for fever and body aches. Strictly avoid Non-Steroidal Anti-Inflammatory Drugs (NSAIDs) such as ibuprofen or aspirin, as they can increase the risk of bleeding in dengue patients.\", \"Monitor closely for any warning signs of severe dengue, which include severe abdominal pain, persistent vomiting, rapid breathing, bleeding manifestations (e.g., nosebleeds, gum bleeds, red spots on skin), lethargy, or irritability. Seek emergency medical care immediately if any of these signs appear.\", \"Follow up with the treating doctor for further instructions, potential repeat laboratory tests, and ongoing management of the condition.\"]}', '2025-10-29 12:04:15.613393'),
(37, 'venu', 21, 'Male', '', NULL, NULL, 'regular check up', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1763008773/k2gibbdpdbwryjmq0dcs.png\"]', '{\"error\": \"No analysis returned from Gemini\", \"details\": {\"error\": {\"code\": 429, \"message\": \"You exceeded your current quota, please check your plan and billing details. For more information on this error, head to: https://ai.google.dev/gemini-api/docs/rate-limits. To monitor your current usage, head to: https://ai.dev/usage?tab=rate-limit. \\n* Quota exceeded for metric: generativelanguage.googleapis.com/generate_content_free_tier_input_token_count, limit: 250000\\nPlease retry in 22.69666635s.\", \"status\": \"RESOURCE_EXHAUSTED\", \"details\": [{\"@type\": \"type.googleapis.com/google.rpc.Help\", \"links\": [{\"description\": \"Learn more about Gemini API quotas\", \"url\": \"https://ai.google.dev/gemini-api/docs/rate-limits\"}]}, {\"@type\": \"type.googleapis.com/google.rpc.QuotaFailure\", \"violations\": [{\"quotaMetric\": \"generativelanguage.googleapis.com/generate_content_free_tier_input_token_count\", \"quotaId\": \"GenerateContentInputTokensPerModelPerMinute-FreeTier\", \"quotaDimensions\": {\"location\": \"global\", \"model\": \"gemini-2.5-flash\"}, \"quotaValue\": \"250000\"}]}, {\"@type\": \"type.googleapis.com/google.rpc.RetryInfo\", \"retryDelay\": \"22s\"}]}}}', '2025-11-13 04:39:40.221683'),
(38, 'venu', 21, 'Male', '', NULL, NULL, 'regular check up', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1763008805/q27pmqqrwfbcjro1hf8r.png\"]', '{\"error\": \"No analysis returned from Gemini\", \"details\": {\"error\": {\"code\": 429, \"message\": \"You exceeded your current quota, please check your plan and billing details. For more information on this error, head to: https://ai.google.dev/gemini-api/docs/rate-limits. To monitor your current usage, head to: https://ai.dev/usage?tab=rate-limit. \\n* Quota exceeded for metric: generativelanguage.googleapis.com/generate_content_free_tier_input_token_count, limit: 250000\\nPlease retry in 52.384950726s.\", \"status\": \"RESOURCE_EXHAUSTED\", \"details\": [{\"@type\": \"type.googleapis.com/google.rpc.Help\", \"links\": [{\"description\": \"Learn more about Gemini API quotas\", \"url\": \"https://ai.google.dev/gemini-api/docs/rate-limits\"}]}, {\"@type\": \"type.googleapis.com/google.rpc.QuotaFailure\", \"violations\": [{\"quotaMetric\": \"generativelanguage.googleapis.com/generate_content_free_tier_input_token_count\", \"quotaId\": \"GenerateContentInputTokensPerModelPerMinute-FreeTier\", \"quotaDimensions\": {\"location\": \"global\", \"model\": \"gemini-2.5-flash\"}, \"quotaValue\": \"250000\"}]}, {\"@type\": \"type.googleapis.com/google.rpc.RetryInfo\", \"retryDelay\": \"52s\"}]}}}', '2025-11-13 04:40:10.622607'),
(39, 'venu', 21, 'Male', '120/80', NULL, NULL, 'health report', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1763008839/ijypixckpwylknzu2akc.png\"]', '{\"error\": \"No analysis returned from Gemini\", \"details\": {\"error\": {\"code\": 429, \"message\": \"You exceeded your current quota, please check your plan and billing details. For more information on this error, head to: https://ai.google.dev/gemini-api/docs/rate-limits. To monitor your current usage, head to: https://ai.dev/usage?tab=rate-limit. \\n* Quota exceeded for metric: generativelanguage.googleapis.com/generate_content_free_tier_input_token_count, limit: 250000\\nPlease retry in 17.977397248s.\", \"status\": \"RESOURCE_EXHAUSTED\", \"details\": [{\"@type\": \"type.googleapis.com/google.rpc.Help\", \"links\": [{\"description\": \"Learn more about Gemini API quotas\", \"url\": \"https://ai.google.dev/gemini-api/docs/rate-limits\"}]}, {\"@type\": \"type.googleapis.com/google.rpc.QuotaFailure\", \"violations\": [{\"quotaMetric\": \"generativelanguage.googleapis.com/generate_content_free_tier_input_token_count\", \"quotaId\": \"GenerateContentInputTokensPerModelPerMinute-FreeTier\", \"quotaDimensions\": {\"location\": \"global\", \"model\": \"gemini-2.5-flash\"}, \"quotaValue\": \"250000\"}]}, {\"@type\": \"type.googleapis.com/google.rpc.RetryInfo\", \"retryDelay\": \"17s\"}]}}}', '2025-11-13 04:40:44.958456'),
(40, 'venu', 21, 'Male', '120/80', NULL, NULL, 'health check up', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1763008970/vnq30u3nxdwd83ehds2s.png\"]', '{\"error\": \"No analysis returned from Gemini\", \"details\": {\"error\": {\"code\": 429, \"message\": \"You exceeded your current quota, please check your plan and billing details. For more information on this error, head to: https://ai.google.dev/gemini-api/docs/rate-limits. To monitor your current usage, head to: https://ai.dev/usage?tab=rate-limit. \\n* Quota exceeded for metric: generativelanguage.googleapis.com/generate_content_free_tier_input_token_count, limit: 250000\\nPlease retry in 7.867723259s.\", \"status\": \"RESOURCE_EXHAUSTED\", \"details\": [{\"@type\": \"type.googleapis.com/google.rpc.Help\", \"links\": [{\"description\": \"Learn more about Gemini API quotas\", \"url\": \"https://ai.google.dev/gemini-api/docs/rate-limits\"}]}, {\"@type\": \"type.googleapis.com/google.rpc.QuotaFailure\", \"violations\": [{\"quotaMetric\": \"generativelanguage.googleapis.com/generate_content_free_tier_input_token_count\", \"quotaId\": \"GenerateContentInputTokensPerModelPerMinute-FreeTier\", \"quotaDimensions\": {\"model\": \"gemini-2.5-flash\", \"location\": \"global\"}, \"quotaValue\": \"250000\"}]}, {\"@type\": \"type.googleapis.com/google.rpc.RetryInfo\", \"retryDelay\": \"7s\"}]}}}', '2025-11-13 04:42:55.070400'),
(41, 'venu', 21, 'Male', '120/80', NULL, NULL, 'health check up', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1763009086/i0kdhboetbkn2foanvns.png\"]', '{\"error\": \"No analysis returned from Gemini\", \"details\": {\"error\": {\"code\": 429, \"message\": \"You exceeded your current quota, please check your plan and billing details. For more information on this error, head to: https://ai.google.dev/gemini-api/docs/rate-limits. To monitor your current usage, head to: https://ai.dev/usage?tab=rate-limit. \\n* Quota exceeded for metric: generativelanguage.googleapis.com/generate_content_free_tier_input_token_count, limit: 250000\\nPlease retry in 11.85344202s.\", \"status\": \"RESOURCE_EXHAUSTED\", \"details\": [{\"@type\": \"type.googleapis.com/google.rpc.Help\", \"links\": [{\"description\": \"Learn more about Gemini API quotas\", \"url\": \"https://ai.google.dev/gemini-api/docs/rate-limits\"}]}, {\"@type\": \"type.googleapis.com/google.rpc.QuotaFailure\", \"violations\": [{\"quotaMetric\": \"generativelanguage.googleapis.com/generate_content_free_tier_input_token_count\", \"quotaId\": \"GenerateContentInputTokensPerModelPerMinute-FreeTier\", \"quotaDimensions\": {\"model\": \"gemini-2.5-flash\", \"location\": \"global\"}, \"quotaValue\": \"250000\"}]}, {\"@type\": \"type.googleapis.com/google.rpc.RetryInfo\", \"retryDelay\": \"11s\"}]}}}', '2025-11-13 04:44:51.078743'),
(42, 'parihar', 26, 'Male', '120/80', NULL, NULL, 'fever', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1763009177/bkiijhfvmrc2qb1ddqcc.webp\"]', '{\"patientInfo\": {\"name\": \"parihar\", \"age\": 26, \"gender\": \"Male\", \"bp\": \"120/80\", \"diabetic\": null, \"hyperthyroidism\": null, \"healthIssues\": \"fever\"}, \"reportAnalyses\": [{\"reportUrl\": \"https://res.cloudinary.com/dxsafjcl4/image/upload/v1763009177/bkiijhfvmrc2qb1ddqcc.webp\", \"detailedFindings\": \"The patient, Bhojraj Parihar, a 26-year-old male, underwent a Dengue Fever Panel (ELISA). The report indicates positive results for both Dengue Fever IgG and IgM antibodies. Specifically, the Dengue Fever Antibody IgG result is 25.00 Index, which falls into the positive range (> 2.20). The Dengue Fever Antibody IgM result is 21.00 Index, also falling into the positive range (> 1.10). The presence of both IgG and IgM antibodies is highly suggestive of a current or recent dengue infection, potentially a primary or secondary infection. The report also notes that cross-reactivity is observed within the Flavivirus group, including Murray Valley encephalitis, Japanese encephalitis, Yellow fever, and West Nile viruses.\", \"labResults\": {\"DENGUE FEVER ANTIBODY, IgG, SERUM\": {\"value\": 25.0, \"unit\": \"Index\", \"referenceRange\": \"< 1.80 (Negative), 1.80 - 2.20 (Equivocal), > 2.20 (Positive)\", \"interpretation\": \"Positive, indicating presumptive evidence of recent or current exposure to or infection with the dengue virus. This is significantly above the positive threshold.\"}, \"DENGUE FEVER ANTIBODY, IgM, SERUM\": {\"value\": 21.0, \"unit\": \"Index\", \"referenceRange\": \"< 0.90 (Negative), 0.90 - 1.10 (Equivocal), > 1.10 (Positive)\", \"interpretation\": \"Positive, highly suggestive of a primary or secondary dengue infection. This is significantly above the positive threshold.\"}}, \"anomalies\": [\"Dengue Fever Antibody IgG: Positive (25.00 Index)\", \"Dengue Fever Antibody IgM: Positive (21.00 Index)\"], \"possibleConditions\": [\"Dengue Infection (Acute or Recent, likely Primary or Secondary)\"], \"doctorNotes\": \"IgG antibody detected indicating presumptive evidence that the patient has been recently exposed to/or currently infected with dengue virus. IgM antibody detected. Suggestive of Primary / Secondary Dengue infection. Cross reactivity is seen in the Flavivirus group between Dengue virus, Murray Valley encephalitis, Japanese encephalitis, Yellow fever & West Nile viruses.\", \"suggestedTests\": [\"Complete Blood Count (CBC) with platelet count to monitor for thrombocytopenia, a common complication of dengue.\", \"Liver function tests (LFTs) to assess for liver involvement.\", \"Renal function tests (RFTs).\", \"NS1 Antigen test (if fever onset was very recent, although IgM is positive here, NS1 is usually detectable earlier).\", \"Serological tests for other Flaviviruses if clinical presentation is atypical or there\'s a relevant travel history to rule out cross-reacting infections.\"], \"suggestedMedications\": [\"Acetaminophen (Paracetamol) for fever and pain relief. (Avoid NSAIDs like ibuprofen or aspirin due to increased risk of bleeding in dengue).\", \"Oral rehydration solutions to prevent dehydration.\", \"Intravenous fluids if oral intake is insufficient or signs of dehydration are present (under medical supervision).\"], \"contactDoctor\": \"Immediate contact with a physician is crucial for clinical correlation of these positive dengue antibody results, comprehensive evaluation, and initiation of an appropriate management plan. Close monitoring for warning signs of severe dengue is essential.\"}], \"overallSummary\": \"The patient, a 26-year-old male named Bhojraj Parihar, presented with fever and a Dengue Fever Panel. The report shows positive results for both Dengue Fever IgG and IgM antibodies, strongly indicating an active or recent dengue infection. The simultaneous positivity of both antibodies suggests either a late primary infection or a secondary infection. Given these findings, immediate medical attention and close monitoring for progression to severe dengue are paramount.\", \"doctorRecommendations\": [\"Seek immediate medical consultation with a healthcare professional for clinical assessment, diagnosis confirmation, and a tailored treatment plan.\", \"Monitor vital signs (temperature, blood pressure, pulse) and platelet count regularly as advised by the physician.\", \"Ensure adequate fluid intake through oral rehydration to prevent dehydration. If oral intake is difficult, intravenous fluids might be necessary.\", \"Use Acetaminophen (Paracetamol) for fever and pain; strictly avoid NSAIDs (e.g., ibuprofen, aspirin) due to the risk of hemorrhage.\", \"Rest adequately and limit physical activity.\", \"Be vigilant for any warning signs of severe dengue, which include severe abdominal pain, persistent vomiting, rapid breathing, bleeding manifestations (e.g., nosebleeds, gum bleeding, red spots on skin), lethargy, or restlessness. Report any such symptoms immediately to the doctor.\", \"Follow up with the treating physician for further guidance, repeat tests, and management adjustments based on clinical evolution.\"]}', '2025-11-13 04:46:54.956417'),
(43, 'parihar', 26, 'Male', '120/80', NULL, NULL, 'fever', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1763021705/nulfzflrqkgh2vtpdcgv.webp\"]', '{\"error\": \"No analysis returned from Gemini\", \"details\": {\"error\": {\"code\": 503, \"message\": \"The model is overloaded. Please try again later.\", \"status\": \"UNAVAILABLE\"}}}', '2025-11-13 08:15:16.337896'),
(44, 'parihar', 26, 'Male', '120/80', NULL, NULL, 'fever', '[\"https://res.cloudinary.com/dxsafjcl4/image/upload/v1763021757/qqx4ibyjxz085iofviha.webp\"]', '{\"error\": \"No analysis returned from Gemini\", \"details\": {\"error\": {\"code\": 503, \"message\": \"The model is overloaded. Please try again later.\", \"status\": \"UNAVAILABLE\"}}}', '2025-11-13 08:16:11.921690');

-- --------------------------------------------------------

--
-- Table structure for table `register`
--

CREATE TABLE `register` (
  `username` varchar(70) NOT NULL,
  `password` varchar(70) NOT NULL,
  `contact` int(70) NOT NULL,
  `email` varchar(70) NOT NULL,
  `address` varchar(70) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `register`
--

INSERT INTO `register` (`username`, `password`, `contact`, `email`, `address`) VALUES
('neeraj', '2345', 2147483647, 'abc@gmail.com', 'hyd');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `username` varchar(70) NOT NULL,
  `password` varchar(70) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indexes for table `auth_user`
--
ALTER TABLE `auth_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  ADD KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`);

--
-- Indexes for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  ADD KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`);

--
-- Indexes for table `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indexes for table `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Indexes for table `mychatbot_reportanalysis`
--
ALTER TABLE `mychatbot_reportanalysis`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `mychatbot_reportanalysis`
--
ALTER TABLE `mychatbot_reportanalysis`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Constraints for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Constraints for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);
--
-- Database: `dealerhub`
--
CREATE DATABASE IF NOT EXISTS `dealerhub` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `dealerhub`;

-- --------------------------------------------------------

--
-- Table structure for table `adminhub_promotion`
--
-- Error reading structure for table dealerhub.adminhub_promotion: #1932 - Table &#039;dealerhub.adminhub_promotion&#039; doesn&#039;t exist in engine
-- Error reading data for table dealerhub.adminhub_promotion: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `dealerhub`.`adminhub_promotion`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--
-- Error reading structure for table dealerhub.auth_group: #1932 - Table &#039;dealerhub.auth_group&#039; doesn&#039;t exist in engine
-- Error reading data for table dealerhub.auth_group: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `dealerhub`.`auth_group`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--
-- Error reading structure for table dealerhub.auth_group_permissions: #1932 - Table &#039;dealerhub.auth_group_permissions&#039; doesn&#039;t exist in engine
-- Error reading data for table dealerhub.auth_group_permissions: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `dealerhub`.`auth_group_permissions`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--
-- Error reading structure for table dealerhub.auth_permission: #1932 - Table &#039;dealerhub.auth_permission&#039; doesn&#039;t exist in engine
-- Error reading data for table dealerhub.auth_permission: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `dealerhub`.`auth_permission`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `auth_user`
--
-- Error reading structure for table dealerhub.auth_user: #1932 - Table &#039;dealerhub.auth_user&#039; doesn&#039;t exist in engine
-- Error reading data for table dealerhub.auth_user: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `dealerhub`.`auth_user`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--
-- Error reading structure for table dealerhub.auth_user_groups: #1932 - Table &#039;dealerhub.auth_user_groups&#039; doesn&#039;t exist in engine
-- Error reading data for table dealerhub.auth_user_groups: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `dealerhub`.`auth_user_groups`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--
-- Error reading structure for table dealerhub.auth_user_user_permissions: #1932 - Table &#039;dealerhub.auth_user_user_permissions&#039; doesn&#039;t exist in engine
-- Error reading data for table dealerhub.auth_user_user_permissions: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `dealerhub`.`auth_user_user_permissions`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--
-- Error reading structure for table dealerhub.django_admin_log: #1932 - Table &#039;dealerhub.django_admin_log&#039; doesn&#039;t exist in engine
-- Error reading data for table dealerhub.django_admin_log: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `dealerhub`.`django_admin_log`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--
-- Error reading structure for table dealerhub.django_content_type: #1932 - Table &#039;dealerhub.django_content_type&#039; doesn&#039;t exist in engine
-- Error reading data for table dealerhub.django_content_type: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `dealerhub`.`django_content_type`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--
-- Error reading structure for table dealerhub.django_migrations: #1932 - Table &#039;dealerhub.django_migrations&#039; doesn&#039;t exist in engine
-- Error reading data for table dealerhub.django_migrations: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `dealerhub`.`django_migrations`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--
-- Error reading structure for table dealerhub.django_session: #1932 - Table &#039;dealerhub.django_session&#039; doesn&#039;t exist in engine
-- Error reading data for table dealerhub.django_session: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `dealerhub`.`django_session`&#039; at line 1
--
-- Database: `phpmyadmin`
--
CREATE DATABASE IF NOT EXISTS `phpmyadmin` DEFAULT CHARACTER SET utf8 COLLATE utf8_bin;
USE `phpmyadmin`;

-- --------------------------------------------------------

--
-- Table structure for table `pma__bookmark`
--
-- Error reading structure for table phpmyadmin.pma__bookmark: #1932 - Table &#039;phpmyadmin.pma__bookmark&#039; doesn&#039;t exist in engine
-- Error reading data for table phpmyadmin.pma__bookmark: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `phpmyadmin`.`pma__bookmark`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `pma__central_columns`
--
-- Error reading structure for table phpmyadmin.pma__central_columns: #1932 - Table &#039;phpmyadmin.pma__central_columns&#039; doesn&#039;t exist in engine
-- Error reading data for table phpmyadmin.pma__central_columns: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `phpmyadmin`.`pma__central_columns`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `pma__column_info`
--
-- Error reading structure for table phpmyadmin.pma__column_info: #1932 - Table &#039;phpmyadmin.pma__column_info&#039; doesn&#039;t exist in engine
-- Error reading data for table phpmyadmin.pma__column_info: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `phpmyadmin`.`pma__column_info`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `pma__designer_settings`
--
-- Error reading structure for table phpmyadmin.pma__designer_settings: #1932 - Table &#039;phpmyadmin.pma__designer_settings&#039; doesn&#039;t exist in engine
-- Error reading data for table phpmyadmin.pma__designer_settings: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `phpmyadmin`.`pma__designer_settings`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `pma__export_templates`
--
-- Error reading structure for table phpmyadmin.pma__export_templates: #1932 - Table &#039;phpmyadmin.pma__export_templates&#039; doesn&#039;t exist in engine
-- Error reading data for table phpmyadmin.pma__export_templates: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `phpmyadmin`.`pma__export_templates`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `pma__favorite`
--
-- Error reading structure for table phpmyadmin.pma__favorite: #1932 - Table &#039;phpmyadmin.pma__favorite&#039; doesn&#039;t exist in engine
-- Error reading data for table phpmyadmin.pma__favorite: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `phpmyadmin`.`pma__favorite`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `pma__history`
--
-- Error reading structure for table phpmyadmin.pma__history: #1932 - Table &#039;phpmyadmin.pma__history&#039; doesn&#039;t exist in engine
-- Error reading data for table phpmyadmin.pma__history: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `phpmyadmin`.`pma__history`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `pma__navigationhiding`
--
-- Error reading structure for table phpmyadmin.pma__navigationhiding: #1932 - Table &#039;phpmyadmin.pma__navigationhiding&#039; doesn&#039;t exist in engine
-- Error reading data for table phpmyadmin.pma__navigationhiding: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `phpmyadmin`.`pma__navigationhiding`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `pma__pdf_pages`
--
-- Error reading structure for table phpmyadmin.pma__pdf_pages: #1932 - Table &#039;phpmyadmin.pma__pdf_pages&#039; doesn&#039;t exist in engine
-- Error reading data for table phpmyadmin.pma__pdf_pages: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `phpmyadmin`.`pma__pdf_pages`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `pma__recent`
--
-- Error reading structure for table phpmyadmin.pma__recent: #1932 - Table &#039;phpmyadmin.pma__recent&#039; doesn&#039;t exist in engine
-- Error reading data for table phpmyadmin.pma__recent: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `phpmyadmin`.`pma__recent`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `pma__relation`
--
-- Error reading structure for table phpmyadmin.pma__relation: #1932 - Table &#039;phpmyadmin.pma__relation&#039; doesn&#039;t exist in engine
-- Error reading data for table phpmyadmin.pma__relation: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `phpmyadmin`.`pma__relation`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `pma__savedsearches`
--
-- Error reading structure for table phpmyadmin.pma__savedsearches: #1932 - Table &#039;phpmyadmin.pma__savedsearches&#039; doesn&#039;t exist in engine
-- Error reading data for table phpmyadmin.pma__savedsearches: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `phpmyadmin`.`pma__savedsearches`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_coords`
--
-- Error reading structure for table phpmyadmin.pma__table_coords: #1932 - Table &#039;phpmyadmin.pma__table_coords&#039; doesn&#039;t exist in engine
-- Error reading data for table phpmyadmin.pma__table_coords: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `phpmyadmin`.`pma__table_coords`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_info`
--
-- Error reading structure for table phpmyadmin.pma__table_info: #1932 - Table &#039;phpmyadmin.pma__table_info&#039; doesn&#039;t exist in engine
-- Error reading data for table phpmyadmin.pma__table_info: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `phpmyadmin`.`pma__table_info`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_uiprefs`
--
-- Error reading structure for table phpmyadmin.pma__table_uiprefs: #1932 - Table &#039;phpmyadmin.pma__table_uiprefs&#039; doesn&#039;t exist in engine
-- Error reading data for table phpmyadmin.pma__table_uiprefs: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `phpmyadmin`.`pma__table_uiprefs`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `pma__tracking`
--
-- Error reading structure for table phpmyadmin.pma__tracking: #1932 - Table &#039;phpmyadmin.pma__tracking&#039; doesn&#039;t exist in engine
-- Error reading data for table phpmyadmin.pma__tracking: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `phpmyadmin`.`pma__tracking`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `pma__userconfig`
--
-- Error reading structure for table phpmyadmin.pma__userconfig: #1932 - Table &#039;phpmyadmin.pma__userconfig&#039; doesn&#039;t exist in engine
-- Error reading data for table phpmyadmin.pma__userconfig: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `phpmyadmin`.`pma__userconfig`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `pma__usergroups`
--
-- Error reading structure for table phpmyadmin.pma__usergroups: #1932 - Table &#039;phpmyadmin.pma__usergroups&#039; doesn&#039;t exist in engine
-- Error reading data for table phpmyadmin.pma__usergroups: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `phpmyadmin`.`pma__usergroups`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `pma__users`
--
-- Error reading structure for table phpmyadmin.pma__users: #1932 - Table &#039;phpmyadmin.pma__users&#039; doesn&#039;t exist in engine
-- Error reading data for table phpmyadmin.pma__users: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `phpmyadmin`.`pma__users`&#039; at line 1
--
-- Database: `specanciens`
--
CREATE DATABASE IF NOT EXISTS `specanciens` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `specanciens`;

-- --------------------------------------------------------

--
-- Table structure for table `contact_messages`
--

CREATE TABLE `contact_messages` (
  `id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contact_messages`
--

INSERT INTO `contact_messages` (`id`, `name`, `email`, `subject`, `message`, `created_at`) VALUES
(7, '', '', '', '', '2025-12-05 13:55:12'),
(8, 'Karipe Neeraj Kumar', 'karipeneerajkumar2@gmail.com', 'help', 'esdrftgkhujkl;', '2025-12-05 13:55:12');

-- --------------------------------------------------------

--
-- Table structure for table `mentorship_registrations`
--

CREATE TABLE `mentorship_registrations` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `graduationYear` varchar(10) NOT NULL,
  `mobile` bigint(20) NOT NULL,
  `whatsapp` bigint(20) NOT NULL,
  `organization` varchar(255) DEFAULT NULL,
  `designation` varchar(255) DEFAULT NULL,
  `primarySkills` varchar(255) DEFAULT NULL,
  `secondarySkills` varchar(255) DEFAULT NULL,
  `about` text DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `mentorship_registrations`
--

INSERT INTO `mentorship_registrations` (`id`, `name`, `graduationYear`, `mobile`, `whatsapp`, `organization`, `designation`, `primarySkills`, `secondarySkills`, `about`, `photo`, `created_at`) VALUES
(4, 'neeraj kumar', '9196', 9246668597, 9246668597, '0', 'ggvjhb,bdtrdu', 'yrdyujgbjlkvjsd', 'trdtyfjhhk', '', NULL, '2025-12-05 09:21:06');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `contact_messages`
--
ALTER TABLE `contact_messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `mentorship_registrations`
--
ALTER TABLE `mentorship_registrations`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `contact_messages`
--
ALTER TABLE `contact_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `mentorship_registrations`
--
ALTER TABLE `mentorship_registrations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
--
-- Database: `specanciens_db`
--
CREATE DATABASE IF NOT EXISTS `specanciens_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `specanciens_db`;

-- --------------------------------------------------------

--
-- Table structure for table `alumni_data`
--

CREATE TABLE `alumni_data` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `roll_number` varchar(50) DEFAULT NULL,
  `passed_out_batch` varchar(20) DEFAULT NULL,
  `department` varchar(100) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `current_organization` varchar(150) DEFAULT NULL,
  `current_designation` varchar(100) DEFAULT NULL,
  `whatsapp_number` varchar(15) DEFAULT NULL,
  `call_number` varchar(15) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `submitted_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `alumni_data`
--

INSERT INTO `alumni_data` (`id`, `name`, `roll_number`, `passed_out_batch`, `department`, `email`, `current_organization`, `current_designation`, `whatsapp_number`, `call_number`, `message`, `submitted_at`) VALUES
(3, 'Karipe Neeraj Kumar', '7428', '2026', 'abc', '22bk1a7428@stpetershyd.com', 'spec', 'chill', '9182286593', '9182286593', 'hi', '2025-10-28 14:14:03');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `alumni_data`
--
ALTER TABLE `alumni_data`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `alumni_data`
--
ALTER TABLE `alumni_data`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
--
-- Database: `test`
--
CREATE DATABASE IF NOT EXISTS `test` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `test`;
--
-- Database: `trooba`
--
CREATE DATABASE IF NOT EXISTS `trooba` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `trooba`;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--
-- Error reading structure for table trooba.auth_group: #1932 - Table &#039;trooba.auth_group&#039; doesn&#039;t exist in engine
-- Error reading data for table trooba.auth_group: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `trooba`.`auth_group`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--
-- Error reading structure for table trooba.auth_group_permissions: #1932 - Table &#039;trooba.auth_group_permissions&#039; doesn&#039;t exist in engine
-- Error reading data for table trooba.auth_group_permissions: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `trooba`.`auth_group_permissions`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--
-- Error reading structure for table trooba.auth_permission: #1932 - Table &#039;trooba.auth_permission&#039; doesn&#039;t exist in engine
-- Error reading data for table trooba.auth_permission: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `trooba`.`auth_permission`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `auth_user`
--
-- Error reading structure for table trooba.auth_user: #1932 - Table &#039;trooba.auth_user&#039; doesn&#039;t exist in engine
-- Error reading data for table trooba.auth_user: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `trooba`.`auth_user`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--
-- Error reading structure for table trooba.auth_user_groups: #1932 - Table &#039;trooba.auth_user_groups&#039; doesn&#039;t exist in engine
-- Error reading data for table trooba.auth_user_groups: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `trooba`.`auth_user_groups`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--
-- Error reading structure for table trooba.auth_user_user_permissions: #1932 - Table &#039;trooba.auth_user_user_permissions&#039; doesn&#039;t exist in engine
-- Error reading data for table trooba.auth_user_user_permissions: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `trooba`.`auth_user_user_permissions`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `customer_customer`
--
-- Error reading structure for table trooba.customer_customer: #1932 - Table &#039;trooba.customer_customer&#039; doesn&#039;t exist in engine
-- Error reading data for table trooba.customer_customer: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `trooba`.`customer_customer`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `customer_event`
--
-- Error reading structure for table trooba.customer_event: #1932 - Table &#039;trooba.customer_event&#039; doesn&#039;t exist in engine
-- Error reading data for table trooba.customer_event: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `trooba`.`customer_event`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `customer_location`
--
-- Error reading structure for table trooba.customer_location: #1932 - Table &#039;trooba.customer_location&#039; doesn&#039;t exist in engine
-- Error reading data for table trooba.customer_location: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `trooba`.`customer_location`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `customer_order`
--
-- Error reading structure for table trooba.customer_order: #1932 - Table &#039;trooba.customer_order&#039; doesn&#039;t exist in engine
-- Error reading data for table trooba.customer_order: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `trooba`.`customer_order`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `customer_orderlineitem`
--
-- Error reading structure for table trooba.customer_orderlineitem: #1932 - Table &#039;trooba.customer_orderlineitem&#039; doesn&#039;t exist in engine
-- Error reading data for table trooba.customer_orderlineitem: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `trooba`.`customer_orderlineitem`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `customer_product`
--
-- Error reading structure for table trooba.customer_product: #1932 - Table &#039;trooba.customer_product&#039; doesn&#039;t exist in engine
-- Error reading data for table trooba.customer_product: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `trooba`.`customer_product`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `customer_productvariant`
--
-- Error reading structure for table trooba.customer_productvariant: #1932 - Table &#039;trooba.customer_productvariant&#039; doesn&#039;t exist in engine
-- Error reading data for table trooba.customer_productvariant: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `trooba`.`customer_productvariant`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `customer_promotion_april`
--
-- Error reading structure for table trooba.customer_promotion_april: #1932 - Table &#039;trooba.customer_promotion_april&#039; doesn&#039;t exist in engine
-- Error reading data for table trooba.customer_promotion_april: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `trooba`.`customer_promotion_april`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `customer_promotion_june`
--
-- Error reading structure for table trooba.customer_promotion_june: #1932 - Table &#039;trooba.customer_promotion_june&#039; doesn&#039;t exist in engine
-- Error reading data for table trooba.customer_promotion_june: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `trooba`.`customer_promotion_june`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `customer_promotion_may`
--
-- Error reading structure for table trooba.customer_promotion_may: #1932 - Table &#039;trooba.customer_promotion_may&#039; doesn&#039;t exist in engine
-- Error reading data for table trooba.customer_promotion_may: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `trooba`.`customer_promotion_may`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `customer_prompt`
--
-- Error reading structure for table trooba.customer_prompt: #1932 - Table &#039;trooba.customer_prompt&#039; doesn&#039;t exist in engine
-- Error reading data for table trooba.customer_prompt: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `trooba`.`customer_prompt`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `customer_salesprediction`
--
-- Error reading structure for table trooba.customer_salesprediction: #1932 - Table &#039;trooba.customer_salesprediction&#039; doesn&#039;t exist in engine
-- Error reading data for table trooba.customer_salesprediction: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `trooba`.`customer_salesprediction`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--
-- Error reading structure for table trooba.django_admin_log: #1932 - Table &#039;trooba.django_admin_log&#039; doesn&#039;t exist in engine
-- Error reading data for table trooba.django_admin_log: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `trooba`.`django_admin_log`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--
-- Error reading structure for table trooba.django_content_type: #1932 - Table &#039;trooba.django_content_type&#039; doesn&#039;t exist in engine
-- Error reading data for table trooba.django_content_type: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `trooba`.`django_content_type`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--
-- Error reading structure for table trooba.django_migrations: #1932 - Table &#039;trooba.django_migrations&#039; doesn&#039;t exist in engine
-- Error reading data for table trooba.django_migrations: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `trooba`.`django_migrations`&#039; at line 1

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--
-- Error reading structure for table trooba.django_session: #1932 - Table &#039;trooba.django_session&#039; doesn&#039;t exist in engine
-- Error reading data for table trooba.django_session: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near &#039;FROM `trooba`.`django_session`&#039; at line 1
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
