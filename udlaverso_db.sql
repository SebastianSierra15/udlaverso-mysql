-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Versión del servidor:         5.5.62 - MySQL Community Server (GPL)
-- SO del servidor:              linux-glibc2.12
-- HeidiSQL Versión:             12.8.0.6908
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Volcando estructura de base de datos para udlaverso_db
CREATE DATABASE IF NOT EXISTS `udlaverso_db` /*!40100 DEFAULT CHARACTER SET latin1 */;
USE `udlaverso_db`;

-- Volcando estructura para tabla udlaverso_db.categoria
CREATE TABLE IF NOT EXISTS `categoria` (
  `id_categoria` int(11) NOT NULL AUTO_INCREMENT,
  `nombre_categoria` varchar(50) NOT NULL,
  PRIMARY KEY (`id_categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=latin1;

-- Volcando datos para la tabla udlaverso_db.categoria: ~4 rows (aproximadamente)
INSERT INTO `categoria` (`id_categoria`, `nombre_categoria`) VALUES
	(1, 'Educación'),
	(2, 'Ciencia'),
	(3, 'Tecnología'),
	(4, 'Eventos');

-- Volcando estructura para tabla udlaverso_db.faq
CREATE TABLE IF NOT EXISTS `faq` (
  `id_faq` int(11) NOT NULL AUTO_INCREMENT,
  `pregunta_faq` varchar(255) NOT NULL,
  `respuesta_faq` varchar(1000) NOT NULL,
  `estado_faq` tinyint(4) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id_faq`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=latin1;

-- Volcando datos para la tabla udlaverso_db.faq: ~6 rows (aproximadamente)
INSERT INTO `faq` (`id_faq`, `pregunta_faq`, `respuesta_faq`, `estado_faq`) VALUES
	(1, '¿Qué es el UdlaVerso?', 'El UdlaVerso es el ecosistema digital de la Universidad de la Amazonia que integra proyectos académicos, científicos y tecnológicos desarrollados por estudiantes y docentes. A través de experiencias interactivas en realidad aumentada, se promueve el aprendizaje inmersivo y la divulgación del conocimiento institucional.', 1),
	(2, '¿Cómo puedo acceder a los proyectos?', 'Puedes acceder desde la sección \'Proyectos\' del portal UdlaVerso. Allí encontrarás una galería interactiva con todas las iniciativas publicadas. Si eres miembro de la Universidad, puedes iniciar sesión con tu cuenta institucional para acceder a contenidos adicionales, recursos descargables y material educativo complementario.', 1),
	(3, '¿Necesito registrarme para usar el portal?', 'No es necesario registrarse para navegar por el contenido público del UdlaVerso. Sin embargo, para dejar comentarios, valorar proyectos, o participar en la creación y gestión de contenidos, sí es necesario crear una cuenta o iniciar sesión con tu usuario institucional.', 1),
	(4, '¿Qué es el visor UA3D?', 'El visor UA3D es una aplicación de escritorio desarrollada por la Facultad de Ingeniería de la Universidad de la Amazonia. Permite explorar en detalle los entornos tridimensionales de los proyectos del UdlaVerso, ofreciendo una experiencia más fluida e inmersiva mediante modelos 3D optimizados y navegación en tiempo real.', 1),
	(5, '¿Dónde puedo descargar el visor?', 'Puedes descargar el visor UA3D directamente desde el portal UdlaVerso. En la página principal y en la sección de \'Proyectos\' encontrarás un botón de descarga que redirige al instalador oficial. Está disponible para sistemas Windows y próximamente para Linux.', 1),
	(6, '¿Quién puede publicar proyectos?', 'Los proyectos pueden ser publicados únicamente por administradores o por autores acreditados de la Universidad de la Amazonia. Cada publicación pasa por un proceso de revisión y aprobación antes de hacerse visible al público, garantizando la calidad académica y tecnológica de los contenidos.', 1);

-- Volcando estructura para tabla udlaverso_db.imagen
CREATE TABLE IF NOT EXISTS `imagen` (
  `id_imagen` int(11) NOT NULL AUTO_INCREMENT,
  `ruta_imagen` varchar(255) NOT NULL,
  `tipo_imagen` text,
  `fk_id_proyecto` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_imagen`),
  KEY `fk_imagen_fk_id_proyecto` (`fk_id_proyecto`),
  CONSTRAINT `fk_imagen_fk_id_proyecto` FOREIGN KEY (`fk_id_proyecto`) REFERENCES `proyecto` (`id_proyecto`)
) ENGINE=InnoDB AUTO_INCREMENT=151 DEFAULT CHARSET=latin1;

-- Volcando datos para la tabla udlaverso_db.imagen: ~150 rows (aproximadamente)
INSERT INTO `imagen` (`id_imagen`, `ruta_imagen`, `tipo_imagen`, `fk_id_proyecto`) VALUES
	(1, '/uploads/proyectos/1/hero_1761632680352_caseta.webp', 'hero', 1),
	(2, '/uploads/proyectos/1/galeria_1_bus.webp', 'galeria', 1),
	(3, '/uploads/proyectos/1/galeria_2_escenario.webp', 'galeria', 1),
	(4, '/uploads/proyectos/1/galeria_3_events.webp', 'galeria', 1),
	(5, '/uploads/proyectos/1/galeria_4_hero.webp', 'galeria', 1),
	(6, '/uploads/proyectos/1/galeria_5_hero-acercade.webp', 'galeria', 1),
	(7, '/uploads/proyectos/1/galeria_6_iot.webp', 'galeria', 1),
	(8, '/uploads/proyectos/1/galeria_7_parque.webp', 'galeria', 1),
	(9, '/uploads/proyectos/1/galeria_8_puente.webp', 'galeria', 1),
	(10, '/uploads/proyectos/1/galeria_9_puente.webp', 'galeria', 1),
	(11, '/uploads/proyectos/1/galeria_10_ua3d.webp', 'galeria', 1),
	(12, '/uploads/proyectos/2/hero_1761632927816_bus.webp', 'hero', 2),
	(13, '/uploads/proyectos/2/galeria_1_escenario.webp', 'galeria', 2),
	(14, '/uploads/proyectos/2/galeria_2_events.webp', 'galeria', 2),
	(15, '/uploads/proyectos/2/galeria_3_hero.webp', 'galeria', 2),
	(16, '/uploads/proyectos/2/galeria_4_hero-acercade.webp', 'galeria', 2),
	(17, '/uploads/proyectos/2/galeria_5_iot.webp', 'galeria', 2),
	(18, '/uploads/proyectos/2/galeria_6_parque.webp', 'galeria', 2),
	(19, '/uploads/proyectos/2/galeria_7_puente.webp', 'galeria', 2),
	(20, '/uploads/proyectos/2/galeria_8_ua3d.webp', 'galeria', 2),
	(21, '/uploads/proyectos/3/hero_1761633397594_escenario.webp', 'hero', 3),
	(22, '/uploads/proyectos/3/galeria_1_bus.webp', 'galeria', 3),
	(23, '/uploads/proyectos/3/galeria_2_caseta.webp', 'galeria', 3),
	(24, '/uploads/proyectos/3/galeria_3_events.webp', 'galeria', 3),
	(25, '/uploads/proyectos/3/galeria_4_hero.webp', 'galeria', 3),
	(26, '/uploads/proyectos/3/galeria_5_hero-acercade.webp', 'galeria', 3),
	(27, '/uploads/proyectos/3/galeria_6_iot.webp', 'galeria', 3),
	(28, '/uploads/proyectos/3/galeria_7_parque.webp', 'galeria', 3),
	(29, '/uploads/proyectos/3/galeria_8_puente.webp', 'galeria', 3),
	(30, '/uploads/proyectos/3/galeria_9_ua3d.webp', 'galeria', 3),
	(31, '/uploads/proyectos/4/hero_1761633579053_events.webp', 'hero', 4),
	(32, '/uploads/proyectos/4/galeria_1_bus.webp', 'galeria', 4),
	(33, '/uploads/proyectos/4/galeria_2_caseta.webp', 'galeria', 4),
	(34, '/uploads/proyectos/4/galeria_3_escenario.webp', 'galeria', 4),
	(35, '/uploads/proyectos/4/galeria_4_hero.webp', 'galeria', 4),
	(36, '/uploads/proyectos/4/galeria_5_hero-acercade.webp', 'galeria', 4),
	(37, '/uploads/proyectos/4/galeria_6_iot.webp', 'galeria', 4),
	(38, '/uploads/proyectos/4/galeria_7_parque.webp', 'galeria', 4),
	(39, '/uploads/proyectos/4/galeria_8_puente.webp', 'galeria', 4),
	(40, '/uploads/proyectos/4/galeria_9_ua3d.webp', 'galeria', 4),
	(41, '/uploads/proyectos/5/hero_1761633741885_hero.webp', 'hero', 5),
	(42, '/uploads/proyectos/5/galeria_1_bus.webp', 'galeria', 5),
	(43, '/uploads/proyectos/5/galeria_2_caseta.webp', 'galeria', 5),
	(44, '/uploads/proyectos/5/galeria_3_escenario.webp', 'galeria', 5),
	(45, '/uploads/proyectos/5/galeria_4_events.webp', 'galeria', 5),
	(46, '/uploads/proyectos/5/galeria_5_hero-acercade.webp', 'galeria', 5),
	(47, '/uploads/proyectos/5/galeria_6_iot.webp', 'galeria', 5),
	(48, '/uploads/proyectos/5/galeria_7_parque.webp', 'galeria', 5),
	(49, '/uploads/proyectos/5/galeria_8_puente.webp', 'galeria', 5),
	(50, '/uploads/proyectos/5/galeria_9_ua3d.webp', 'galeria', 5),
	(51, '/uploads/proyectos/6/hero_1761633911494_hero-acercade.webp', 'hero', 6),
	(52, '/uploads/proyectos/6/galeria_1_bus.webp', 'galeria', 6),
	(53, '/uploads/proyectos/6/galeria_2_caseta.webp', 'galeria', 6),
	(54, '/uploads/proyectos/6/galeria_3_escenario.webp', 'galeria', 6),
	(55, '/uploads/proyectos/6/galeria_4_events.webp', 'galeria', 6),
	(56, '/uploads/proyectos/6/galeria_5_hero.webp', 'galeria', 6),
	(57, '/uploads/proyectos/6/galeria_6_iot.webp', 'galeria', 6),
	(58, '/uploads/proyectos/6/galeria_7_parque.webp', 'galeria', 6),
	(59, '/uploads/proyectos/6/galeria_8_puente.webp', 'galeria', 6),
	(60, '/uploads/proyectos/6/galeria_9_ua3d.webp', 'galeria', 6),
	(61, '/uploads/proyectos/7/hero_1761634060877_iot.webp', 'hero', 7),
	(62, '/uploads/proyectos/7/galeria_1_bus.webp', 'galeria', 7),
	(63, '/uploads/proyectos/7/galeria_2_caseta.webp', 'galeria', 7),
	(64, '/uploads/proyectos/7/galeria_3_escenario.webp', 'galeria', 7),
	(65, '/uploads/proyectos/7/galeria_4_events.webp', 'galeria', 7),
	(66, '/uploads/proyectos/7/galeria_5_hero.webp', 'galeria', 7),
	(67, '/uploads/proyectos/7/galeria_6_hero-acercade.webp', 'galeria', 7),
	(68, '/uploads/proyectos/7/galeria_7_parque.webp', 'galeria', 7),
	(69, '/uploads/proyectos/7/galeria_8_puente.webp', 'galeria', 7),
	(70, '/uploads/proyectos/7/galeria_9_ua3d.webp', 'galeria', 7),
	(71, '/uploads/proyectos/8/hero_1761634221578_parque.webp', 'hero', 8),
	(72, '/uploads/proyectos/8/galeria_1_bus.webp', 'galeria', 8),
	(73, '/uploads/proyectos/8/galeria_2_caseta.webp', 'galeria', 8),
	(74, '/uploads/proyectos/8/galeria_3_escenario.webp', 'galeria', 8),
	(75, '/uploads/proyectos/8/galeria_4_events.webp', 'galeria', 8),
	(76, '/uploads/proyectos/8/galeria_5_hero.webp', 'galeria', 8),
	(77, '/uploads/proyectos/8/galeria_6_hero-acercade.webp', 'galeria', 8),
	(78, '/uploads/proyectos/8/galeria_7_iot.webp', 'galeria', 8),
	(79, '/uploads/proyectos/8/galeria_8_puente.webp', 'galeria', 8),
	(80, '/uploads/proyectos/8/galeria_9_ua3d.webp', 'galeria', 8),
	(81, '/uploads/proyectos/9/hero_1761634524172_puente.webp', 'hero', 9),
	(82, '/uploads/proyectos/9/galeria_1_bus.webp', 'galeria', 9),
	(83, '/uploads/proyectos/9/galeria_2_caseta.webp', 'galeria', 9),
	(84, '/uploads/proyectos/9/galeria_3_escenario.webp', 'galeria', 9),
	(85, '/uploads/proyectos/9/galeria_4_events.webp', 'galeria', 9),
	(86, '/uploads/proyectos/9/galeria_5_hero.webp', 'galeria', 9),
	(87, '/uploads/proyectos/9/galeria_6_hero-acercade.webp', 'galeria', 9),
	(88, '/uploads/proyectos/9/galeria_7_iot.webp', 'galeria', 9),
	(89, '/uploads/proyectos/9/galeria_8_parque.webp', 'galeria', 9),
	(90, '/uploads/proyectos/9/galeria_9_ua3d.webp', 'galeria', 9),
	(91, '/uploads/proyectos/10/hero_1761634711181_ua3d.webp', 'hero', 10),
	(92, '/uploads/proyectos/10/galeria_1_bus.webp', 'galeria', 10),
	(93, '/uploads/proyectos/10/galeria_2_caseta.webp', 'galeria', 10),
	(94, '/uploads/proyectos/10/galeria_3_escenario.webp', 'galeria', 10),
	(95, '/uploads/proyectos/10/galeria_4_events.webp', 'galeria', 10),
	(96, '/uploads/proyectos/10/galeria_5_hero.webp', 'galeria', 10),
	(97, '/uploads/proyectos/10/galeria_6_hero-acercade.webp', 'galeria', 10),
	(98, '/uploads/proyectos/10/galeria_7_iot.webp', 'galeria', 10),
	(99, '/uploads/proyectos/10/galeria_8_parque.webp', 'galeria', 10),
	(100, '/uploads/proyectos/10/galeria_9_puente.webp', 'galeria', 10),
	(101, '/uploads/proyectos/11/hero_1761634962779_bus.webp', 'hero', 11),
	(102, '/uploads/proyectos/11/galeria_1_caseta.webp', 'galeria', 11),
	(103, '/uploads/proyectos/11/galeria_2_escenario.webp', 'galeria', 11),
	(104, '/uploads/proyectos/11/galeria_3_events.webp', 'galeria', 11),
	(105, '/uploads/proyectos/11/galeria_4_hero.webp', 'galeria', 11),
	(106, '/uploads/proyectos/11/galeria_5_hero-acercade.webp', 'galeria', 11),
	(107, '/uploads/proyectos/11/galeria_6_iot.webp', 'galeria', 11),
	(108, '/uploads/proyectos/11/galeria_7_parque.webp', 'galeria', 11),
	(109, '/uploads/proyectos/11/galeria_8_puente.webp', 'galeria', 11),
	(110, '/uploads/proyectos/11/galeria_9_ua3d.webp', 'galeria', 11),
	(111, '/uploads/proyectos/12/hero_1761635216835_caseta.webp', 'hero', 12),
	(112, '/uploads/proyectos/12/galeria_1_bus.webp', 'galeria', 12),
	(113, '/uploads/proyectos/12/galeria_2_escenario.webp', 'galeria', 12),
	(114, '/uploads/proyectos/12/galeria_3_events.webp', 'galeria', 12),
	(115, '/uploads/proyectos/12/galeria_4_hero.webp', 'galeria', 12),
	(116, '/uploads/proyectos/12/galeria_5_hero-acercade.webp', 'galeria', 12),
	(117, '/uploads/proyectos/12/galeria_6_iot.webp', 'galeria', 12),
	(118, '/uploads/proyectos/12/galeria_7_parque.webp', 'galeria', 12),
	(119, '/uploads/proyectos/12/galeria_8_puente.webp', 'galeria', 12),
	(120, '/uploads/proyectos/12/galeria_9_ua3d.webp', 'galeria', 12),
	(121, '/uploads/proyectos/13/hero_1761635419396_escenario.webp', 'hero', 13),
	(122, '/uploads/proyectos/13/galeria_1_bus.webp', 'galeria', 13),
	(123, '/uploads/proyectos/13/galeria_2_caseta.webp', 'galeria', 13),
	(124, '/uploads/proyectos/13/galeria_3_events.webp', 'galeria', 13),
	(125, '/uploads/proyectos/13/galeria_4_hero.webp', 'galeria', 13),
	(126, '/uploads/proyectos/13/galeria_5_hero-acercade.webp', 'galeria', 13),
	(127, '/uploads/proyectos/13/galeria_6_iot.webp', 'galeria', 13),
	(128, '/uploads/proyectos/13/galeria_7_parque.webp', 'galeria', 13),
	(129, '/uploads/proyectos/13/galeria_8_puente.webp', 'galeria', 13),
	(130, '/uploads/proyectos/13/galeria_9_ua3d.webp', 'galeria', 13),
	(131, '/uploads/proyectos/14/hero_1761635608209_events.webp', 'hero', 14),
	(132, '/uploads/proyectos/14/galeria_1_bus.webp', 'galeria', 14),
	(133, '/uploads/proyectos/14/galeria_2_caseta.webp', 'galeria', 14),
	(134, '/uploads/proyectos/14/galeria_3_escenario.webp', 'galeria', 14),
	(135, '/uploads/proyectos/14/galeria_4_hero.webp', 'galeria', 14),
	(136, '/uploads/proyectos/14/galeria_5_hero-acercade.webp', 'galeria', 14),
	(137, '/uploads/proyectos/14/galeria_6_iot.webp', 'galeria', 14),
	(138, '/uploads/proyectos/14/galeria_7_parque.webp', 'galeria', 14),
	(139, '/uploads/proyectos/14/galeria_8_puente.webp', 'galeria', 14),
	(140, '/uploads/proyectos/14/galeria_9_ua3d.webp', 'galeria', 14),
	(141, '/uploads/proyectos/15/hero_1761635799465_hero.webp', 'hero', 15),
	(142, '/uploads/proyectos/15/galeria_1_bus.webp', 'galeria', 15),
	(143, '/uploads/proyectos/15/galeria_2_caseta.webp', 'galeria', 15),
	(144, '/uploads/proyectos/15/galeria_3_escenario.webp', 'galeria', 15),
	(145, '/uploads/proyectos/15/galeria_4_events.webp', 'galeria', 15),
	(146, '/uploads/proyectos/15/galeria_5_hero-acercade.webp', 'galeria', 15),
	(147, '/uploads/proyectos/15/galeria_6_iot.webp', 'galeria', 15),
	(148, '/uploads/proyectos/15/galeria_7_parque.webp', 'galeria', 15),
	(149, '/uploads/proyectos/15/galeria_8_puente.webp', 'galeria', 15),
	(150, '/uploads/proyectos/15/galeria_9_ua3d.webp', 'galeria', 15);

-- Volcando estructura para tabla udlaverso_db.noticia
CREATE TABLE IF NOT EXISTS `noticia` (
  `id_noticia` int(11) NOT NULL AUTO_INCREMENT,
  `titulo_noticia` varchar(255) NOT NULL,
  `contenido_noticia` varchar(1500) NOT NULL,
  `fechapublicacion_noticia` datetime NOT NULL,
  `autor_noticia` varchar(150) DEFAULT NULL,
  `imagen_noticia` varchar(255) DEFAULT NULL,
  `estado_noticia` tinyint(4) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id_noticia`),
  UNIQUE KEY `titulo_noticia` (`titulo_noticia`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1;

-- Volcando datos para la tabla udlaverso_db.noticia: ~10 rows (aproximadamente)
INSERT INTO `noticia` (`id_noticia`, `titulo_noticia`, `contenido_noticia`, `fechapublicacion_noticia`, `autor_noticia`, `imagen_noticia`, `estado_noticia`) VALUES
	(1, 'Avances en el Visor UA3D', 'El equipo de desarrollo del UdlaVerso ha implementado una nueva versión del visor UA3D que mejora la interacción en los entornos virtuales mediante el uso de optimizaciones gráficas avanzadas y soporte extendido para dispositivos de realidad aumentada. Este avance permitirá a los estudiantes explorar escenarios tridimensionales con mayor realismo, integrando datos científicos y modelos educativos que enriquecen la experiencia académica. Además, el visor incluye compatibilidad con proyectos colaborativos, integración de recursos multimedia, y una interfaz más intuitiva pensada para docentes e investigadores que deseen crear y compartir contenido educativo inmersivo.', '2025-10-28 06:09:05', NULL, '/uploads/noticias/1/imagen_1761631746652_bus.webp', 1),
	(2, 'Nuevas Islas de Aprendizaje Interactivo', 'El proyecto de las Islas de Aprendizaje ha dado un paso adelante con la creación de entornos virtuales centrados en la educación ambiental y la biodiversidad amazónica. Estudiantes y docentes de la Facultad de Ingeniería han trabajado en conjunto para construir simulaciones de ecosistemas reales, donde los usuarios pueden interactuar con especies autóctonas y comprender su papel en el equilibrio natural. Cada isla incluye narrativas educativas, desafíos interactivos y módulos informativos que promueven la sostenibilidad, la investigación aplicada y el aprendizaje experiencial.', '2025-10-28 06:10:42', NULL, '/uploads/noticias/2/imagen_1761631842815_caseta.webp', 1),
	(3, 'Reconocimiento Nacional al Proyecto UdlaVerso', 'El Ministerio de Educación Nacional otorgó un reconocimiento al proyecto UdlaVerso por su destacada contribución a la innovación educativa en Colombia. La iniciativa fue destacada por integrar tecnología, pedagogía y creatividad en un ecosistema virtual donde convergen diferentes disciplinas académicas. Este reconocimiento reafirma el compromiso institucional de la Universidad de la Amazonia con la formación integral y el desarrollo tecnológico al servicio de la comunidad educativa nacional.', '2025-10-28 06:11:09', NULL, '/uploads/noticias/3/imagen_1761631869106_escenario.webp', 1),
	(4, 'Experiencias de Realidad Aumentada en Biología', 'Docentes del área de Biología implementaron modelos de realidad aumentada en el laboratorio de ciencias naturales para fortalecer la enseñanza de anatomía animal y vegetal. Los estudiantes pueden interactuar con órganos, tejidos y sistemas completos en tres dimensiones, lo que facilita la comprensión de procesos biológicos complejos. Esta experiencia se ha convertido en un referente regional por su impacto pedagógico y su potencial para ser replicada en otras instituciones educativas de la Amazonia.', '2025-10-28 06:11:37', NULL, '/uploads/noticias/4/imagen_1761631897688_events.webp', 1),
	(5, 'Simulación de Ecosistemas Amazónicos en 3D', 'Un grupo interdisciplinario de estudiantes desarrolló una plataforma que recrea ecosistemas amazónicos mediante modelado tridimensional y simulación climática. Este recurso permite visualizar la interacción entre flora, fauna y factores ambientales, convirtiéndose en una herramienta poderosa para la educación ambiental y la investigación científica. La simulación incluye parámetros ajustables y escenarios interactivos que buscan promover la conciencia ecológica y el respeto por la biodiversidad.', '2025-10-28 06:12:06', NULL, '/uploads/noticias/5/imagen_1761631927007_hero.webp', 1),
	(6, 'Innovación Pedagógica con Realidad Virtual', 'La Universidad de la Amazonia continúa apostando por metodologías activas de aprendizaje mediante la integración de la realidad virtual en sus programas académicos. Los estudiantes pueden explorar simulaciones de laboratorios, entornos urbanos y procesos industriales sin salir del aula, favoreciendo la práctica segura y la adquisición de competencias técnicas. Este enfoque ha sido reconocido por su contribución a la educación inclusiva y la modernización de los procesos pedagógicos.', '2025-10-28 06:12:36', NULL, '/uploads/noticias/6/imagen_1761631956940_hero-acercade.webp', 1),
	(7, 'Nueva Plataforma Colaborativa del UdlaVerso', 'Se lanzó oficialmente la nueva plataforma colaborativa del UdlaVerso, que permite a docentes y estudiantes crear proyectos de manera conjunta, compartir avances, y acceder a recursos educativos de forma centralizada. El sistema incluye herramientas para la gestión de contenidos, comunicación interna, y publicación de proyectos en el portal principal. Con esta innovación, la comunidad universitaria fortalece su red académica y tecnológica, fomentando la co-creación de conocimiento y el aprendizaje en red.', '2025-10-28 06:13:04', NULL, '/uploads/noticias/7/imagen_1761631984778_iot.webp', 1),
	(8, 'Integración del UdlaVerso con la Realidad Extendida', 'El proyecto UdlaVerso amplía sus fronteras al integrar experiencias de realidad extendida que combinan realidad virtual, aumentada y mixta. Esta evolución tecnológica permite crear entornos híbridos donde los usuarios interactúan tanto con objetos digitales como físicos, generando experiencias educativas inmersivas. Gracias a esta integración, los proyectos académicos ahora pueden incorporar simulaciones multisensoriales y narrativas interactivas para diferentes áreas del conocimiento.', '2025-10-28 06:13:30', NULL, '/uploads/noticias/8/imagen_1761632010045_parque.webp', 1),
	(9, 'Capacitación Docente en Tecnologías Inmersivas', 'La Universidad de la Amazonia llevó a cabo un ciclo de capacitación docente sobre el uso de tecnologías inmersivas en el aula. Los participantes exploraron herramientas de creación de contenido 3D, entornos de realidad aumentada y estrategias didácticas para integrar la tecnología en sus clases. Esta formación promueve la innovación educativa y el fortalecimiento de competencias digitales en los docentes de todas las facultades.', '2025-10-28 06:14:09', NULL, '/uploads/noticias/9/imagen_1761632049801_puente.webp', 1),
	(10, 'Exposición Virtual de Proyectos Estudiantiles', 'El UdlaVerso inauguró su primera exposición virtual de proyectos estudiantiles, donde los visitantes pueden recorrer un museo digital con experiencias interactivas creadas por alumnos de Ingeniería de Sistemas, Diseño y Ciencias Ambientales. Cada exposición combina creatividad, tecnología y compromiso ambiental, demostrando el potencial de la educación digital para impulsar la sostenibilidad y la transformación social en la región amazónica.', '2025-10-28 06:14:29', NULL, '/uploads/noticias/10/imagen_1761632069236_ua3d.webp', 1);

-- Volcando estructura para tabla udlaverso_db.permiso
CREATE TABLE IF NOT EXISTS `permiso` (
  `id_permiso` int(11) NOT NULL AUTO_INCREMENT,
  `nombre_permiso` varchar(50) NOT NULL,
  `estado_permiso` tinyint(4) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id_permiso`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=latin1;

-- Volcando datos para la tabla udlaverso_db.permiso: ~14 rows (aproximadamente)
INSERT INTO `permiso` (`id_permiso`, `nombre_permiso`, `estado_permiso`) VALUES
	(1, 'ver_panel_admin', 1),
	(2, 'ver_proyectos', 1),
	(3, 'crear_proyectos', 1),
	(4, 'editar_proyectos', 1),
	(5, 'eliminar_proyectos', 1),
	(6, 'ver_noticias', 1),
	(7, 'crear_noticias', 1),
	(8, 'editar_noticias', 1),
	(9, 'eliminar_noticias', 1),
	(10, 'escribir_reseña', 1),
	(11, 'moderar_reseñas', 1),
	(12, 'gestionar_faq', 1),
	(13, 'gestionar_usuarios', 1),
	(14, 'gestionar_roles', 1);

-- Volcando estructura para tabla udlaverso_db.permisorol
CREATE TABLE IF NOT EXISTS `permisorol` (
  `id_permisorol` int(11) NOT NULL AUTO_INCREMENT,
  `estado_permisorol` tinyint(4) NOT NULL DEFAULT '1',
  `fk_id_permiso` int(11) DEFAULT NULL,
  `fk_id_rol` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_permisorol`),
  KEY `fk_permisorol_fk_id_permiso` (`fk_id_permiso`),
  KEY `fk_permisorol_fk_id_rol` (`fk_id_rol`),
  CONSTRAINT `fk_permisorol_fk_id_permiso` FOREIGN KEY (`fk_id_permiso`) REFERENCES `permiso` (`id_permiso`),
  CONSTRAINT `fk_permisorol_fk_id_rol` FOREIGN KEY (`fk_id_rol`) REFERENCES `rol` (`id_rol`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=latin1;

-- Volcando datos para la tabla udlaverso_db.permisorol: ~14 rows (aproximadamente)
INSERT INTO `permisorol` (`id_permisorol`, `estado_permisorol`, `fk_id_permiso`, `fk_id_rol`) VALUES
	(1, 1, 1, 1),
	(2, 1, 2, 1),
	(3, 1, 3, 1),
	(4, 1, 4, 1),
	(5, 1, 5, 1),
	(6, 1, 6, 1),
	(7, 1, 7, 1),
	(8, 1, 8, 1),
	(9, 1, 9, 1),
	(10, 1, 10, 2),
	(11, 1, 11, 1),
	(12, 1, 12, 1),
	(13, 1, 13, 1),
	(14, 1, 14, 1);

-- Volcando estructura para tabla udlaverso_db.proyecto
CREATE TABLE IF NOT EXISTS `proyecto` (
  `id_proyecto` int(11) NOT NULL AUTO_INCREMENT,
  `nombre_proyecto` varchar(255) NOT NULL,
  `fechacreacion_proyecto` date NOT NULL,
  `descripcioncorta_proyecto` varchar(1000) DEFAULT NULL,
  `descripcionlarga_proyecto` varchar(3500) DEFAULT NULL,
  `objetivo_proyecto` varchar(500) DEFAULT NULL,
  `herramientas_proyecto` varchar(255) DEFAULT NULL,
  `palabrasclave_proyecto` varchar(255) DEFAULT NULL,
  `video_proyecto` varchar(255) DEFAULT NULL,
  `autor_proyecto` varchar(200) DEFAULT NULL,
  `visualizaciones_proyecto` int(11) NOT NULL,
  `estado_proyecto` tinyint(4) NOT NULL DEFAULT '1',
  `fk_id_categoria` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_proyecto`),
  UNIQUE KEY `nombre_proyecto` (`nombre_proyecto`),
  KEY `fk_proyecto_fk_id_categoria` (`fk_id_categoria`),
  CONSTRAINT `fk_proyecto_fk_id_categoria` FOREIGN KEY (`fk_id_categoria`) REFERENCES `categoria` (`id_categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=latin1;

-- Volcando datos para la tabla udlaverso_db.proyecto: ~17 rows (aproximadamente)
INSERT INTO `proyecto` (`id_proyecto`, `nombre_proyecto`, `fechacreacion_proyecto`, `descripcioncorta_proyecto`, `descripcionlarga_proyecto`, `objetivo_proyecto`, `herramientas_proyecto`, `palabrasclave_proyecto`, `video_proyecto`, `autor_proyecto`, `visualizaciones_proyecto`, `estado_proyecto`, `fk_id_categoria`) VALUES
	(1, 'Laboratorio IoT', '2025-10-28', 'Este proyecto propone un laboratorio virtual interactivo que permite simular sensores IoT dentro de un entorno de Realidad Aumentada para prácticas académicas y experimentación tecnológica.', '<div>El Laboratorio IoT con sensores simulados en Realidad Aumentada permite a los estudiantes interactuar con dispositivos virtuales que replican sensores de temperatura, humedad, movimiento y presión en un entorno tridimensional. Esta plataforma está diseñada para el aprendizaje autónomo, la experimentación segura y la comprensión del ecosistema del Internet de las Cosas sin requerir hardware físico. El sistema utiliza modelos 3D interactivos y visualización de datos en tiempo real, ofreciendo prácticas realistas dentro de un entorno de RA inmersivo. Además, el laboratorio incluye módulos de programación de sensores, dashboards analíticos y registro de datos en la nube. La implementación busca democratizar el acceso a la tecnología IoT y facilitar la formación en ingeniería, electrónica y programación avanzada mediante recursos digitales accesibles. El Laboratorio IoT con sensores simulados en Realidad Aumentada permite a los estudiantes interactuar con dispositivos virtuales que replican sensores de temperatura, humedad, movimiento y presión en un entorno tridimensional. Esta plataforma está diseñada para el aprendizaje autónomo, la experimentación segura y la comprensión del ecosistema del Internet de las Cosas sin requerir hardware físico. El sistema utiliza modelos 3D interactivos y visualización de datos en tiempo real, ofreciendo prácticas realistas dentro de un entorno de RA inmersivo. Además, el laboratorio incluye módulos de programación de sensores, dashboards analíticos y registro de datos en la nube. La implementación busca democratizar el acceso a la tecnología IoT y facilitar la formación en ingeniería, electrónica y programación avanzada mediante recursos digitales accesibles. El Laboratorio IoT con sensores simulados en Realidad Aumentada permite a los estudiantes interactuar con dispositivos virtuales que replican sensores de temperatura, humedad, movimiento y presión en un entorno tridimensional. Esta plataforma está diseñada para el aprendizaje autónomo, la experimentación segura y la comprensión del ecosistema del Internet de las Cosas sin requerir hardware físico. El sistema utiliza modelos 3D interactivos y visualización de datos en tiempo real, ofreciendo prácticas realistas dentro de un entorno de RA inmersivo. Además, el laboratorio incluye módulos de programación de sensores, dashboards analíticos y registro de datos en la nube. La implementación busca democratizar el acceso a la tecnología IoT y facilitar la formación en ingeniería,",</div><div><span style="white-space: normal;"><span style="white-space:pre">			</span>"objetivo_proyecto": "Fomentar la formación práctica en el uso, programación y análisis de dispositivos IoT en entornos educativos apoyados con tecnologías de Realidad Aumentada para desarrollar competencias técnicas y digitales.</span></div>', 'Fomentar la formación práctica en el uso, programación y análisis de dispositivos IoT en entornos educativos apoyados con tecnologías de Realidad Aumentada para desarrollar competencias técnicas.', 'Unity, Blender, OpenSim, Node-RED', 'IoT, Realidad Aumentada, Educación, Simulación, Innovación', 'https://www.youtube.com/watch?v=oM9fUlGET-w', 'Laboratorio de Tecnología e Innovación', 523, 1, 3),
	(2, 'Simulador de Ecosistemas Virtuales Educativos', '2025-10-28', 'Proyecto inmersivo que recrea ecosistemas naturales dentro de entornos de Realidad Aumentada y Virtual, permitiendo estudiar procesos ecológicos e interacción de especies.', 'El Simulador de Ecosistemas Virtuales Educativos recrea hábitats naturales con alto nivel de detalle para promover el aprendizaje activo de conceptos biológicos y ecológicos. A través de tecnología de Realidad Aumentada y modelado 3D, los usuarios pueden observar interacciones entre especies, ciclos de vida y procesos ambientales en tiempo real. Este proyecto busca fortalecer el aprendizaje experiencial, combinando datos científicos con visualización interactiva. Incluye módulos de simulación climática, comportamiento animal y restauración de ecosistemas degradados, integrando parámetros de temperatura, humedad y biodiversidad. Además, permite la colaboración entre estudiantes mediante entornos multiusuario, facilitando el trabajo en equipo y la investigación aplicada en biología y conservación. El Simulador de Ecosistemas Virtuales Educativos recrea hábitats naturales con alto nivel de detalle para promover el aprendizaje activo de conceptos biológicos y ecológicos. A través de tecnología de Realidad Aumentada y modelado 3D, los usuarios pueden observar interacciones entre especies, ciclos de vida y procesos ambientales en tiempo real. Este proyecto busca fortalecer el aprendizaje experiencial, combinando datos científicos con visualización interactiva. Incluye módulos de simulación climática, comportamiento animal y restauración de ecosistemas degradados, integrando parámetros de temperatura, humedad y biodiversidad. Además, permite la colaboración entre estudiantes mediante entornos multiusuario, facilitando el trabajo en equipo y la investigación aplicada en biología y conservación. El Simulador de Ecosistemas Virtuales Educativos recrea hábitats naturales con alto nivel de detalle para promover el aprendizaje activo de conceptos biológicos y ecológicos. A través de tecnología de Realidad Aumentada y modelado 3D, los usuarios pueden observar interacciones entre especies, ciclos de vida y procesos ambientales en tiempo real. Este proyecto busca fortalecer el aprendizaje experiencial, combinando datos científicos con visualización interactiva. Incluye módulos de simulación climática, comportamiento animal y restauración de ecosistemas degradados, integrando parámetros de temperatura, humedad y biodiversidad. Además, permite la colaboración entre estudiantes mediante entornos multiusuario, facilitando el trabajo en equipo y la investigación aplicada en biología y conservación.', 'Promover el aprendizaje ecológico y ambiental mediante experiencias inmersivas que combinen ciencia, tecnología y educación en un entorno tridimensional accesible y colaborativo.', 'Unreal Engine, Blender, OpenSim, Python', 'Ecosistemas, Biología, Simulación, RA, Aprendizaje', 'https://www.youtube.com/watch?v=8cKvvmPwgP4&list=RD8cKvvmPwgP4&start_radio=1', 'Facultad de Ciencias Naturales', 246, 1, 2),
	(3, 'Aula Virtual de Realidad Aumentada', '2025-10-28', 'Entorno educativo inmersivo donde los estudiantes pueden interactuar con objetos 3D, simulaciones y experimentos en tiempo real dentro de una plataforma de aprendizaje híbrida.', 'El proyecto Aula Virtual de Realidad Aumentada busca transformar la educación tradicional mediante la integración de tecnologías inmersivas que fomenten la participación activa del estudiante. Su objetivo principal es conectar la teoría con la práctica a través de simulaciones interactivas y objetos tridimensionales manipulables en tiempo real. La plataforma permite crear aulas temáticas, laboratorios virtuales y experiencias científicas que combinan el aprendizaje visual con metodologías activas. Los usuarios pueden acceder desde dispositivos móviles, tabletas o visores de RA, garantizando accesibilidad e inclusión educativa. Además, cuenta con un sistema de análisis de desempeño, módulos de evaluación gamificada y recursos adaptativos que personalizan el aprendizaje. El proyecto Aula Virtual de Realidad Aumentada busca transformar la educación tradicional mediante la integración de tecnologías inmersivas que fomenten la participación activa del estudiante. Su objetivo principal es conectar la teoría con la práctica a través de simulaciones interactivas y objetos tridimensionales manipulables en tiempo real. La plataforma permite crear aulas temáticas, laboratorios virtuales y experiencias científicas que combinan el aprendizaje visual con metodologías activas. Los usuarios pueden acceder desde dispositivos móviles, tabletas o visores de RA, garantizando accesibilidad e inclusión educativa. Además, cuenta con un sistema de análisis de desempeño, módulos de evaluación gamificada y recursos adaptativos que personalizan el aprendizaje. El proyecto Aula Virtual de Realidad Aumentada busca transformar la educación tradicional mediante la integración de tecnologías inmersivas que fomenten la participación activa del estudiante. Su objetivo principal es conectar la teoría con la práctica a través de simulaciones interactivas y objetos tridimensionales manipulables en tiempo real. La plataforma permite crear aulas temáticas, laboratorios virtuales y experiencias científicas que combinan el aprendizaje visual con metodologías activas. Los usuarios pueden acceder desde dispositivos móviles, tabletas o visores de RA, garantizando accesibilidad e inclusión educativa. Además, cuenta con un sistema de análisis de desempeño, módulos de evaluación gamificada y recursos adaptativos que personalizan el aprendizaje. El proyecto Aula Virtual de Realidad Aumentada busca transformar la educación tradicional mediante la integración de tecnologías inmersivas que fomenten la parte educativa.', 'Transformar el proceso de enseñanza-aprendizaje mediante experiencias inmersivas e interactivas que integren tecnología de Realidad Aumentada con metodologías educativas modernas.', 'Unity, ARCore, Vuforia, React', 'Educación, RA, Interactividad, Inclusión, Tecnología', 'https://www.youtube.com/watch?v=teprNzF6J1I&list=RDteprNzF6J1I&start_radio=1', 'Sebastián Sierra', 283, 1, 1),
	(4, 'Plataforma de Innovación Energética en RA', '2025-10-28', 'Simulador de energía renovable en Realidad Aumentada que muestra el funcionamiento de paneles solares, turbinas eólicas y sistemas híbridos en entornos tridimensionales interactivos.', 'La Plataforma de Innovación Energética en Realidad Aumentada es una herramienta educativa diseñada para promover el aprendizaje sobre energías limpias y sostenibilidad. Mediante simulaciones interactivas, los usuarios pueden comprender la generación, almacenamiento y distribución de energía en tiempo real. El sistema reproduce escenarios ecológicos en los que se visualizan flujos de energía, eficiencia de componentes y balances de producción eléctrica. La plataforma incluye módulos de práctica en los que los estudiantes configuran sistemas híbridos y observan resultados de consumo en dashboards dinámicos. Está orientada a universidades, centros técnicos y comunidades interesadas en el desarrollo sustentable. Su uso fomenta la conciencia ambiental y la adopción de tecnologías limpias de una manera visual y comprensible. La Plataforma de Innovación Energética en Realidad Aumentada es una herramienta educativa diseñada para promover el aprendizaje sobre energías limpias y sostenibilidad. Mediante simulaciones interactivas, los usuarios pueden comprender la generación, almacenamiento y distribución de energía en tiempo real. El sistema reproduce escenarios ecológicos en los que se visualizan flujos de energía, eficiencia de componentes y balances de producción eléctrica. La plataforma incluye módulos de práctica en los que los estudiantes configuran sistemas híbridos y observan resultados de consumo en dashboards dinámicos. Está orientada a universidades, centros técnicos y comunidades interesadas en el desarrollo sustentable. Su uso fomenta la conciencia ambiental y la adopción de tecnologías limpias de una manera visual y comprensible. La Plataforma de Innovación Energética en Realidad Aumentada es una herramienta educativa diseñada para promover el aprendizaje sobre energías limpias y sostenibilidad. Mediante simulaciones interactivas, los usuarios pueden comprender la generación, almacenamiento y distribución de energía en tiempo real. El sistema reproduce escenarios ecológicos en los que se visualizan flujos de energía, eficiencia de componentes y balances de producción eléctrica. La plataforma incluye módulos de práctica en los que los estudiantes configuran sistemas híbridos y observan resultados de consumo en dashboards dinámicos. Está orientada a universidades, centros técnicos y comunidades interesadas en el desarrollo sustentable. Su uso fomenta la conciencia ambiental y la adopción de tecnologías limpias de una manera visual y comprensible.', 'Promover la educación ambiental y tecnológica mediante experiencias interactivas en Realidad Aumentada que faciliten la comprensión de las energías renovables y la sostenibilidad energética.', 'Unity, OpenSim, Arduino, Blender', 'Energía, Sostenibilidad, RA, Energías Renovables, Simulación', 'https://www.youtube.com/watch?v=vQbYvjmfbr4&list=RDvQbYvjmfbr4&start_radio=1&pp=ygUPZHJhZ29uIGJhbGwgcmFwoAcB', 'Jhoan Perdomo', 173, 1, 3),
	(5, 'Museo Virtual Interactivo Universitario', '2025-10-28', 'Espacio digital tridimensional que reúne exposiciones académicas, artísticas y científicas, accesibles mediante Realidad Aumentada, con recorridos interactivos y narración multimedia.', 'El Museo Virtual Interactivo Universitario es una propuesta que busca difundir el conocimiento científico, cultural y artístico de la comunidad académica a través de un entorno virtual tridimensional. Los visitantes pueden explorar galerías interactivas, visualizar maquetas en RA y acceder a exposiciones dinámicas desde cualquier dispositivo. Cada exposición combina elementos visuales, sonoros y textuales para ofrecer una experiencia educativa completa. Además, se incluye una sección colaborativa donde los docentes pueden subir proyectos y crear exposiciones temáticas. El sistema está optimizado para su uso en campus universitarios y ferias de innovación. La iniciativa contribuye a preservar la memoria institucional y fomentar el aprendizaje informal mediante tecnología inmersiva y accesible. El Museo Virtual Interactivo Universitario es una propuesta que busca difundir el conocimiento científico, cultural y artístico de la comunidad académica a través de un entorno virtual tridimensional. Los visitantes pueden explorar galerías interactivas, visualizar maquetas en RA y acceder a exposiciones dinámicas desde cualquier dispositivo. Cada exposición combina elementos visuales, sonoros y textuales para ofrecer una experiencia educativa completa. Además, se incluye una sección colaborativa donde los docentes pueden subir proyectos y crear exposiciones temáticas. El sistema está optimizado para su uso en campus universitarios y ferias de innovación. La iniciativa contribuye a preservar la memoria institucional y fomentar el aprendizaje informal mediante tecnología inmersiva y accesible. El Museo Virtual Interactivo Universitario es una propuesta que busca difundir el conocimiento científico, cultural y artístico de la comunidad académica a través de un entorno virtual tridimensional. Los visitantes pueden explorar galerías interactivas, visualizar maquetas en RA y acceder a exposiciones dinámicas desde cualquier dispositivo. Cada exposición combina elementos visuales, sonoros y textuales para ofrecer una experiencia educativa completa. Además, se incluye una sección colaborativa donde los docentes pueden subir proyectos y crear exposiciones temáticas. El sistema está optimizado para su uso en campus universitarios y ferias de innovación. La iniciativa contribuye a preservar la memoria institucional y fomentar el aprendizaje informal mediante tecnología inmersiva y accesible.', 'Fomentar la divulgación científica, artística y cultural de la universidad a través de experiencias interactivas y accesibles mediante tecnología de Realidad Aumentada y entornos tridimensionales.', 'Unity, Blender, React, Firebase', 'Museo, Cultura, Ciencia, RA, Interactividad', 'https://www.youtube.com/watch?v=t-6sW5YMrks&list=RDt-6sW5YMrks&start_radio=1&pp=ygUIb2JzZXNpb26gBwHSBwkJBwoBhyohjO8%3D', 'Departamento de Comunicación y Cultura', 319, 1, 4),
	(6, 'Red Académica de Colaboración Digital', '2025-10-28', 'Plataforma educativa basada en RA y espacios virtuales colaborativos que conectan a estudiantes y docentes en proyectos interdisciplinarios de innovación y aprendizaje.', 'La Red Académica de Colaboración Digital busca fortalecer el trabajo colaborativo entre facultades y universidades mediante una infraestructura digital que combina comunicación, gestión de proyectos y visualización tridimensional. Los usuarios pueden crear grupos de trabajo, compartir recursos en tiempo real y desarrollar prototipos dentro de entornos de Realidad Aumentada. El sistema incluye herramientas de seguimiento de tareas, gestión de documentos y evaluación entre pares. También ofrece módulos de videoconferencia integrados y paneles de análisis de desempeño académico. Su objetivo es consolidar comunidades de aprendizaje interdisciplinarias que impulsen la innovación tecnológica y científica a nivel institucional y regional. La Red Académica de Colaboración Digital busca fortalecer el trabajo colaborativo entre facultades y universidades mediante una infraestructura digital que combina comunicación, gestión de proyectos y visualización tridimensional. Los usuarios pueden crear grupos de trabajo, compartir recursos en tiempo real y desarrollar prototipos dentro de entornos de Realidad Aumentada. El sistema incluye herramientas de seguimiento de tareas, gestión de documentos y evaluación entre pares. También ofrece módulos de videoconferencia integrados y paneles de análisis de desempeño académico. Su objetivo es consolidar comunidades de aprendizaje interdisciplinarias que impulsen la innovación tecnológica y científica a nivel institucional y regional. La Red Académica de Colaboración Digital busca fortalecer el trabajo colaborativo entre facultades y universidades mediante una infraestructura digital que combina comunicación, gestión de proyectos y visualización tridimensional. Los usuarios pueden crear grupos de trabajo, compartir recursos en tiempo real y desarrollar prototipos dentro de entornos de Realidad Aumentada. El sistema incluye herramientas de seguimiento de tareas, gestión de documentos y evaluación entre pares. También ofrece módulos de videoconferencia integrados y paneles de análisis de desempeño académico. Su objetivo es consolidar comunidades de aprendizaje interdisciplinarias que impulsen la innovación tecnológica y científica a nivel institucional y regional. La Red Académica de Colaboración Digital busca fortalecer el trabajo colaborativo entre facultades y universidades mediante una infraestructura digital que combina comunicación, gestión de proyectos y visualización tridimensional.', 'Impulsar la colaboración académica y científica mediante una plataforma digital inmersiva que fomente el trabajo en equipo y la innovación interdisciplinaria en entornos educativos virtuales.', 'React, Node.js, WebRTC, MySQL', 'Colaboración, Educación, Digital, Innovación, Comunicación', 'https://www.youtube.com/watch?v=FEbBEAzqqtg&list=RDFEbBEAzqqtg&start_radio=1&pp=ygUIZXMgZXBpY2-gBwE%3D', 'Edwin Millán', 174, 1, 2),
	(7, 'Simulador de Física Cuántica en RA', '2025-10-28', 'Experimento interactivo en RA que explica fenómenos de física cuántica a través de simulaciones visuales intuitivas.', 'El proyecto Simulador de Física Cuántica en RA explora los fundamentos de la mecánica cuántica con modelos tridimensionales inmersivos, El proyecto Simulador de Física Cuántica en RA explora los fundamentos de la mecánica cuántica con modelos tridimensionales inmersivos, El proyecto Simulador de Física Cuántica en RA explora los fundamentos de la mecánica cuántica con modelos tridimensionales inmersivos, El proyecto Simulador de Física Cuántica en RA explora los fundamentos de la mecánica cuántica con modelos tridimensionales inmersivos, El proyecto Simulador de Física Cuántica en RA explora los fundamentos de la mecánica cuántica con modelos tridimensionales inmersivos, El proyecto Simulador de Física Cuántica en RA explora los fundamentos de la mecánica cuántica con modelos tridimensionales inmersivos, El proyecto Simulador de Física Cuántica en RA explora los fundamentos de la mecánica cuántica con modelos tridimensionales inmersivos, El proyecto Simulador de Física Cuántica en RA explora los fundamentos de la mecánica cuántica con modelos tridimensionales inmersivos, El proyecto Simulador de Física Cuántica en RA explora los fundamentos de la mecánica cuántica con modelos tridimensionales inmersivos, El proyecto Simulador de Física Cuántica en RA explora los fundamentos de la mecánica cuántica con modelos tridimensionales inmersivos, El proyecto Simulador de Física Cuántica en RA explora los fundamentos de la mecánica cuántica con modelos tridimensionales inmersivos, El proyecto Simulador de Física Cuántica en RA explora los fundamentos de la mecánica cuántica con modelos tridimensionales inmersivos, El proyecto Simulador de Física Cuántica en RA explora los fundamentos de la mecánica cuántica con modelos tridimensionales inmersivos, El proyecto Simulador de Física Cuántica en RA explora los fundamentos de la mecánica cuántica con modelos tridimensionales inmersivos, El proyecto Simulador de Física Cuántica en RA explora los fundamentos de la mecánica cuántica con modelos tridimensionales inmersivos, El proyecto Simulador de Física Cuántica en RA explora los fundamentos de la mecánica cuántica con modelos tridimensionales inmersivos, El proyecto Simulador de Física Cuántica en RA explora los fundamentos de la mecánica cuántica con modelos tridimensionales inmersivos, El proyecto Simulador de Física Cuántica en RA explora los fundamentos de la mecánica cuántica con modelos tridimensionales inmersivos, El proyecto Simulador de Física Cuántica en RA explo', 'Facilitar la comprensión de principios cuánticos complejos mediante simulaciones interactivas accesibles.', 'Unity, C#, Blender, WebAR', 'Física, RA, Educación, Ciencia, Interactivo', 'https://www.youtube.com/watch?v=cie7scVUdQE&list=RDcie7scVUdQE&start_radio=1&pp=ygUQY2hhbGEgaGVhZCBjaGFsYaAHAQ%3D%3D', 'Laboratorio de Física Aplicada', 214, 1, 1),
	(8, 'Mapa Interactivo del Patrimonio Cultural', '2025-10-28', 'Plataforma de RA que muestra sitios históricos y culturales con modelos 3D y narraciones multimedia.', 'El Mapa Interactivo del Patrimonio Cultural ofrece recorridos virtuales con RA que promueven la identidad regional y la educación cultural, El Mapa Interactivo del Patrimonio Cultural ofrece recorridos virtuales con RA que promueven la identidad regional y la educación cultural, El Mapa Interactivo del Patrimonio Cultural ofrece recorridos virtuales con RA que promueven la identidad regional y la educación cultural, El Mapa Interactivo del Patrimonio Cultural ofrece recorridos virtuales con RA que promueven la identidad regional y la educación cultural, El Mapa Interactivo del Patrimonio Cultural ofrece recorridos virtuales con RA que promueven la identidad regional y la educación cultural, El Mapa Interactivo del Patrimonio Cultural ofrece recorridos virtuales con RA que promueven la identidad regional y la educación cultural, El Mapa Interactivo del Patrimonio Cultural ofrece recorridos virtuales con RA que promueven la identidad regional y la educación cultural, El Mapa Interactivo del Patrimonio Cultural ofrece recorridos virtuales con RA que promueven la identidad regional y la educación cultural, El Mapa Interactivo del Patrimonio Cultural ofrece recorridos virtuales con RA que promueven la identidad regional y la educación cultural, El Mapa Interactivo del Patrimonio Cultural ofrece recorridos virtuales con RA que promueven la identidad regional y la educación cultural, El Mapa Interactivo del Patrimonio Cultural ofrece recorridos virtuales con RA que promueven la identidad regional y la educación cultural, El Mapa Interactivo del Patrimonio Cultural ofrece recorridos virtuales con RA que promueven la identidad regional y la educación cultural, El Mapa Interactivo del Patrimonio Cultural ofrece recorridos virtuales con RA que promueven la identidad regional y la educación cultural, El Mapa Interactivo del Patrimonio Cultural ofrece recorridos virtuales con RA que promueven la identidad regional y la educación cultural, El Mapa Interactivo del Patrimonio Cultural ofrece recorridos virtuales con RA que promueven la identidad regional y la educación cultural, El Mapa Interactivo del Patrimonio Cultural ofrece recorridos virtuales con RA que promueven la identidad regional y la educación cultural, El Mapa Interactivo del Patrimonio Cultural ofrece recorridos virtuales con RA que promueven la identidad regional y la educación cultural, El Mapa Interactivo del Patrimonio Cultural ofrece recorridos virtuales con RA que promueven la identidad regional y la&nbsp;', 'Preservar el patrimonio cultural mediante experiencias educativas interactivas accesibles en dispositivos móviles.', 'Unreal Engine, React, PostgreSQL', 'Cultura, Historia, Educación, RA, Turismo', 'https://www.youtube.com/watch?v=vcdxMNgHTrc&list=RDvcdxMNgHTrc&start_radio=1&pp=ygUac2VjcmV0byBkZSBhbW9yIGVsIG1hcmlhbmGgBwHSBwkJBwoBhyohjO8%3D', 'Maria Perdomo', 448, 1, 4),
	(9, 'Laboratorio Virtual de Biotecnología', '2025-10-28', 'Entorno simulado que permite realizar experimentos biotecnológicos sin riesgo mediante realidad aumentada.', 'El Laboratorio Virtual de Biotecnología permite prácticas seguras y dinámicas en procesos de genética y microbiología, El Laboratorio Virtual de Biotecnología permite prácticas seguras y dinámicas en procesos de genética y microbiología, El Laboratorio Virtual de Biotecnología permite prácticas seguras y dinámicas en procesos de genética y microbiología, El Laboratorio Virtual de Biotecnología permite prácticas seguras y dinámicas en procesos de genética y microbiología, El Laboratorio Virtual de Biotecnología permite prácticas seguras y dinámicas en procesos de genética y microbiología, El Laboratorio Virtual de Biotecnología permite prácticas seguras y dinámicas en procesos de genética y microbiología, El Laboratorio Virtual de Biotecnología permite prácticas seguras y dinámicas en procesos de genética y microbiología, El Laboratorio Virtual de Biotecnología permite prácticas seguras y dinámicas en procesos de genética y microbiología, El Laboratorio Virtual de Biotecnología permite prácticas seguras y dinámicas en procesos de genética y microbiología, El Laboratorio Virtual de Biotecnología permite prácticas seguras y dinámicas en procesos de genética y microbiología, El Laboratorio Virtual de Biotecnología permite prácticas seguras y dinámicas en procesos de genética y microbiología, El Laboratorio Virtual de Biotecnología permite prácticas seguras y dinámicas en procesos de genética y microbiología, El Laboratorio Virtual de Biotecnología permite prácticas seguras y dinámicas en procesos de genética y microbiología, El Laboratorio Virtual de Biotecnología permite prácticas seguras y dinámicas en procesos de genética y microbiología, El Laboratorio Virtual de Biotecnología permite prácticas seguras y dinámicas en procesos de genética y microbiología, El Laboratorio Virtual de Biotecnología permite prácticas seguras y dinámicas en procesos de genética y microbiología, El Laboratorio Virtual de Biotecnología permite prácticas seguras y dinámicas en procesos de genética y microbiología, El Laboratorio Virtual de Biotecnología permite prácticas seguras y dinámicas en procesos de genética y microbiología, El Laboratorio Virtual de Biotecnología permite prácticas seguras y dinámicas en procesos de genética y microbiología, El Laboratorio Virtual de Biotecnología permite prácticas seguras y dinámicas en procesos de genética y microbiología.', 'Fomentar la enseñanza práctica de biotecnología con simulaciones en entornos controlados de RA.', 'Unity, Python, Firebase, ARCore', 'Biología, RA, Simulación, Educación, Innovación', 'https://www.youtube.com/watch?v=sOnqjkJTMaA&list=RDsOnqjkJTMaA&start_radio=1&pp=ygUIdGhyaWxsZXKgBwE%3D', 'Centro de Investigación Biomolecular', 295, 1, 2),
	(10, 'Explorador Espacial Universitario', '2025-10-28', 'Simulación inmersiva del sistema solar con datos astronómicos reales en RA.', 'El Explorador Espacial Universitario permite recorrer planetas y galaxias en una experiencia educativa tridimensional, El Explorador Espacial Universitario permite recorrer planetas y galaxias en una experiencia educativa tridimensional, El Explorador Espacial Universitario permite recorrer planetas y galaxias en una experiencia educativa tridimensional, El Explorador Espacial Universitario permite recorrer planetas y galaxias en una experiencia educativa tridimensional, El Explorador Espacial Universitario permite recorrer planetas y galaxias en una experiencia educativa tridimensional, El Explorador Espacial Universitario permite recorrer planetas y galaxias en una experiencia educativa tridimensional, El Explorador Espacial Universitario permite recorrer planetas y galaxias en una experiencia educativa tridimensional, El Explorador Espacial Universitario permite recorrer planetas y galaxias en una experiencia educativa tridimensional, El Explorador Espacial Universitario permite recorrer planetas y galaxias en una experiencia educativa tridimensional, El Explorador Espacial Universitario permite recorrer planetas y galaxias en una experiencia educativa tridimensional, El Explorador Espacial Universitario permite recorrer planetas y galaxias en una experiencia educativa tridimensional, El Explorador Espacial Universitario permite recorrer planetas y galaxias en una experiencia educativa tridimensional, El Explorador Espacial Universitario permite recorrer planetas y galaxias en una experiencia educativa tridimensional, El Explorador Espacial Universitario permite recorrer planetas y galaxias en una experiencia educativa tridimensional, El Explorador Espacial Universitario permite recorrer planetas y galaxias en una experiencia educativa tridimensional, El Explorador Espacial Universitario permite recorrer planetas y galaxias en una experiencia educativa tridimensional, El Explorador Espacial Universitario permite recorrer planetas y galaxias en una experiencia educativa tridimensional, El Explorador Espacial Universitario permite recorrer planetas y galaxias en una experiencia educativa tridimensional, El Explorador Espacial Universitario permite recorrer planetas y galaxias en una experiencia educativa tridimensional, El Explorador Espacial Universitario permite recorrer planetas y galaxias en una experiencia educativa tridimensional, El Explorador Espacial Universitario permite recorrer planetas y galaxias en una experiencia educativa tridimensional.', 'Promover la educación científica sobre astronomía mediante experiencias inmersivas interactivas.', 'Three.js, Unity, NASA API, React', 'Astronomía, RA, Ciencia, Espacio, Educación', 'https://www.youtube.com/watch?v=bwEhXZIJads&list=RDbwEhXZIJads&start_radio=1&pp=ygUcbGEgbm9jaGUgbWFzIGxpbmRhIGRlbCBtdW5kb6AHAQ%3D%3D', 'Fernanda Torres', 432, 1, 3),
	(11, 'Campus Virtual Interactivo', '2025-10-28', 'Replica digital del campus universitario con información institucional y actividades interactivas.', '<div>Replica digital del campus universitario con información institucional y actividades interactivas.",</div><div><span style="white-space: normal;"><span style="white-space:pre">			</span>"descripcionlarga_proyecto": "El Campus Virtual Interactivo brinda acceso digital a instalaciones, eventos y servicios universitarios, El Campus Virtual Interactivo brinda acceso digital a instalaciones, eventos y servicios universitarios, El Campus Virtual Interactivo brinda acceso digital a instalaciones, eventos y servicios universitarios, El Campus Virtual Interactivo brinda acceso digital a instalaciones, eventos y servicios universitarios, El Campus Virtual Interactivo brinda acceso digital a instalaciones, eventos y servicios universitarios, El Campus Virtual Interactivo brinda acceso digital a instalaciones, eventos y servicios universitarios, El Campus Virtual Interactivo brinda acceso digital a instalaciones, eventos y servicios universitarios, El Campus Virtual Interactivo brinda acceso digital a instalaciones, eventos y servicios universitarios, El Campus Virtual Interactivo brinda acceso digital a instalaciones, eventos y servicios universitarios, El Campus Virtual Interactivo brinda acceso digital a instalaciones, eventos y servicios universitarios, El Campus Virtual Interactivo brinda acceso digital a instalaciones, eventos y servicios universitarios, El Campus Virtual Interactivo brinda acceso digital a instalaciones, eventos y servicios universitarios, El Campus Virtual Interactivo brinda acceso digital a instalaciones, eventos y servicios universitarios, El Campus Virtual Interactivo brinda acceso digital a instalaciones, eventos y servicios universitarios, El Campus Virtual Interactivo brinda acceso digital a instalaciones, eventos y servicios universitarios, El Campus Virtual Interactivo brinda acceso digital a instalaciones, eventos y servicios universitarios, El Campus Virtual Interactivo brinda acceso digital a instalaciones, eventos y servicios universitarios, El Campus Virtual Interactivo brinda acceso digital a instalaciones, eventos y servicios universitarios, El Campus Virtual Interactivo brinda acceso digital a instalaciones, eventos y servicios universitarios, El Campus Virtual Interactivo brinda acceso digital a instalaciones, eventos y servicios universitarios, El Campus Virtual Interactivo brinda acceso digital a instalaciones, eventos y servicios universitarios, El Campus Virtual Interactivo brinda acceso digital a instalaciones, eventos y servicios universitarios, El Campus Virtual Interactivo brinda acceso digital a instalaciones, eventos y servicios universitarios.</span></div>', 'Digitalizar la experiencia universitaria mediante un entorno tridimensional accesible.', 'Unity, Node.js, WebGL, Blender', 'Universidad, RA, Virtual, Interactivo, Comunidad', 'https://www.youtube.com/watch?v=sHQ9BdvZPco&list=RDsHQ9BdvZPco&start_radio=1&pp=ygUVZGV2dWVsdmVtZSBhIG1pIGNoaWNhoAcB', 'Departamento TIC Universitario', 374, 1, 1),
	(12, 'Simulador de Agricultura Inteligente', '2025-10-28', 'Proyecto que muestra cultivos inteligentes con sensores simulados de humedad, luz y nutrientes en RA.', 'El Simulador de Agricultura Inteligente promueve la educación en agro-tecnología mediante prácticas inmersivas, El Simulador de Agricultura Inteligente promueve la educación en agro-tecnología mediante prácticas inmersivas, El Simulador de Agricultura Inteligente promueve la educación en agro-tecnología mediante prácticas inmersivas, El Simulador de Agricultura Inteligente promueve la educación en agro-tecnología mediante prácticas inmersivas, El Simulador de Agricultura Inteligente promueve la educación en agro-tecnología mediante prácticas inmersivas, El Simulador de Agricultura Inteligente promueve la educación en agro-tecnología mediante prácticas inmersivas, El Simulador de Agricultura Inteligente promueve la educación en agro-tecnología mediante prácticas inmersivas, El Simulador de Agricultura Inteligente promueve la educación en agro-tecnología mediante prácticas inmersivas, El Simulador de Agricultura Inteligente promueve la educación en agro-tecnología mediante prácticas inmersivas, El Simulador de Agricultura Inteligente promueve la educación en agro-tecnología mediante prácticas inmersivas, El Simulador de Agricultura Inteligente promueve la educación en agro-tecnología mediante prácticas inmersivas, El Simulador de Agricultura Inteligente promueve la educación en agro-tecnología mediante prácticas inmersivas, El Simulador de Agricultura Inteligente promueve la educación en agro-tecnología mediante prácticas inmersivas, El Simulador de Agricultura Inteligente promueve la educación en agro-tecnología mediante prácticas inmersivas, El Simulador de Agricultura Inteligente promueve la educación en agro-tecnología mediante prácticas inmersivas, El Simulador de Agricultura Inteligente promueve la educación en agro-tecnología mediante prácticas inmersivas, El Simulador de Agricultura Inteligente promueve la educación en agro-tecnología mediante prácticas inmersivas, El Simulador de Agricultura Inteligente promueve la educación en agro-tecnología mediante prácticas inmersivas, El Simulador de Agricultura Inteligente promueve la educación en agro-tecnología mediante prácticas inmersivas, El Simulador de Agricultura Inteligente promueve la educación en agro-tecnología mediante prácticas inmersivas, El Simulador de Agricultura Inteligente promueve la educación en agro-tecnología mediante prácticas inmersivas, El Simulador de Agricultura Inteligente promueve la educación en agro-tecnología mediante prácticas inmersivas.', 'Desarrollar competencias tecnológicas aplicadas al agro con apoyo de simulaciones interactivas.', 'Unity, IoT, MQTT, Python', 'Agricultura, IoT, Sostenibilidad, RA, Tecnología', 'https://www.youtube.com/watch?v=v9T_MGfzq7I&list=RDv9T_MGfzq7I&start_radio=1&pp=ygUTZGViaSB0aXJhciBtYXMgZm90b6AHAQ%3D%3D', 'Sebastian Sierra', 475, 1, 2),
	(13, 'Laboratorio de Robótica en RA', '2025-10-28', 'Entorno virtual que permite programar y controlar robots simulados en escenarios tridimensionales.', 'El Laboratorio de Robótica en RA facilita la comprensión de la programación de autómatas y sistemas mecatrónicos, El Laboratorio de Robótica en RA facilita la comprensión de la programación de autómatas y sistemas mecatrónicos, El Laboratorio de Robótica en RA facilita la comprensión de la programación de autómatas y sistemas mecatrónicos, El Laboratorio de Robótica en RA facilita la comprensión de la programación de autómatas y sistemas mecatrónicos, El Laboratorio de Robótica en RA facilita la comprensión de la programación de autómatas y sistemas mecatrónicos, El Laboratorio de Robótica en RA facilita la comprensión de la programación de autómatas y sistemas mecatrónicos, El Laboratorio de Robótica en RA facilita la comprensión de la programación de autómatas y sistemas mecatrónicos, El Laboratorio de Robótica en RA facilita la comprensión de la programación de autómatas y sistemas mecatrónicos, El Laboratorio de Robótica en RA facilita la comprensión de la programación de autómatas y sistemas mecatrónicos, El Laboratorio de Robótica en RA facilita la comprensión de la programación de autómatas y sistemas mecatrónicos, El Laboratorio de Robótica en RA facilita la comprensión de la programación de autómatas y sistemas mecatrónicos, El Laboratorio de Robótica en RA facilita la comprensión de la programación de autómatas y sistemas mecatrónicos, El Laboratorio de Robótica en RA facilita la comprensión de la programación de autómatas y sistemas mecatrónicos, El Laboratorio de Robótica en RA facilita la comprensión de la programación de autómatas y sistemas mecatrónicos, El Laboratorio de Robótica en RA facilita la comprensión de la programación de autómatas y sistemas mecatrónicos, El Laboratorio de Robótica en RA facilita la comprensión de la programación de autómatas y sistemas mecatrónicos, El Laboratorio de Robótica en RA facilita la comprensión de la programación de autómatas y sistemas mecatrónicos, El Laboratorio de Robótica en RA facilita la comprensión de la programación de autómatas y sistemas mecatrónicos, El Laboratorio de Robótica en RA facilita la comprensión de la programación de autómatas y sistemas mecatrónicos, El Laboratorio de Robótica en RA facilita la comprensión de la programación de autómatas y sistemas mecatrónicos, El Laboratorio de Robótica en RA facilita la comprensión de la programación de autómatas y sistemas mecatrónicos.', 'Fomentar la formación en robótica mediante simulaciones prácticas y accesibles.', 'Unity, Arduino, Blender, Node-RED', 'Robótica, Educación, Simulación, RA, Ingeniería', 'https://www.youtube.com/watch?v=bwEhXZIJads&list=RDbwEhXZIJads&start_radio=1&pp=ygUcbGEgbm9jaGUgbWFzIGxpbmRhIGRlbCBtdW5kb6AHAQ%3D%3D', 'Jhoan Sierra', 352, 1, 3),
	(14, 'Explorador Marino Virtual', '2025-10-28', 'Aplicación educativa que recrea ecosistemas marinos y especies oceánicas en RA.', 'El Explorador Marino Virtual acerca la biodiversidad marina a las aulas mediante experiencias inmersivas, El Explorador Marino Virtual acerca la biodiversidad marina a las aulas mediante experiencias inmersivas, El Explorador Marino Virtual acerca la biodiversidad marina a las aulas mediante experiencias inmersivas, El Explorador Marino Virtual acerca la biodiversidad marina a las aulas mediante experiencias inmersivas, El Explorador Marino Virtual acerca la biodiversidad marina a las aulas mediante experiencias inmersivas, El Explorador Marino Virtual acerca la biodiversidad marina a las aulas mediante experiencias inmersivas, El Explorador Marino Virtual acerca la biodiversidad marina a las aulas mediante experiencias inmersivas, El Explorador Marino Virtual acerca la biodiversidad marina a las aulas mediante experiencias inmersivas, El Explorador Marino Virtual acerca la biodiversidad marina a las aulas mediante experiencias inmersivas, El Explorador Marino Virtual acerca la biodiversidad marina a las aulas mediante experiencias inmersivas, El Explorador Marino Virtual acerca la biodiversidad marina a las aulas mediante experiencias inmersivas, El Explorador Marino Virtual acerca la biodiversidad marina a las aulas mediante experiencias inmersivas, El Explorador Marino Virtual acerca la biodiversidad marina a las aulas mediante experiencias inmersivas, El Explorador Marino Virtual acerca la biodiversidad marina a las aulas mediante experiencias inmersivas, El Explorador Marino Virtual acerca la biodiversidad marina a las aulas mediante experiencias inmersivas, El Explorador Marino Virtual acerca la biodiversidad marina a las aulas mediante experiencias inmersivas, El Explorador Marino Virtual acerca la biodiversidad marina a las aulas mediante experiencias inmersivas, El Explorador Marino Virtual acerca la biodiversidad marina a las aulas mediante experiencias inmersivas, El Explorador Marino Virtual acerca la biodiversidad marina a las aulas mediante experiencias inmersivas, El Explorador Marino Virtual acerca la biodiversidad marina a las aulas mediante experiencias inmersivas, El Explorador Marino Virtual acerca la biodiversidad marina a las aulas mediante experiencias inmersivas, El Explorador Marino Virtual acerca la biodiversidad marina a las aulas mediante experiencias inmersivas, El Explorador Marino Virtual acerca la biodiversidad marina a las aulas mediante experiencias inmersivas.', 'Promover la conciencia ambiental marina a través de experiencias visuales y científicas interactivas.', 'Unity, WebAR, Blender, React', 'Marino, Educación, RA, Biodiversidad, Ciencia', 'https://www.youtube.com/watch?v=ga5Bo4YdgH4&list=RDga5Bo4YdgH4&start_radio=1&pp=ygUTaGFzdGEgcXVlIHRlIGNvbm9jaaAHAQ%3D%3D', 'Facultad de Ciencias Naturales', 236, 1, 2),
	(15, 'Museo Virtual de la Innovación Amazónica', '2025-10-28', 'Museo 3D interactivo que expone proyectos tecnológicos desarrollados en la Amazonia.', 'El Museo Virtual de la Innovación Amazónica integra arte, tecnología y ciencia en recorridos interactivos tridimensionales, El Museo Virtual de la Innovación Amazónica integra arte, tecnología y ciencia en recorridos interactivos tridimensionales, El Museo Virtual de la Innovación Amazónica integra arte, tecnología y ciencia en recorridos interactivos tridimensionales, El Museo Virtual de la Innovación Amazónica integra arte, tecnología y ciencia en recorridos interactivos tridimensionales, El Museo Virtual de la Innovación Amazónica integra arte, tecnología y ciencia en recorridos interactivos tridimensionales, El Museo Virtual de la Innovación Amazónica integra arte, tecnología y ciencia en recorridos interactivos tridimensionales, El Museo Virtual de la Innovación Amazónica integra arte, tecnología y ciencia en recorridos interactivos tridimensionales, El Museo Virtual de la Innovación Amazónica integra arte, tecnología y ciencia en recorridos interactivos tridimensionales, El Museo Virtual de la Innovación Amazónica integra arte, tecnología y ciencia en recorridos interactivos tridimensionales, El Museo Virtual de la Innovación Amazónica integra arte, tecnología y ciencia en recorridos interactivos tridimensionales, El Museo Virtual de la Innovación Amazónica integra arte, tecnología y ciencia en recorridos interactivos tridimensionales, El Museo Virtual de la Innovación Amazónica integra arte, tecnología y ciencia en recorridos interactivos tridimensionales, El Museo Virtual de la Innovación Amazónica integra arte, tecnología y ciencia en recorridos interactivos tridimensionales, El Museo Virtual de la Innovación Amazónica integra arte, tecnología y ciencia en recorridos interactivos tridimensionales, El Museo Virtual de la Innovación Amazónica integra arte, tecnología y ciencia en recorridos interactivos tridimensionales, El Museo Virtual de la Innovación Amazónica integra arte, tecnología y ciencia en recorridos interactivos tridimensionales, El Museo Virtual de la Innovación Amazónica integra arte, tecnología y ciencia en recorridos interactivos tridimensionales, El Museo Virtual de la Innovación Amazónica integra arte, tecnología y ciencia en recorridos interactivos tridimensionales, El Museo Virtual de la Innovación Amazónica integra arte, tecnología y ciencia en recorridos interactivos tridimensionales, El Museo Virtual de la Innovación Amazónica integra arte, tecnología y ciencia en recorridos interactivos tridimensionales.', 'Difundir la innovación regional mediante una plataforma inmersiva de Realidad Aumentada.', 'Unity, React, Firebase, Three.js', 'Museo, Innovación, Amazonia, RA, Tecnología', 'https://www.youtube.com/watch?v=xntwGDWac4Y&list=RDxntwGDWac4Y&start_radio=1&pp=ygUecmVtaW5pc2NlbmNpYXMganVsaW8gamFyYW1pbGxvoAcB', 'Jhoan Sebastian Sierra Perdomo', 423, 1, 4);

-- Volcando estructura para tabla udlaverso_db.resenia
CREATE TABLE IF NOT EXISTS `resenia` (
  `id_resenia` int(11) NOT NULL AUTO_INCREMENT,
  `fecha_resenia` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `valoracion_resenia` int(11) NOT NULL,
  `comentario_resenia` varchar(1000) NOT NULL,
  `estado_resenia` tinyint(4) NOT NULL DEFAULT '1',
  `fk_id_proyecto` int(11) DEFAULT NULL,
  `fk_id_usuario` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_resenia`),
  KEY `fk_resenia_fk_id_proyecto` (`fk_id_proyecto`),
  KEY `fk_resenia_fk_id_usuario` (`fk_id_usuario`),
  CONSTRAINT `fk_resenia_fk_id_proyecto` FOREIGN KEY (`fk_id_proyecto`) REFERENCES `proyecto` (`id_proyecto`),
  CONSTRAINT `fk_resenia_fk_id_usuario` FOREIGN KEY (`fk_id_usuario`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=latin1;

-- Volcando datos para la tabla udlaverso_db.resenia: ~31 rows (aproximadamente)
INSERT INTO `resenia` (`id_resenia`, `fecha_resenia`, `valoracion_resenia`, `comentario_resenia`, `estado_resenia`, `fk_id_proyecto`, `fk_id_usuario`) VALUES
	(2, '2025-10-22 20:14:31', 4, 'Muy útil para entender sensores IoT, aunque podría ser más fluido.', 1, 1, 4),
	(3, '2025-10-22 20:14:31', 3, 'Interfaz intuitiva, pero algunos módulos tardan en cargar.', 1, 1, 5),
	(4, '2025-10-22 20:14:31', 2, 'No me funcionó correctamente en mi navegador, debe mejorar compatibilidad.', 1, 1, 6),
	(5, '2025-10-22 20:14:31', 5, 'Una experiencia educativa increíble, gran aporte a la enseñanza técnica.', 1, 1, 7),
	(6, '2025-10-22 20:14:31', 5, 'Excelente recurso para aprender ecología de forma inmersiva.', 1, 2, 8),
	(7, '2025-10-22 20:14:31', 4, 'Las simulaciones son buenas, pero podría tener más especies.', 1, 2, 9),
	(8, '2025-10-22 20:14:31', 3, 'Interesante pero algo pesado para mi equipo.', 1, 2, 10),
	(9, '2025-10-22 20:14:31', 5, 'Increíble experiencia visual y educativa, muy recomendable.', 1, 5, 11),
	(10, '2025-10-22 20:14:31', 4, 'La navegación podría ser más fluida, pero en general es excelente.', 1, 5, 12),
	(11, '2025-10-22 20:14:31', 3, 'Difícil de entender sin guía, pero visualmente impresionante.', 1, 7, 9),
	(12, '2025-10-22 20:14:31', 5, 'Asombroso nivel de detalle de los planetas.', 1, 10, 4),
	(13, '2025-10-22 20:14:31', 4, 'Podría incluir más información científica.', 1, 10, 5),
	(14, '2025-10-22 20:14:31', 5, 'Me encantó la experiencia, aunque requiere un buen dispositivo.', 1, 10, 8),
	(15, '2025-10-22 20:14:31', 3, 'Un poco lento, pero cumple su objetivo educativo.', 1, 10, 11),
	(16, '2025-10-22 20:15:09', 5, 'Excelente forma de aprender con objetos 3D, muy innovador.', 1, 3, 6),
	(17, '2025-10-22 20:15:09', 4, 'Podría ser más rápido al cargar las simulaciones.', 1, 3, 8),
	(18, '2025-10-22 20:15:09', 5, 'Muy útil para entender energías renovables.', 1, 4, 9),
	(19, '2025-10-22 20:15:09', 3, 'Las simulaciones son interesantes, aunque algo limitadas.', 1, 4, 10),
	(20, '2025-10-22 20:15:09', 5, 'Facilita la colaboración entre estudiantes, excelente idea.', 1, 6, 3),
	(21, '2025-10-22 20:15:09', 4, 'Buena herramienta, pero la interfaz puede mejorar.', 1, 6, 7),
	(22, '2025-10-22 20:15:09', 5, 'Me encantó recorrer los sitios culturales en RA.', 1, 8, 5),
	(23, '2025-10-22 20:15:09', 3, 'Faltan algunos lugares históricos importantes.', 1, 8, 11),
	(24, '2025-10-22 20:15:09', 5, 'Excelente para mostrar la universidad a distancia.', 1, 11, 4),
	(25, '2025-10-22 20:15:09', 4, 'La navegación a veces se congela, pero es genial.', 1, 11, 12),
	(26, '2025-10-22 20:15:09', 5, 'Innovador enfoque educativo para la agricultura.', 1, 12, 6),
	(27, '2025-10-22 20:15:09', 4, 'Los sensores simulados funcionan muy bien.', 1, 12, 9),
	(28, '2025-10-22 20:15:09', 5, 'Excelente para practicar robótica sin equipos físicos.', 1, 13, 8),
	(29, '2025-10-22 20:15:09', 4, 'Sería bueno añadir más tipos de robots.', 1, 13, 10),
	(30, '2025-10-22 20:15:09', 5, 'Muy bien logrado, refleja la innovación regional.', 1, 15, 7),
	(31, '2025-10-22 20:15:09', 5, 'Experiencia inmersiva y educativa, ¡felicitaciones!', 1, 15, 11),
	(32, '2025-10-31 05:04:18', 2, 'Muy bueno', 1, 1, 3);

-- Volcando estructura para tabla udlaverso_db.rol
CREATE TABLE IF NOT EXISTS `rol` (
  `id_rol` int(11) NOT NULL AUTO_INCREMENT,
  `nombre_rol` varchar(20) NOT NULL,
  `estado_rol` tinyint(4) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id_rol`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;

-- Volcando datos para la tabla udlaverso_db.rol: ~3 rows (aproximadamente)
INSERT INTO `rol` (`id_rol`, `nombre_rol`, `estado_rol`) VALUES
	(1, 'Administrador', 1),
	(2, 'Institucional', 1),
	(3, 'Externo', 1);

-- Volcando estructura para tabla udlaverso_db.usuario
CREATE TABLE IF NOT EXISTS `usuario` (
  `id_usuario` int(11) NOT NULL AUTO_INCREMENT,
  `correo_usuario` varchar(150) NOT NULL,
  `contrasenia_usuario` varchar(100) NOT NULL,
  `nombres_usuario` varchar(150) NOT NULL,
  `apellidos_usuario` varchar(150) NOT NULL,
  `universidad_usuario` varchar(100) NOT NULL,
  `fechacreacion_usuario` datetime NOT NULL,
  `estado_usuario` tinyint(4) NOT NULL DEFAULT '1',
  `fk_id_rol` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `correo_usuario` (`correo_usuario`),
  KEY `fk_usuario_fk_id_rol` (`fk_id_rol`),
  CONSTRAINT `fk_usuario_fk_id_rol` FOREIGN KEY (`fk_id_rol`) REFERENCES `rol` (`id_rol`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=latin1;

-- Volcando datos para la tabla udlaverso_db.usuario: ~12 rows (aproximadamente)
INSERT INTO `usuario` (`id_usuario`, `correo_usuario`, `contrasenia_usuario`, `nombres_usuario`, `apellidos_usuario`, `universidad_usuario`, `fechacreacion_usuario`, `estado_usuario`, `fk_id_rol`) VALUES
	(1, 'jhoa.sierra@udla.edu.co', '$2a$10$qlG2K3wvN6n4Hgsoi3AmhOG3AeNfE/eNOXxQz/AIa96ytyrS2wRJS', 'Sebastian', 'Sierra', 'Universidad de la Amazonia', '2025-10-24 22:44:33', 1, 1),
	(3, 'andrea.rojas@udla.edu.co', '$2a$10$OsBhdyyNvth.OlQTu77Uze3iiNSBy8tiWTcxNVef69zx3ZyaBoSsm', 'Andrea', 'Rojas Pérez', 'Universidad de la Amazonia', '2025-10-22 05:42:40', 1, 2),
	(4, 'camilo.vargas@udla.edu.co', '$2a$10$Bg3pFCcAPh78cl2lQLDVQel.CFsze2pH2wXwUsv0RQuF5ogEmKaDu', 'Camilo', 'Vargas López', 'Universidad de la Amazonia', '2025-10-22 05:44:06', 1, 2),
	(5, 'diana.castillo@udla.edu.co', '$2a$10$4z/426vb8jWgLZi1xaWgieil8pfCCjJRVrK8D04irYCkmifZTXzG2', 'Diana', 'Castillo Mora', 'Universidad de la Amazonia', '2025-10-22 05:44:58', 1, 2),
	(6, 'felipe.martinez@udla.edu.co', '$2a$10$v/rlaOfdXv8UaBYo84h0XeTnRSOnEGSYC5eK3Cgbs2qQoH1BAJgoC', 'Felipe', 'Martínez Ruiz', 'Universidad de la Amazonia', '2025-10-22 05:45:46', 1, 2),
	(7, 'juliana.herrera@udla.edu.co', '$2a$10$y6M6yyHi37pcUDhdgQnI6eJ7LRDM7duhp.EDo6qAZxgMawGqn3HnO', 'Juliana', 'Herrera Gómez', 'Universidad de la Amazonia', '2025-10-22 05:46:32', 1, 2),
	(8, 'sebastian.sierra@udla.edu.co', '$2a$10$3Ruw9tgkr2p9RySvOWNCZ.UdYkEE/L2OsM8WXb/hP71y6QxmKKA7C', 'Sebastián', 'Sierra Torres', 'Universidad de la Amazonia', '2025-10-22 05:48:34', 1, 2),
	(9, 'laura.nieto@udla.edu.co', '$2a$10$ppRxzCMB/SrjDvb2nPY71uk3qAmhu6HA4.c.cVpgOt2FG8bA/KzDu', 'Laura', 'Nieto Salas', 'Universidad de la Amazonia', '2025-10-22 05:50:05', 1, 2),
	(10, 'samuel.avila@gmail.com', '$2a$10$ERSMnOs1qiGt4mHJ1c/Jl.vfQ7oEBpL1mLD8w0SKRy4lJCoS9z8KO', 'Samuel', 'Ávila Prieto', 'Universidad Nacional de Colombia', '2025-10-22 05:51:26', 1, 3),
	(11, 'natalia.mendez@hotmail.com', '$2a$10$VfmXSJg84Z7GMTAeebk8oemPatLG4Z7m5oJyx1MqbHjrll0Wx5UOu', 'Natalia', 'Méndez Ríos', 'Universidad del Tolima', '2025-10-22 05:52:05', 1, 3),
	(12, 'jorge.ramirez@yahoo.com', '$2a$10$fF7JxUi0skZMIIbCZQ0W4uuJDDu7aOEFz8H7HhfmcFTVAQQvVXFdi', 'Jorge', 'Ramírez Peña', 'Universidad de los Andes', '2025-10-22 05:52:53', 1, 3),
	(26, 'sebsirra13@gmail.com', '$2a$10$jDBICAHXs66Y1xQYuMvkkulzljKxtCSv4XpOeojHlKsV4CNM8sfV2', 'Jhoan', 'Sierra', 'udla', '2025-10-25 01:58:34', 1, 3);

-- Volcando estructura para tabla udlaverso_db.verificacioncorreo
CREATE TABLE IF NOT EXISTS `verificacioncorreo` (
  `id_verificacioncorreo` int(11) NOT NULL AUTO_INCREMENT,
  `correo_verificacioncorreo` varchar(255) DEFAULT NULL,
  `codigo_verificacioncorreo` varchar(255) DEFAULT NULL,
  `intentos_verificacioncorreo` int(11) NOT NULL DEFAULT '0',
  `bloqueohasta_verificacioncorreo` timestamp NULL DEFAULT NULL,
  `expiracion_verificacioncorreo` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',
  `fechacreacion_verificacioncorreo` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `verificado_verificacioncorreo` tinyint(1) NOT NULL DEFAULT '0',
  `tipo_verificacioncorreo` varchar(255) DEFAULT NULL,
  `usado_verificacioncorreo` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id_verificacioncorreo`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Volcando datos para la tabla udlaverso_db.verificacioncorreo: ~0 rows (aproximadamente)

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
