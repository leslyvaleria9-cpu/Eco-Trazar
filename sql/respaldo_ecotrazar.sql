-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Versión del servidor:         13.0.2-MariaDB - MariaDB Server
-- SO del servidor:              Win64
-- HeidiSQL Versión:             12.20.0.7320
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Volcando estructura de base de datos para ecotrazarsystem_v2
CREATE DATABASE IF NOT EXISTS `ecotrazarsystem_v2` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_uca1400_ai_ci */;
USE `ecotrazarsystem_v2`;

-- Volcando estructura para tabla ecotrazarsystem_v2.auth_group
CREATE TABLE IF NOT EXISTS `auth_group` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla ecotrazarsystem_v2.auth_group: ~0 rows (aproximadamente)

-- Volcando estructura para tabla ecotrazarsystem_v2.auth_group_permissions
CREATE TABLE IF NOT EXISTS `auth_group_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla ecotrazarsystem_v2.auth_group_permissions: ~0 rows (aproximadamente)

-- Volcando estructura para tabla ecotrazarsystem_v2.auth_permission
CREATE TABLE IF NOT EXISTS `auth_permission` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=53 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla ecotrazarsystem_v2.auth_permission: ~52 rows (aproximadamente)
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
	(25, 'Can add destino final', 7, 'add_destinofinal'),
	(26, 'Can change destino final', 7, 'change_destinofinal'),
	(27, 'Can delete destino final', 7, 'delete_destinofinal'),
	(28, 'Can view destino final', 7, 'view_destinofinal'),
	(29, 'Can add tipo residuo', 8, 'add_tiporesiduo'),
	(30, 'Can change tipo residuo', 8, 'change_tiporesiduo'),
	(31, 'Can delete tipo residuo', 8, 'delete_tiporesiduo'),
	(32, 'Can view tipo residuo', 8, 'view_tiporesiduo'),
	(33, 'Can add vehiculo', 9, 'add_vehiculo'),
	(34, 'Can change vehiculo', 9, 'change_vehiculo'),
	(35, 'Can delete vehiculo', 9, 'delete_vehiculo'),
	(36, 'Can view vehiculo', 9, 'view_vehiculo'),
	(37, 'Can add conductor', 10, 'add_conductor'),
	(38, 'Can change conductor', 10, 'change_conductor'),
	(39, 'Can delete conductor', 10, 'delete_conductor'),
	(40, 'Can view conductor', 10, 'view_conductor'),
	(41, 'Can add empresa cliente', 11, 'add_empresacliente'),
	(42, 'Can change empresa cliente', 11, 'change_empresacliente'),
	(43, 'Can delete empresa cliente', 11, 'delete_empresacliente'),
	(44, 'Can view empresa cliente', 11, 'view_empresacliente'),
	(45, 'Can add retiro', 12, 'add_retiro'),
	(46, 'Can change retiro', 12, 'change_retiro'),
	(47, 'Can delete retiro', 12, 'delete_retiro'),
	(48, 'Can view retiro', 12, 'view_retiro'),
	(49, 'Can add cobro', 13, 'add_cobro'),
	(50, 'Can change cobro', 13, 'change_cobro'),
	(51, 'Can delete cobro', 13, 'delete_cobro'),
	(52, 'Can view cobro', 13, 'view_cobro');

-- Volcando estructura para tabla ecotrazarsystem_v2.auth_user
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
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla ecotrazarsystem_v2.auth_user: ~5 rows (aproximadamente)
INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
	(1, 'pbkdf2_sha256$1000000$eCFSpohtcSrNCAfCftmfUq$u7iolO0xXM6jaqt9WDJ7Br46YqyWJfQkGi48T4lPvSo=', '2026-12-05 02:21:49.155913', 1, 'lesly', '', '', 'lesly@gmail.com', 1, 1, '2026-11-11 01:47:24.317988'),
	(2, 'pbkdf2_sha256$1000000$XcxH6WVuwdqdq021k6VVEB$DA+nK7U2bA9R6hTUYagpdLk9b4/W9ZeTMSVuwTQehaM=', '2026-12-05 02:22:15.885555', 0, 'chofer1', 'Juan', 'Pérez González', 'juan.perez@ecotrazar.cl', 0, 1, '2026-11-13 21:13:15.000000'),
	(3, 'pbkdf2_sha256$1000000$lwwhWqEbcRNO3GBKsqoSvn$fJF87Us3RSYOr3xyop8gYdL7MtL8NG+Q4umAQCI1GtY=', '2026-11-16 00:18:16.940008', 0, 'chofer_carlos', 'Carlos', 'Soto Valenzuela', 'carlos@ecotrazar.cl', 0, 1, '2026-11-15 22:45:38.000000'),
	(4, 'pbkdf2_sha256$1000000$fZsMEDX08BnKNUb1Mk388k$bfoXZUM7KNcKVCM3qULixgBgXHdsNcDmk+ZumRi1oCM=', NULL, 0, 'chofer_rodrigo', 'Rodrigo', 'Morales Pino', 'rodrigo@ecotrazar.cl', 0, 1, '2026-11-15 22:47:33.000000'),
	(5, 'pbkdf2_sha256$1000000$AXgydhKGoPZD4d3hoKVYc1$iAWiRu5qUa+2fDlYiRMMxXEQXzIhxGO9qI61qVGq254=', NULL, 0, 'chofer_manuel', 'Manuel', 'Araya Gutierrez', 'manuel@ecotrazar.cl', 0, 1, '2026-11-15 22:48:44.000000');

-- Volcando estructura para tabla ecotrazarsystem_v2.auth_user_groups
CREATE TABLE IF NOT EXISTS `auth_user_groups` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`),
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla ecotrazarsystem_v2.auth_user_groups: ~0 rows (aproximadamente)

-- Volcando estructura para tabla ecotrazarsystem_v2.auth_user_user_permissions
CREATE TABLE IF NOT EXISTS `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla ecotrazarsystem_v2.auth_user_user_permissions: ~0 rows (aproximadamente)

-- Volcando estructura para tabla ecotrazarsystem_v2.django_admin_log
CREATE TABLE IF NOT EXISTS `django_admin_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) unsigned NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla ecotrazarsystem_v2.django_admin_log: ~39 rows (aproximadamente)
INSERT INTO `django_admin_log` (`id`, `action_time`, `object_id`, `object_repr`, `action_flag`, `change_message`, `content_type_id`, `user_id`) VALUES
	(1, '2026-11-13 21:07:11.091579', '1', 'Envases y embalajes plásticos (PET)', 1, '[{"added": {}}]', 8, 1),
	(2, '2026-11-13 21:07:50.143210', '1', 'Planta reciclados SOREPA (Valorización y reciclaje)', 1, '[{"added": {}}]', 7, 1),
	(3, '2026-11-13 21:08:43.599412', '1', 'GH-JK-12 - Mercedes-Benz Actros (2022)', 1, '[{"added": {}}]', 9, 1),
	(4, '2026-11-13 21:09:45.754088', '1', 'Embotelladora Andina S.A.', 1, '[{"added": {}}]', 11, 1),
	(5, '2026-11-13 21:11:30.453666', '2', 'chofer1', 1, '[{"added": {}}]', 4, 1),
	(6, '2026-11-13 21:13:18.526848', '2', 'chofer1', 2, '[{"changed": {"fields": ["First name", "Last name", "Email address", "Date joined"]}}]', 4, 1),
	(7, '2026-11-13 21:15:01.361229', '1', 'Juan Pérez González', 1, '[{"added": {}}]', 10, 1),
	(8, '2026-11-13 21:21:52.334933', '1', 'Retiro #1 - Embotelladora Andina S.A.', 1, '[{"added": {}}]', 12, 1),
	(9, '2026-11-14 02:58:30.510589', '2', 'Retiro #2 - Embotelladora Andina S.A.', 1, '[{"added": {}}]', 12, 1),
	(10, '2026-11-14 02:58:56.129662', '2', 'Retiro #2 - Embotelladora Andina S.A.', 2, '[{"changed": {"fields": ["Vehiculo"]}}]', 12, 1),
	(11, '2026-11-14 02:59:04.537204', '2', 'Retiro #2 - Embotelladora Andina S.A.', 2, '[{"changed": {"fields": ["Conductor", "Vehiculo"]}}]', 12, 1),
	(12, '2026-11-14 02:59:26.464516', '2', 'Retiro #2 - Embotelladora Andina S.A.', 2, '[{"changed": {"fields": ["Peso kg"]}}]', 12, 1),
	(13, '2026-11-14 03:00:33.751533', '2', 'Retiro #2 - Embotelladora Andina S.A.', 2, '[{"changed": {"fields": ["Foto comprobante pesaje", "Destino"]}}]', 12, 1),
	(14, '2026-11-15 22:39:11.873718', '2', 'Retiro #2 - Embotelladora Andina S.A.', 2, '[]', 12, 1),
	(15, '2026-11-15 22:39:18.812261', '2', 'Retiro #2 - Embotelladora Andina S.A.', 3, '', 12, 1),
	(16, '2026-11-15 22:45:38.831445', '3', 'chofer_carlos', 1, '[{"added": {}}]', 4, 1),
	(17, '2026-11-15 22:46:57.208293', '3', 'chofer_carlos', 2, '[{"changed": {"fields": ["First name", "Last name", "Email address"]}}]', 4, 1),
	(18, '2026-11-15 22:47:33.413279', '4', 'chofer_rodrigo', 1, '[{"added": {}}]', 4, 1),
	(19, '2026-11-15 22:48:05.549494', '4', 'chofer_rodrigo', 2, '[{"changed": {"fields": ["First name", "Last name", "Email address"]}}]', 4, 1),
	(20, '2026-11-15 22:48:44.607359', '5', 'chofer_manuel', 1, '[{"added": {}}]', 4, 1),
	(21, '2026-11-15 22:49:09.717504', '5', 'chofer_manuel', 2, '[{"changed": {"fields": ["First name", "Last name", "Email address"]}}]', 4, 1),
	(22, '2026-11-15 22:51:42.321247', '2', 'Rodrigo Morales Pino', 1, '[{"added": {}}]', 10, 1),
	(23, '2026-11-15 22:53:22.179643', '2', 'Rodrigo Morales Pino', 2, '[{"changed": {"fields": ["Rut"]}}]', 10, 1),
	(24, '2026-11-15 23:02:22.583146', '3', 'Carlos Soto Valenzuela', 1, '[{"added": {}}]', 10, 1),
	(25, '2026-11-15 23:03:30.540399', '4', 'Manuel Araya Gutiérrez', 1, '[{"added": {}}]', 10, 1),
	(26, '2026-11-15 23:03:52.691676', '1', 'Juan Pérez González', 2, '[{"changed": {"fields": ["Licencia"]}}]', 10, 1),
	(27, '2026-11-15 23:06:15.122469', '2', 'LJ-RS-45 - Volvo FL 250 (2022)', 1, '[{"added": {}}]', 9, 1),
	(28, '2026-11-15 23:07:17.352638', '3', 'PX-TR-88 - Scania P320 (2023)', 1, '[{"added": {}}]', 9, 1),
	(29, '2026-11-15 23:07:57.882151', '4', 'RH-VK-22 - Freightliner M2 106 (2020)', 1, '[{"added": {}}]', 9, 1),
	(30, '2026-11-15 23:14:39.536823', '2', 'Impresores & Envases Gráficos del Sur SpA', 1, '[{"added": {}}]', 11, 1),
	(31, '2026-11-15 23:15:27.574747', '3', 'Metalúrgica Industrial Maipú S.A.', 1, '[{"added": {}}]', 11, 1),
	(32, '2026-11-15 23:16:16.560273', '4', 'Distribuidora & Logística Nacional S.A.', 1, '[{"added": {}}]', 11, 1),
	(33, '2026-11-15 23:18:59.911337', '2', 'Impresores & Envases Gráficos del Sur SpA', 3, '', 11, 1),
	(34, '2026-11-15 23:19:36.610460', '5', 'Impresores & Envases Gráficos del Sur SpA', 1, '[{"added": {}}]', 11, 1),
	(35, '2026-11-15 23:20:56.605429', '2', 'Planta Recicladora Greenplast S.A. (Reciclaje mecánico, molienda y peletizado de plásticos (PET y PEAD))', 1, '[{"added": {}}]', 7, 1),
	(36, '2026-11-15 23:21:43.514467', '3', 'Gerdau AZA Reciclajes S.A. (Fundición, desguace y valorización siderúrgica de acero y metales estructurales)', 1, '[{"added": {}}]', 7, 1),
	(37, '2026-11-15 23:22:11.615867', '4', 'Ciclo Plast SpA (Valorización de Polímeros) (Recuperación, lavado y extrusión de polietileno de baja densidad)', 1, '[{"added": {}}]', 7, 1),
	(38, '2026-11-15 23:23:28.660428', '1', 'Cobro retiro #1 -$910350.000000 (Pagado)', 2, '[{"changed": {"fields": ["Estado pago", "Metodo pago", "Fecha pago"]}}]', 13, 1),
	(39, '2026-11-15 23:25:52.589966', '2', 'Papel y Cartón Corrugado', 1, '[{"added": {}}]', 8, 1),
	(40, '2026-11-15 23:26:12.178175', '3', 'Chatarra Metálica Ferrosa y Acero', 1, '[{"added": {}}]', 8, 1),
	(41, '2026-11-15 23:26:35.391374', '4', 'Film Stretch y Polietileno de Baja Densidad (LDPE)', 1, '[{"added": {}}]', 8, 1),
	(42, '2026-11-15 23:28:59.824527', '3', 'Retiro #3 - Impresores & Envases Gráficos del Sur SpA', 1, '[{"added": {}}]', 12, 1),
	(43, '2026-11-15 23:29:32.349902', '4', 'Retiro #4 - Metalúrgica Industrial Maipú S.A.', 1, '[{"added": {}}]', 12, 1),
	(44, '2026-11-15 23:30:38.290388', '5', 'Retiro #5 - Distribuidora & Logística Nacional S.A.', 1, '[{"added": {}}]', 12, 1);

-- Volcando estructura para tabla ecotrazarsystem_v2.django_content_type
CREATE TABLE IF NOT EXISTS `django_content_type` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla ecotrazarsystem_v2.django_content_type: ~13 rows (aproximadamente)
INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
	(1, 'admin', 'logentry'),
	(2, 'auth', 'permission'),
	(3, 'auth', 'group'),
	(4, 'auth', 'user'),
	(5, 'contenttypes', 'contenttype'),
	(6, 'sessions', 'session'),
	(7, 'sistema_residuos', 'destinofinal'),
	(8, 'sistema_residuos', 'tiporesiduo'),
	(9, 'sistema_residuos', 'vehiculo'),
	(10, 'sistema_residuos', 'conductor'),
	(11, 'sistema_residuos', 'empresacliente'),
	(12, 'sistema_residuos', 'retiro'),
	(13, 'sistema_residuos', 'cobro');

-- Volcando estructura para tabla ecotrazarsystem_v2.django_migrations
CREATE TABLE IF NOT EXISTS `django_migrations` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla ecotrazarsystem_v2.django_migrations: ~19 rows (aproximadamente)
INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
	(1, 'contenttypes', '0001_initial', '2026-11-11 01:43:32.616398'),
	(2, 'auth', '0001_initial', '2026-11-11 01:43:33.279149'),
	(3, 'admin', '0001_initial', '2026-11-11 01:43:33.396652'),
	(4, 'admin', '0002_logentry_remove_auto_add', '2026-11-11 01:43:33.408199'),
	(5, 'admin', '0003_logentry_add_action_flag_choices', '2026-11-11 01:43:33.419818'),
	(6, 'contenttypes', '0002_remove_content_type_name', '2026-11-11 01:43:33.511463'),
	(7, 'auth', '0002_alter_permission_name_max_length', '2026-11-11 01:43:33.560777'),
	(8, 'auth', '0003_alter_user_email_max_length', '2026-11-11 01:43:33.596266'),
	(9, 'auth', '0004_alter_user_username_opts', '2026-11-11 01:43:33.610095'),
	(10, 'auth', '0005_alter_user_last_login_null', '2026-11-11 01:43:33.674888'),
	(11, 'auth', '0006_require_contenttypes_0002', '2026-11-11 01:43:33.678885'),
	(12, 'auth', '0007_alter_validators_add_error_messages', '2026-11-11 01:43:33.691922'),
	(13, 'auth', '0008_alter_user_username_max_length', '2026-11-11 01:43:33.736961'),
	(14, 'auth', '0009_alter_user_last_name_max_length', '2026-11-11 01:43:33.775472'),
	(15, 'auth', '0010_alter_group_name_max_length', '2026-11-11 01:43:33.816236'),
	(16, 'auth', '0011_update_proxy_permissions', '2026-11-11 01:43:33.831018'),
	(17, 'auth', '0012_alter_user_first_name_max_length', '2026-11-11 01:43:33.879434'),
	(18, 'sessions', '0001_initial', '2026-11-11 01:43:33.943514'),
	(19, 'sistema_residuos', '0001_initial', '2026-11-11 01:43:34.541129'),
	(20, 'sistema_residuos', '0002_alter_retiro_foto_comprobante_pesaje_and_more', '2026-11-13 21:19:52.670159'),
	(21, 'sistema_residuos', '0003_alter_retiro_conductor_alter_retiro_vehiculo', '2026-11-14 23:40:58.025259'),
	(22, 'sistema_residuos', '0004_alter_conductor_user', '2026-11-15 23:00:11.027141'),
	(23, 'sistema_residuos', '0005_alter_empresacliente_user', '2026-11-15 23:12:11.056483');

-- Volcando estructura para tabla ecotrazarsystem_v2.django_session
CREATE TABLE IF NOT EXISTS `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla ecotrazarsystem_v2.django_session: ~2 rows (aproximadamente)
INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
	('gyhn1xza7fzwap5luld8u96a3y8z8q6l', '.eJxVjDsOwjAQRO_iGlm7WbAxJT1nsNafxQFkS3FSIe5OIqWAbjTvzbyV52Uuful58mNSF4Xq8NsFjs9cN5AeXO9Nx1bnaQx6U_ROu761lF_X3f07KNzLumYOYF0MDgd2A0k0CIhrtDa4YCATndgcc5To8AxkhBKIZEzAAkjq8wXhFzfl:1xQxU7:4dkPnqRR1rXN8I6jQueY_QMig1Emhy-CEKNWKRHVz7k', '2026-11-25 01:50:47.112689'),
	('t9omwuvt3tl7y9wlxfhfnq0rev2z5vof', '.eJxVjDsOwjAQBe_iGln-fyjpOYO1a29wANlSnFSIu0OkFNC-mXkvlmBba9oGLWku7MwUO_1uCPlBbQflDu3Wee5tXWbku8IPOvi1F3peDvfvoMKo3zpnC2CRghVGCyG8F1qjAymcQ0LSqhSctDNRBYsaorQSJqIgTfQRA3t_ANvFN5Q:1xZfPj:5geX14cHUr9rePEMyk-52dAshvLfuf-aXLiliG9PWKw', '2026-12-19 02:22:15.887639');

-- Volcando estructura para tabla ecotrazarsystem_v2.sistema_residuos_cobro
CREATE TABLE IF NOT EXISTS `sistema_residuos_cobro` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `monto_neto` decimal(10,2) NOT NULL,
  `iva` decimal(10,2) NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `estado_pago` varchar(20) NOT NULL,
  `metodo_pago` varchar(50) DEFAULT NULL,
  `fecha_pago` datetime(6) DEFAULT NULL,
  `retiro_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `retiro_id` (`retiro_id`),
  CONSTRAINT `sistema_residuos_cob_retiro_id_956fad92_fk_sistema_r` FOREIGN KEY (`retiro_id`) REFERENCES `sistema_residuos_retiro` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla ecotrazarsystem_v2.sistema_residuos_cobro: ~2 rows (aproximadamente)
INSERT INTO `sistema_residuos_cobro` (`id`, `monto_neto`, `iva`, `total`, `estado_pago`, `metodo_pago`, `fecha_pago`, `retiro_id`) VALUES
	(1, 765000.00, 145350.00, 910350.00, 'Pagado', 'Transferencia bancaria', '2026-11-15 23:23:23.000000', 1),
	(2, 273600.00, 51984.00, 325584.00, 'Pendiente', NULL, NULL, 3);

-- Volcando estructura para tabla ecotrazarsystem_v2.sistema_residuos_conductor
CREATE TABLE IF NOT EXISTS `sistema_residuos_conductor` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `rut` varchar(12) NOT NULL,
  `nombre_completo` varchar(150) NOT NULL,
  `correo` varchar(254) NOT NULL,
  `licencia` varchar(50) NOT NULL,
  `licencia_vencimiento` date NOT NULL,
  `telefono` varchar(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`),
  CONSTRAINT `sistema_residuos_conductor_user_id_68000316_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla ecotrazarsystem_v2.sistema_residuos_conductor: ~4 rows (aproximadamente)
INSERT INTO `sistema_residuos_conductor` (`id`, `rut`, `nombre_completo`, `correo`, `licencia`, `licencia_vencimiento`, `telefono`, `user_id`) VALUES
	(1, '15234567-8', 'Juan Pérez González', 'juan.perez@ecotrazar.cl', 'Clase A4 (Transporte de carga pesada)', '2028-10-20', '+56 9 8765 4321', 2),
	(2, '16.204.887-2', 'Rodrigo Morales Pino', 'rodrigo.morales@ecotrazar.cl', 'Clase A5 (Camiones articulados y alto tonelaje)', '2028-12-05', '+56 9 7120 4491', 4),
	(3, '14.832.109-5', 'Carlos Soto Valenzuela', 'carlos.soto@ecotrazar.cl', 'Clase A4 (Transporte de carga pesada)', '2027-03-19', '+56 9 8451 2230', 3),
	(4, '13.560.412-K', 'Manuel Araya Gutiérrez', 'manuel@ecotrazar.cl', 'Clase A4 (Transporte de carga pesada)', '2028-01-20', '+56 9 9345 8812', 5);

-- Volcando estructura para tabla ecotrazarsystem_v2.sistema_residuos_destinofinal
CREATE TABLE IF NOT EXISTS `sistema_residuos_destinofinal` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(150) NOT NULL,
  `tipo_destino` varchar(100) NOT NULL,
  `direccion` varchar(200) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla ecotrazarsystem_v2.sistema_residuos_destinofinal: ~3 rows (aproximadamente)
INSERT INTO `sistema_residuos_destinofinal` (`id`, `nombre`, `tipo_destino`, `direccion`) VALUES
	(1, 'Planta reciclados SOREPA', 'Valorización y reciclaje', 'Av. Santa Rosa 1234, San Joaquín'),
	(2, 'Planta Recicladora Greenplast S.A.', 'Reciclaje mecánico, molienda y peletizado de plásticos (PET y PEAD)', 'Camino La Vara 0420 San Bernardo'),
	(3, 'Gerdau AZA Reciclajes S.A.', 'Fundición, desguace y valorización siderúrgica de acero y metales estructurales', 'Av. El Montijo 620 Renca'),
	(4, 'Ciclo Plast SpA (Valorización de Polímeros)', 'Recuperación, lavado y extrusión de polietileno de baja densidad', 'Parque Industrial Valle Grande, Los Libertadores 890 Lampa');

-- Volcando estructura para tabla ecotrazarsystem_v2.sistema_residuos_empresacliente
CREATE TABLE IF NOT EXISTS `sistema_residuos_empresacliente` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `rut_empresa` varchar(12) NOT NULL,
  `razon_social` varchar(150) NOT NULL,
  `correo` varchar(254) NOT NULL,
  `direccion` varchar(200) NOT NULL,
  `telefono` varchar(20) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`),
  CONSTRAINT `sistema_residuos_empresacliente_user_id_d9873aa8_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla ecotrazarsystem_v2.sistema_residuos_empresacliente: ~3 rows (aproximadamente)
INSERT INTO `sistema_residuos_empresacliente` (`id`, `rut_empresa`, `razon_social`, `correo`, `direccion`, `telefono`, `user_id`) VALUES
	(1, '76.456.789-0', 'Embotelladora Andina S.A.', 'contacto@andina.cl', 'Av. El Bosque 500, Maipú', '+56 9 1234 5678', 1),
	(3, '96.512.980-3', 'Metalúrgica Industrial Maipú S.A.', 'logistica@metalurgicamaipu.cl', 'Av. Los Pajaritos 4120', '+56 2 2710 3340', NULL),
	(4, '77.230.450-4', 'Distribuidora & Logística Nacional S.A.', 'abastecimiento@logisticanacional.cl', 'Av. Américo Vespucio 1500', '+56 2 2980 4400', NULL),
	(5, '76.845.120-K', 'Impresores & Envases Gráficos del Sur SpA', 'operaciones@graficosdelsur.cl', 'Camino a Melipilla 9820', '+56 2 2840 5500', NULL);

-- Volcando estructura para tabla ecotrazarsystem_v2.sistema_residuos_retiro
CREATE TABLE IF NOT EXISTS `sistema_residuos_retiro` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `peso_kg` decimal(10,2) DEFAULT NULL,
  `fecha_retiro` date NOT NULL,
  `foto_comprobante_pesaje` varchar(100) DEFAULT NULL,
  `estado` varchar(20) NOT NULL,
  `conductor_id` bigint(20) NOT NULL,
  `destino_id` bigint(20) DEFAULT NULL,
  `empresa_id` bigint(20) NOT NULL,
  `tipo_residuo_id` bigint(20) NOT NULL,
  `vehiculo_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sistema_residuos_ret_destino_id_0fcdc638_fk_sistema_r` (`destino_id`),
  KEY `sistema_residuos_ret_empresa_id_d3ee8bf4_fk_sistema_r` (`empresa_id`),
  KEY `sistema_residuos_ret_tipo_residuo_id_04658b74_fk_sistema_r` (`tipo_residuo_id`),
  KEY `sistema_residuos_ret_conductor_id_2580dcb9_fk_sistema_r` (`conductor_id`),
  KEY `sistema_residuos_ret_vehiculo_id_2a95141f_fk_sistema_r` (`vehiculo_id`),
  CONSTRAINT `sistema_residuos_ret_conductor_id_2580dcb9_fk_sistema_r` FOREIGN KEY (`conductor_id`) REFERENCES `sistema_residuos_conductor` (`id`),
  CONSTRAINT `sistema_residuos_ret_destino_id_0fcdc638_fk_sistema_r` FOREIGN KEY (`destino_id`) REFERENCES `sistema_residuos_destinofinal` (`id`),
  CONSTRAINT `sistema_residuos_ret_empresa_id_d3ee8bf4_fk_sistema_r` FOREIGN KEY (`empresa_id`) REFERENCES `sistema_residuos_empresacliente` (`id`),
  CONSTRAINT `sistema_residuos_ret_tipo_residuo_id_04658b74_fk_sistema_r` FOREIGN KEY (`tipo_residuo_id`) REFERENCES `sistema_residuos_tiporesiduo` (`id`),
  CONSTRAINT `sistema_residuos_ret_vehiculo_id_2a95141f_fk_sistema_r` FOREIGN KEY (`vehiculo_id`) REFERENCES `sistema_residuos_vehiculo` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla ecotrazarsystem_v2.sistema_residuos_retiro: ~7 rows (aproximadamente)
INSERT INTO `sistema_residuos_retiro` (`id`, `peso_kg`, `fecha_retiro`, `foto_comprobante_pesaje`, `estado`, `conductor_id`, `destino_id`, `empresa_id`, `tipo_residuo_id`, `vehiculo_id`) VALUES
	(1, 6150.00, '2026-11-13', 'comprobantes/ticket_romana_graficos_TNg344v.png', 'Completado', 1, 1, 1, 1, 1),
	(3, 2880.00, '2026-11-15', 'comprobantes/ticket_romana_graficos.png', 'Completado', 3, 1, 5, 2, 2),
	(4, 0.00, '2026-11-16', '', 'Pendiente', 2, NULL, 3, 3, 4),
	(5, 0.00, '2026-11-16', '', 'Pendiente', 4, NULL, 4, 4, 3),
	(7, 4250.00, '2026-11-13', 'comprobantes/ticket_romana_cliente_kTXLH5e.png', 'Completado', 1, 1, 1, 1, 1),
	(9, 6150.00, '2026-12-10', 'comprobantes/ticket_romana_metalurgica_5ewn4aP.png', 'Completado', 3, 2, 3, 3, 2),
	(10, 3720.00, '2026-12-15', 'comprobantes/ticket_romana_agroindustrial.png', 'Completado', 1, 4, 3, 2, 1);

-- Volcando estructura para tabla ecotrazarsystem_v2.sistema_residuos_tiporesiduo
CREATE TABLE IF NOT EXISTS `sistema_residuos_tiporesiduo` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `codigo_rep` varchar(50) NOT NULL,
  `tarifa_kg` decimal(8,2) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla ecotrazarsystem_v2.sistema_residuos_tiporesiduo: ~3 rows (aproximadamente)
INSERT INTO `sistema_residuos_tiporesiduo` (`id`, `nombre`, `codigo_rep`, `tarifa_kg`) VALUES
	(1, 'Envases y embalajes plásticos (PET)', 'REP-PLA-01', 180.00),
	(2, 'Papel y Cartón Corrugado', 'REP-CART-02', 95.00),
	(3, 'Chatarra Metálica Ferrosa y Acero', 'REP-MET-03', 220.00),
	(4, 'Film Stretch y Polietileno de Baja Densidad (LDPE)', 'REP-FILM-04', 150.00);

-- Volcando estructura para tabla ecotrazarsystem_v2.sistema_residuos_vehiculo
CREATE TABLE IF NOT EXISTS `sistema_residuos_vehiculo` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `patente` varchar(10) NOT NULL,
  `modelo` varchar(100) NOT NULL,
  `capacidad_max_kg` decimal(10,2) NOT NULL,
  `anio_fabricacion` int(10) unsigned NOT NULL CHECK (`anio_fabricacion` >= 0),
  `revision_tecnica_vencimiento` date NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Volcando datos para la tabla ecotrazarsystem_v2.sistema_residuos_vehiculo: ~3 rows (aproximadamente)
INSERT INTO `sistema_residuos_vehiculo` (`id`, `patente`, `modelo`, `capacidad_max_kg`, `anio_fabricacion`, `revision_tecnica_vencimiento`) VALUES
	(1, 'GH-JK-12', 'Mercedes-Benz Actros', 15000.00, 2022, '2027-05-15'),
	(2, 'LJ-RS-45', 'Volvo FL 250', 15000.00, 2022, '2029-12-16'),
	(3, 'PX-TR-88', 'Scania P320', 10000.00, 2023, '2027-11-27'),
	(4, 'RH-VK-22', 'Freightliner M2 106', 8500.00, 2020, '2029-03-20');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
