-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 06-11-2025 a las 20:59:25
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `institucion_promsocial`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias_noticias`
--

CREATE TABLE `categorias_noticias` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `tipo` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `categorias_noticias`
--

INSERT INTO `categorias_noticias` (`id`, `nombre`, `tipo`, `created_at`) VALUES
(1, 'Área/Asignatura', 'Academica', '2025-10-31 15:30:21'),
(2, 'Institucionales', 'Institucional', '2025-10-31 15:30:21');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `comentarios`
--

CREATE TABLE `comentarios` (
  `id` int(11) NOT NULL,
  `noticia_id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `contenido` text NOT NULL,
  `fecha_comentario` timestamp NOT NULL DEFAULT current_timestamp(),
  `estado` enum('Aprobado','Pendiente','Rechazado') DEFAULT 'Aprobado',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `comentarios`
--

INSERT INTO `comentarios` (`id`, `noticia_id`, `usuario_id`, `contenido`, `fecha_comentario`, `estado`, `created_at`, `updated_at`) VALUES
(1, 1, 1, '¡Excelente noticia! Estoy muy emocionado por el nuevo año escolar.', '2025-10-31 15:30:21', 'Aprobado', '2025-10-31 15:30:21', '2025-10-31 15:30:21'),
(2, 1, 1, 'Como padre de familia, agradezco toda la información proporcionada.', '2025-10-31 15:30:21', 'Aprobado', '2025-10-31 15:30:21', '2025-10-31 15:30:21'),
(3, 2, 1, 'Fue una celebración maravillosa, los estudiantes se lo merecían.', '2025-10-31 15:30:21', 'Aprobado', '2025-10-31 15:30:21', '2025-10-31 15:30:21'),
(4, 3, 1, 'La capacitación docente es fundamental para mejorar la calidad educativa.', '2025-10-31 15:30:21', 'Aprobado', '2025-10-31 15:30:21', '2025-10-31 15:30:21');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `informacion`
--

CREATE TABLE `informacion` (
  `id` int(11) NOT NULL,
  `slug` varchar(100) NOT NULL,
  `titulo` varchar(200) NOT NULL,
  `contenido` text NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `informacion`
--

INSERT INTO `informacion` (`id`, `slug`, `titulo`, `contenido`, `updated_at`) VALUES
(1, 'matriculas', 'Matrículas', 'La Institución Educativa Promoción Social de Palermo informa a la comunidad educativa que se encuentran abiertas las matrículas para el año lectivo 2026. Este proceso está dirigido a estudiantes nuevos y antiguos de los diferentes niveles educativos ofrecidos por la institución.\r\n\r\nEl objetivo de la matrícula es garantizar el acceso y la continuidad de los estudiantes dentro del sistema educativo, en un ambiente que promueve la formación integral, los valores y el compromiso social.\r\n\r\nRequisitos generales para la matrícula:\r\n\r\nDocumento de identidad del estudiante (registro civil o tarjeta de identidad, según la edad).\r\n\r\nDocumento de identidad del acudiente (cédula de ciudadanía).\r\n\r\nCertificados de estudio anteriores (boletines o acta de promoción del último grado cursado).\r\n\r\nFotocopia del carné de vacunación (para estudiantes de preescolar y primaria).\r\n\r\nRecibo de servicios públicos reciente (para verificar dirección y zona de residencia).\r\n\r\nFotografías tamaño documento (cantidad según indique la institución).\r\n\r\nFicha de matrícula diligenciada y firmada por el acudiente.\r\n\r\nPaz y salvo de la institución anterior (para estudiantes nuevos).\r\n\r\nEl proceso de matrícula se realiza de manera presencial en las instalaciones del colegio, en los horarios establecidos por la coordinación académica. Se recomienda a los padres de familia realizar el trámite dentro de las fechas estipuladas para asegurar el cupo del estudiante.\r\n\r\nLa institución reafirma su compromiso con la educación de calidad y el bienestar de toda la comunidad educativa de Palermo.', '2025-10-31 15:52:16'),
(2, 'traslados', 'Traslados', 'La Institución Educativa Promoción Social de Palermo informa a la comunidad que el proceso de traslados escolares está disponible para los estudiantes que deseen ingresar provenientes de otras instituciones educativas, ya sea dentro del municipio o de otras regiones.\r\n\r\nEl traslado tiene como propósito facilitar la continuidad educativa de los estudiantes, garantizando su incorporación en un entorno académico que fomenta el aprendizaje, la convivencia y el desarrollo integral.\r\n\r\nRequisitos generales para solicitar traslado:\r\n\r\nCarta de solicitud de traslado dirigida a la rectoría, explicando el motivo del cambio.\r\n\r\nDocumento de identidad del estudiante (registro civil o tarjeta de identidad).\r\n\r\nDocumento de identidad del acudiente (cédula de ciudadanía).\r\n\r\nCertificado de estudio o acta de promoción del último grado cursado.\r\n\r\nPaz y salvo académico y financiero de la institución de origen.\r\n\r\nBoletines del año en curso (si aplica).\r\n\r\nRecibo de servicios públicos reciente (para verificación de residencia).\r\n\r\nFotografías tamaño documento recientes.\r\n\r\nEl proceso de traslado se realiza presencialmente en la secretaría académica de la institución, dentro de las fechas establecidas por el calendario escolar. La admisión del estudiante dependerá de la disponibilidad de cupos en el grado solicitado y del cumplimiento de los requisitos exigidos.\r\n\r\nLa Institución Promoción Social de Palermo reitera su compromiso con una educación inclusiva y de calidad, acogiendo con responsabilidad y respeto a los nuevos integrantes de la comunidad educativa.\r\n', '2025-10-31 15:51:51'),
(3, 'retiros', 'Retiros', 'La Institución Educativa Promoción Social de Palermo informa a los padres de familia y acudientes que el proceso de retiro escolar debe realizarse de manera formal y dentro de los tiempos establecidos por la institución. Este trámite aplica cuando un estudiante se traslada a otra institución educativa o por decisión familiar de suspender sus estudios.\r\n\r\nEl retiro tiene como finalidad actualizar la información institucional y garantizar la correcta entrega de la documentación académica del estudiante.\r\n\r\nRequisitos generales para solicitar retiro:\r\n\r\nCarta de solicitud de retiro firmada por el acudiente, especificando el motivo del retiro y la fecha en que se efectuará.\r\n\r\nDocumento de identidad del estudiante y del acudiente.\r\n\r\nPaz y salvo académico y financiero, expedido por las áreas correspondientes (secretaría, coordinación y tesorería, si aplica).\r\n\r\nDevolución de materiales institucionales (como libros, carné o implementos entregados por la institución).\r\n\r\nFirma del acta de retiro en la secretaría académica.\r\n\r\nUna vez completado el proceso, la institución expedirá el certificado de estudio o acta de retiro, según corresponda, para facilitar la matrícula del estudiante en su nuevo plantel educativo.\r\n\r\nLa Institución Promoción Social de Palermo agradece a las familias por el tiempo compartido y reitera su disposición para ofrecer acompañamiento y orientación durante el proceso de cambio escolar.\r\n', '2025-10-31 15:51:16');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `instalaciones`
--

CREATE TABLE `instalaciones` (
  `id` int(11) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `imagen` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `manuales`
--

CREATE TABLE `manuales` (
  `id` int(11) NOT NULL,
  `titulo` varchar(255) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `archivo` varchar(255) DEFAULT NULL,
  `creado_por` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `manuales`
--

INSERT INTO `manuales` (`id`, `titulo`, `descripcion`, `archivo`, `creado_por`, `created_at`) VALUES
(1, 'Manual de Convivencia 2021', 'Manual de convivencia institucional.', 'manual de convivencia 2021.docx', NULL, '2025-10-31 15:30:21');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `noticias`
--

CREATE TABLE `noticias` (
  `id` int(11) NOT NULL,
  `titulo` varchar(200) NOT NULL,
  `contenido` text NOT NULL,
  `imagen` varchar(255) DEFAULT NULL,
  `fecha_publicacion` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `categoria_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `noticias`
--

INSERT INTO `noticias` (`id`, `titulo`, `contenido`, `imagen`, `fecha_publicacion`, `created_at`, `updated_at`, `categoria_id`) VALUES
(1, 'Bienvenida al Nuevo Año Escolar 2025', 'La Institución Educativa Promoción Social da la bienvenida a todos los estudiantes, padres de familia y docentes al nuevo año escolar 2025. Esperamos que este año esté lleno de aprendizajes, crecimiento y éxitos para toda nuestra comunidad educativa.', 'colegio-1.jpg', '2025-10-31 15:30:21', '2025-10-31 15:30:21', '2025-10-31 15:30:21', NULL),
(2, 'Celebración del Día del Estudiante', 'Con gran entusiasmo celebramos el Día del Estudiante con actividades deportivas, culturales y recreativas. Felicitamos a todos nuestros estudiantes por su dedicación y esfuerzo en su formación académica.', 'I.E.jpeg', '2025-10-31 15:30:21', '2025-10-31 15:30:21', '2025-10-31 15:30:21', NULL),
(3, 'Jornada de Capacitación Docente', 'Nuestros docentes participaron en una jornada de capacitación sobre nuevas metodologías de enseñanza y uso de tecnologías en el aula. Continuamos comprometidos con la excelencia educativa.', 'I.E.2.jpeg', '2025-10-31 15:30:21', '2025-10-31 15:30:21', '2025-10-31 15:30:21', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `personal`
--

CREATE TABLE `personal` (
  `id` int(11) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `educacion` varchar(255) DEFAULT NULL,
  `edad` int(11) DEFAULT NULL,
  `telefono` varchar(50) DEFAULT NULL,
  `horario` varchar(100) DEFAULT NULL,
  `sede_id` int(11) DEFAULT NULL,
  `rol` enum('Profesor','Tecnico','Instructor') DEFAULT 'Profesor',
  `foto` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `personal`
--

INSERT INTO `personal` (`id`, `nombre`, `educacion`, `edad`, `telefono`, `horario`, `sede_id`, `rol`, `foto`, `created_at`) VALUES
(1, 'WILTON ESTEBAN ROJAS', 'Licenciado en artes plásticas', 47, '', '', 1, 'Profesor', '6904dc3ea4909.jpg', '2025-10-31 15:56:46'),
(3, 'CAROLINA FERNANDEZ GONZALES', 'maestria en matematicas', 0, '3202807119', '', 1, 'Profesor', '6904dd0417791.jpg', '2025-10-31 16:00:04'),
(4, 'ADRIANA MARIA VERGEL', 'Docente de ciencias naturales y educación ambiental', 0, '3202348240', '', 1, 'Profesor', '6904dd4611a8a.jpg', '2025-10-31 16:01:10'),
(5, 'MARIA EULALIA MANRIQUE', 'Licenciada', 0, '', '', 1, 'Profesor', '6904dedc2da67.jpg', '2025-10-31 16:03:32'),
(6, 'DORA LILIA PEREZ', 'Licenciada de educación física', 0, '', '', 1, 'Profesor', '6904de087bc85.jpg', '2025-10-31 16:04:24'),
(7, 'SANDRA MILENA OSORIO', 'Licenciada en lengua castellana', 0, '3053579495', '', 1, 'Profesor', '6904de47e9139.png', '2025-10-31 16:05:27'),
(8, 'NURY BONILLA VARGAS', '', 0, '', '', 1, 'Profesor', '6904deebac65a.jpg', '2025-10-31 16:06:08');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sedes`
--

CREATE TABLE `sedes` (
  `id` int(11) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `direccion` varchar(255) DEFAULT NULL,
  `telefono` varchar(50) DEFAULT NULL,
  `descripcion` text DEFAULT NULL,
  `imagen` varchar(255) DEFAULT NULL,
  `tipo` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sedes`
--

INSERT INTO `sedes` (`id`, `nombre`, `direccion`, `telefono`, `descripcion`, `imagen`, `tipo`, `created_at`) VALUES
(1, 'Sede Principal', 'Carrera 6 # 11-24', '8784021 o 3162390089', 'La Institución Educativa Promoción Social de Palermo es un centro académico comprometido con la formación integral de los niños, niñas y jóvenes del municipio de Palermo, Huila. Su labor educativa se basa en principios de respeto, responsabilidad, inclusión y excelencia, buscando fortalecer tanto las competencias académicas como los valores humanos de su comunidad estudiantil.\r\n\r\nLa institución ofrece una educación de calidad en los niveles de preescolar, básica y media, orientada al desarrollo del pensamiento crítico, la creatividad y la convivencia pacífica. A través de sus distintas sedes rurales y urbanas, promueve el acceso equitativo a la educación, garantizando oportunidades de aprendizaje para todos los estudiantes.\r\n\r\nAdemás, la Promoción Social fomenta el sentido de pertenencia y la participación activa de la comunidad educativa en proyectos sociales, culturales y ambientales. Su compromiso con la formación ciudadana y el desarrollo sostenible la posiciona como una institución líder en el fortalecimiento del tejido social y educativo de Palermo, Huila.', 'I.E.jpeg', 'Principal', '2025-10-31 15:30:21'),
(2, 'Sede Eduardo Santos', 'KR 10 CL 12 ESQUINA', '', 'La Sede Eduardo Santos pertenece a la Institución Educativa Promoción Social de Palermo y está ubicada en el municipio de Palermo, Huila. Esta sede ofrece educación en los niveles de preescolar y básica primaria, atendiendo a niños y niñas del sector con un enfoque formativo integral que promueve el respeto, la responsabilidad y el compromiso con la comunidad.\r\n\r\nEl equipo docente de la sede trabaja con dedicación para garantizar una educación de calidad, implementando estrategias pedagógicas que fortalecen las competencias académicas y los valores ciudadanos. A través de proyectos institucionales, se fomenta el amor por la lectura, el cuidado del medio ambiente y la convivencia escolar, contribuyendo al desarrollo personal y social de los estudiantes.', 'sede_EduardoS.jpeg', 'Sede Urbana', '2025-10-31 15:30:21'),
(3, 'Sede Benjamin Perez', 'KR 3 # 10-02', '', 'La Sede Benjamín Pérez pertenece a la Institución Educativa Promoción Social de Palermo y está ubicada en el municipio de Palermo, Huila. Ofrece los niveles de preescolar y básica primaria, brindando a los niños del sector rural una educación de calidad basada en valores, respeto y trabajo comunitario.\r\n\r\nEsta sede se caracteriza por su ambiente acogedor y su compromiso con el desarrollo integral de los estudiantes. A través de proyectos pedagógicos, promueve el cuidado del medio ambiente, la convivencia escolar y el amor por el aprendizaje, formando niños responsables y comprometidos con su comunidad.', 'sede_BenjaminP.jpg', 'Sede Urbana', '2025-10-31 15:30:21'),
(4, 'Sede Camilo Torres', 'Calle 6a. Carrera 7a. Esquina B. El Altico', '', 'La Sede Camilo Torres hace parte de la Institución Educativa Promoción Social de Palermo y se encuentra ubicada en el municipio de Palermo, Huila. Esta sede atiende a estudiantes de los niveles de preescolar y básica primaria, brindando una educación inclusiva, equitativa y de calidad a los niños y niñas del sector. Su labor educativa busca fortalecer los valores humanos, el respeto y la responsabilidad como pilares fundamentales de la formación integral.\r\n\r\nEl equipo docente de la sede se caracteriza por su compromiso, dedicación y vocación de servicio. A través de metodologías activas y proyectos pedagógicos, promueven el aprendizaje significativo, el trabajo en equipo y la participación de toda la comunidad educativa. Además, se impulsan actividades culturales, deportivas y ambientales que fomentan el sentido de pertenencia y la convivencia pacífica.', 'sede_CamiloT.jpeg', 'Sede Urbana', '2025-10-31 15:30:21'),
(5, 'Sede Mi Pequeño Mundo', 'CL 36 # 8-10', '', 'La Sede Mi Pequeño Mundo pertenece a la Institución Educativa Promoción Social de Palermo y se encuentra ubicada en el municipio de Palermo, Huila. Esta sede ofrece educación en los niveles de preescolar y básica primaria, brindando un ambiente cálido, seguro y estimulante para los niños y niñas del sector, donde se promueve el aprendizaje a través del juego, la exploración y la creatividad.\r\n\r\nEl equipo docente de la sede se distingue por su compromiso con la educación integral de los estudiantes, enfocándose en fortalecer tanto los conocimientos académicos como los valores humanos. A través de actividades lúdicas y proyectos pedagógicos, se fomenta la convivencia, el respeto, la responsabilidad y el trabajo en equipo, contribuyendo al desarrollo personal y social de cada niño.', 'sede_MPequeñoM.jpeg', 'Sede Urbana', '2025-10-31 15:30:21'),
(6, 'Sede Farfán', 'Vereda Farfan', '', 'La Sede Farfán hace parte de la Institución Educativa Promoción Social de Palermo y está ubicada en la zona rural del municipio de Palermo, Huila. Esta sede brinda educación en los niveles de preescolar y básica primaria, ofreciendo a los niños y niñas del sector un espacio de aprendizaje integral, inclusivo y adaptado a las necesidades del contexto rural.\r\n\r\nEl equipo docente de la sede se caracteriza por su compromiso con la formación académica y en valores, promoviendo el respeto, la solidaridad y la responsabilidad. Mediante metodologías participativas y proyectos pedagógicos, se fortalecen las competencias comunicativas, científicas y ciudadanas, fomentando el trabajo en equipo y la curiosidad por aprender.', 'sede_Farfan.jpg', 'Sede Rural', '2025-10-31 15:30:21'),
(7, 'Sede Resguardo Indígena Páez Bache', 'Zona rural - Resguardo Indígena', '315 4355664', 'La Sede Resguardo Indígena Páez Bache pertenece a la Institución Educativa Promoción Social de Palermo y está ubicada en el territorio del resguardo indígena Páez, en el municipio de Palermo, Huila. Esta sede ofrece educación en los niveles de preescolar y básica primaria, atendiendo a niños y niñas de la comunidad indígena, con un enfoque que valora y respeta su identidad cultural, sus costumbres y su lengua ancestral.\r\n\r\nEl trabajo educativo en la sede se orienta hacia la formación integral de los estudiantes, combinando los saberes propios de la comunidad con los conocimientos académicos establecidos en el currículo nacional. Los docentes, junto con los líderes del resguardo y las familias, promueven el fortalecimiento de los valores culturales, el respeto por la naturaleza y la convivencia armónica entre los miembros de la comunidad.', 'sede_Resguardo.jpeg', 'Sede Rural', '2025-10-31 15:30:21');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `correo` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `tipo_usuario` enum('Usuario','Admin') DEFAULT 'Usuario',
  `fecha_registro` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `nombre`, `correo`, `password`, `tipo_usuario`, `fecha_registro`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'admin@gmail.com', '1234', 'Admin', '2025-10-31 15:30:21', '2025-10-31 15:30:21', '2025-10-31 15:30:21');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `categorias_noticias`
--
ALTER TABLE `categorias_noticias`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `comentarios`
--
ALTER TABLE `comentarios`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_comentarios_noticia` (`noticia_id`),
  ADD KEY `idx_comentarios_usuario` (`usuario_id`),
  ADD KEY `idx_comentarios_fecha` (`fecha_comentario`),
  ADD KEY `idx_comentarios_estado` (`estado`);

--
-- Indices de la tabla `informacion`
--
ALTER TABLE `informacion`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indices de la tabla `instalaciones`
--
ALTER TABLE `instalaciones`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `manuales`
--
ALTER TABLE `manuales`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `noticias`
--
ALTER TABLE `noticias`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_noticias_fecha` (`fecha_publicacion`),
  ADD KEY `idx_noticias_titulo` (`titulo`),
  ADD KEY `idx_noticias_categoria` (`categoria_id`);

--
-- Indices de la tabla `personal`
--
ALTER TABLE `personal`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sede_id` (`sede_id`);

--
-- Indices de la tabla `sedes`
--
ALTER TABLE `sedes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_sedes_nombre` (`nombre`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `correo` (`correo`),
  ADD KEY `idx_usuarios_correo` (`correo`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `categorias_noticias`
--
ALTER TABLE `categorias_noticias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `comentarios`
--
ALTER TABLE `comentarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `informacion`
--
ALTER TABLE `informacion`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `instalaciones`
--
ALTER TABLE `instalaciones`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `manuales`
--
ALTER TABLE `manuales`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `noticias`
--
ALTER TABLE `noticias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `personal`
--
ALTER TABLE `personal`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `sedes`
--
ALTER TABLE `sedes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `comentarios`
--
ALTER TABLE `comentarios`
  ADD CONSTRAINT `comentarios_ibfk_1` FOREIGN KEY (`noticia_id`) REFERENCES `noticias` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `comentarios_ibfk_2` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `personal`
--
ALTER TABLE `personal`
  ADD CONSTRAINT `personal_ibfk_1` FOREIGN KEY (`sede_id`) REFERENCES `sedes` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
