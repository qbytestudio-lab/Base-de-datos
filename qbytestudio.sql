-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 26-03-2026 a las 15:40:51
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
-- Base de datos: `qbytestudio`
--

DELIMITER $$
--
-- Procedimientos
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_actualizar_clase` (IN `p_id_clase` INT, IN `p_descripcion` VARCHAR(255), IN `p_numero_clase` VARCHAR(50))   BEGIN
    UPDATE clase
    SET descripcion = p_descripcion,
        numero_clase = p_numero_clase
    WHERE id_clase = p_id_clase;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_eliminar_ejercicio` (IN `p_id` INT)   BEGIN
    DELETE FROM ejercicios
    WHERE id_ejercicio = p_id;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_evaluaciones_ejercicios` ()   BEGIN
    SELECT 
        e.id_evaluacion,
        e.nota,
        ej.titulo,
        ej.Tipo_ejercicio,
        ej.Fecha_creacion
    FROM evaluacion e
    INNER JOIN ejercicios ej 
        ON e.Copia_IDejercicio = ej.id_ejercicio;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_evaluaciones_estudiantes` ()   BEGIN
    SELECT 
        e.id_evaluacion,
        e.nota,
        e.fecha_evaluada,
        es.id_estudiante
    FROM evaluacion e
    INNER JOIN estudiante es 
        ON e.Copia_IDestudiante = es.id_estudiante;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_insertar_ejercicio` (IN `p_Copia_IDclase` INT, IN `p_Copia_IDnivel` INT, IN `p_descripcion` VARCHAR(255), IN `p_Tipo_ejercicio` VARCHAR(50), IN `p_titulo` VARCHAR(100))   BEGIN
    INSERT INTO ejercicios(Copia_IDclase, Copia_IDnivel, descripcion, Tipo_ejercicio, titulo, Fecha_creacion)
    VALUES(p_Copia_IDclase, p_Copia_IDnivel, p_descripcion, p_Tipo_ejercicio, p_titulo, NOW());
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `auditoria_ejercicio`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `auditoria_ejercicio` (
`id_ejercicio` int(11)
,`titulo` varchar(100)
,`accion` varchar(50)
,`fecha` timestamp
);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auditoria_ejercicios`
--

CREATE TABLE `auditoria_ejercicios` (
  `id_auditoria` int(11) NOT NULL,
  `id_ejercicio` int(11) DEFAULT NULL,
  `accion` varchar(50) DEFAULT NULL,
  `fecha` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `auditoria_ejercicios`
--

INSERT INTO `auditoria_ejercicios` (`id_auditoria`, `id_ejercicio`, `accion`, `fecha`) VALUES
(1, 10, 'INSERTADO', '2026-03-19 12:22:42'),
(2, 11, 'INSERTADO', '2026-03-19 12:22:42'),
(3, 15, 'INSERTADO', '2026-03-19 12:22:42'),
(4, 12, 'INSERTADO', '2026-03-19 12:22:42');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clase`
--

CREATE TABLE `clase` (
  `id_clase` int(11) NOT NULL,
  `numero_clase` varchar(50) NOT NULL,
  `descripcion` varchar(150) NOT NULL,
  `Fecha_creacion` date NOT NULL,
  `copia_IDdocente` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `clase`
--

INSERT INTO `clase` (`id_clase`, `numero_clase`, `descripcion`, `Fecha_creacion`, `copia_IDdocente`) VALUES
(5012931, '901', 'Clase orientada al fortalecimiento del oído musical a través de ejercicios progresivos adaptados al nivel del estudiante.', '2019-03-25', 4019231),
(5016903, '602', 'Introducción al entrenamiento auditivo. Reconocimiento de notas musicales básicas y ejercicios iniciales de percepción sonora.', '2019-03-20', 4012045),
(5050193, 'refuerzo-01', 'Reforzar los temas de entrenamiento auditivo y repaso general', '2019-08-20', 4015091),
(5074930, '11-02', 'Entrenamiento auditivo enfocado en la identificación de acordes complejos, progresiones y dictados musicales.', '2019-05-25', 4012045),
(5087934, '703', 'Desarrollo del oído musical mediante identificación de intervalos y acordes simples, con ejercicios prácticos de escucha.', '2019-04-03', 4019231);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `docente`
--

CREATE TABLE `docente` (
  `id_docente` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `Especialidad` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `docente`
--

INSERT INTO `docente` (`id_docente`, `id_usuario`, `Especialidad`) VALUES
(4012045, 101001, 'Teoria musical'),
(4015091, 101011, 'Teoria musical'),
(4019231, 101009, 'Entrenamiento auditivo');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ejercicios`
--

CREATE TABLE `ejercicios` (
  `id_ejercicio` int(11) NOT NULL,
  `descripcion` varchar(200) NOT NULL,
  `titulo` varchar(100) NOT NULL,
  `Tipo_ejercicio` varchar(15) NOT NULL,
  `Fecha_creacion` date NOT NULL,
  `Copia_IDclase` int(11) NOT NULL,
  `Copia_IDnivel` int(11) NOT NULL,
  `Copia_IDdocente` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `ejercicios`
--

INSERT INTO `ejercicios` (`id_ejercicio`, `descripcion`, `titulo`, `Tipo_ejercicio`, `Fecha_creacion`, `Copia_IDclase`, `Copia_IDnivel`, `Copia_IDdocente`) VALUES
(1, 'Escucha un audio e identifica la nota musical correcta entre varias opciones', 'Reconocimiento de notas', 'eleccion', '2019-04-20', 5012931, 1, 4012045),
(2, 'Selecciona si el sonido es agudo o grave según el audio presentado', 'Agudo vs Grave', 'eleccion', '2019-04-21', 5012931, 1, 4015091),
(3, 'Observa la partitura y elige qué tipo de acorde se muestra (mayor o menor)', 'Acordes en partitura', 'teorico', '2019-04-19', 5016903, 2, 4019231),
(4, 'Escucha un audio y reconoce el intervalo musical entre dos notas', 'Intervalos auditivos', 'auditivo', '2019-04-15', 5016903, 2, 4019231),
(5, 'Escribe qué acordes se identifican en la progresión mostrada en la partitura', 'Identificación de acordes', 'teorico', '2019-04-25', 5087934, 3, 4012045),
(6, 'Escucha una progresión e identifica si es mayor, menor o disonante', 'Progresiones armonicas', 'auditivo', '2019-04-20', 5087934, 3, 4019231),
(7, 'Selecciona el patrón rítmico correcto según el audio reproducido', 'Percepción rítmica', 'eleccion', '2019-04-28', 5074930, 2, 4015091),
(8, 'Analiza una partitura compleja y escribe los tipos de acordes presentes', 'Acordes avanzados', 'teorico', '2019-04-22', 5074930, 4, 4019231),
(10, 'Ejercicio de repaso básico para identificar notas musicales en el pentagrama en clave de sol.', 'Repaso-clave de sol', 'Refuerzo', '2020-03-15', 5050193, 1, 4012045),
(11, 'Ejercicio de refuerzo intermedio enfocado en la lectura rítmica utilizando figuras como negras, corcheas y silencios.', 'Repaso-figuras', 'Refuerzo', '2020-06-10', 5050193, 2, 4019231),
(12, 'Ejercicio de refuerzo experto en análisis de progresiones de acordes dentro de una pieza musical.', 'Teoria-musical', 'Repaso', '2019-09-05', 5050193, 4, 4015091),
(15, 'Ejercicio de repaso avanzado para reconocer intervalos musicales y clasificarlos según su distancia.', 'Repaso de gramática', 'Refuerzo', '2020-01-25', 5050193, 3, 4012045);

--
-- Disparadores `ejercicios`
--
DELIMITER $$
CREATE TRIGGER `trg_after_delete_ejercicio` AFTER DELETE ON `ejercicios` FOR EACH ROW BEGIN
    INSERT INTO auditoria_ejercicios(id_ejercicio, accion, fecha)
    VALUES (OLD.id_ejercicio, 'ELIMINADO', NOW());
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_after_insert_ejercicio` AFTER INSERT ON `ejercicios` FOR EACH ROW BEGIN
    INSERT INTO auditoria_ejercicios(id_ejercicio, accion, fecha)
    VALUES (NEW.id_ejercicio, 'INSERTADO', NOW());
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `ejercicios_detalle`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `ejercicios_detalle` (
`titulo` varchar(100)
,`Tipo_ejercicio` varchar(15)
,`nivel` varchar(15)
,`numero_clase` varchar(50)
);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `estudiante`
--

CREATE TABLE `estudiante` (
  `id_estudiante` int(11) NOT NULL,
  `Nivel_musical` int(11) NOT NULL,
  `fecha_ingreso` date NOT NULL,
  `id_usuario` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `estudiante`
--

INSERT INTO `estudiante` (`id_estudiante`, `Nivel_musical`, `fecha_ingreso`, `id_usuario`) VALUES
(3001029, 4, '2019-08-05', 202012),
(3001282, 1, '2019-01-15', 202001),
(3001982, 3, '2019-05-29', 202014),
(3004101, 4, '2019-08-25', 202013),
(3004312, 2, '2019-02-15', 202008),
(3004671, 3, '2019-02-12', 202007),
(3004812, 2, '2019-06-30', 202015),
(3006018, 2, '2019-05-14', 202018),
(3006193, 3, '2019-08-25', 202020),
(3006891, 1, '2019-08-25', 202019),
(3007214, 4, '2019-01-15', 202005),
(3009032, 2, '2019-08-25', 202010),
(3009102, 1, '2019-08-25', 202011);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `estudiantes_clase`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `estudiantes_clase` (
`numero_clase` varchar(50)
,`Nombre` varchar(15)
,`Apellido` varchar(15)
);

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `estudiantes_nivel`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `estudiantes_nivel` (
`id_estudiante` int(11)
,`Nombre` varchar(15)
,`Apellido` varchar(15)
,`nivel` varchar(15)
);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `estudiante_clase`
--

CREATE TABLE `estudiante_clase` (
  `Copia_IDestudiante` int(11) NOT NULL,
  `Copia_IDclase` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `estudiante_clase`
--

INSERT INTO `estudiante_clase` (`Copia_IDestudiante`, `Copia_IDclase`) VALUES
(3001282, 5012931),
(3004312, 5074930),
(3004671, 5074930),
(3007214, 5012931),
(3009102, 5050193),
(3004312, 5074930),
(3004812, 5050193),
(3006018, 5012931),
(3009032, 5074930),
(3001982, 5050193),
(3006193, 5012931),
(3004812, 5074930),
(3009102, 5012931);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `evaluacion`
--

CREATE TABLE `evaluacion` (
  `id_evaluacion` int(11) NOT NULL,
  `Copia_IDestudiante` int(11) NOT NULL,
  `Copia_IDejercicio` int(11) NOT NULL,
  `nota` decimal(5,2) NOT NULL,
  `fecha_evaluada` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `evaluacion`
--

INSERT INTO `evaluacion` (`id_evaluacion`, `Copia_IDestudiante`, `Copia_IDejercicio`, `nota`, `fecha_evaluada`) VALUES
(1, 3001282, 1, 4.50, '2020-03-18'),
(2, 3001282, 2, 4.00, '2020-03-18'),
(3, 3004312, 3, 3.80, '2020-03-18'),
(4, 3004312, 4, 4.20, '2020-03-18'),
(5, 3004671, 3, 4.00, '2020-03-18'),
(6, 3004671, 7, 3.50, '2020-03-18'),
(7, 3007214, 5, 4.70, '2020-03-18'),
(8, 3007214, 6, 4.30, '2020-03-18'),
(9, 3004312, 8, 3.90, '2020-03-18'),
(10, 3004671, 4, 4.10, '2020-03-18');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `nivel`
--

CREATE TABLE `nivel` (
  `id_nivel` int(11) NOT NULL,
  `nombre` varchar(15) NOT NULL,
  `descripcion` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `nivel`
--

INSERT INTO `nivel` (`id_nivel`, `nombre`, `descripcion`) VALUES
(1, 'Nivel 1', 'iniciando'),
(2, 'Nivel 2', 'Basico'),
(3, 'Nivel 3', 'Intermedio'),
(4, 'Nivel 4', 'Avanzado');

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `promedio_estudiante`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `promedio_estudiante` (
`Copia_IDestudiante` int(11)
,`Nombre` varchar(15)
,`Apellido` varchar(15)
,`promedio` decimal(9,6)
);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `id_usuario` int(11) NOT NULL,
  `Nombre` varchar(15) NOT NULL,
  `Apellido` varchar(15) NOT NULL,
  `Tipo_documento` varchar(10) NOT NULL,
  `Num_documento` varchar(25) NOT NULL,
  `correo` varchar(30) NOT NULL,
  `contraseña` varchar(30) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `Fecha_nacimiento` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`id_usuario`, `Nombre`, `Apellido`, `Tipo_documento`, `Num_documento`, `correo`, `contraseña`, `telefono`, `Fecha_nacimiento`) VALUES
(101001, 'Federico', 'Gutierres', 'CC', '906705', 'pepe@gmail.com', '123406', '3205182', '1995-01-18'),
(101009, 'leonardo', 'blanco', 'CC', '908212', 'H2SO4@gmail.com', '30192Fe', '3150921', '1989-09-11'),
(101011, 'Alejandro', 'Magno', 'CC', '9093815', 'Persia@gmail.com', '', '', '1995-08-30'),
(202001, 'Albert', 'Camus', 'TI', '106504', 'Bodas@gmail.com', 'Sin_ti012', '', '2006-03-17'),
(202005, 'Rias', 'Gremory', 'TI', '106735', 'Gremory2@gmail.com', '123406', '3205907', '2009-09-01'),
(202007, 'Akeno', 'himejima', 'CC', '102314', 'Rayodemon@gmail.com', 'Gremory7u7', '', '2005-01-29'),
(202008, 'Marco', 'Aurelio', 'CC', '192083', 'meditaciones@gmail.com', 'Romaforever12', '3190231', '2004-12-12'),
(202010, 'Franz', 'Liszt', 'CC', '1060923', 'Campanella@gmail.com', 'Doremiquinta5', '3091831', '2004-07-15'),
(202011, 'Frederic', 'Chopin', 'TI', '113098', 'Fantasie@gmail.com', 'op.66', '31502913', '2009-07-15'),
(202012, 'Rene', 'Descartes', 'TI', '1039813', 'Discurso@gmail.com', 'Pienso.luego-existo', '3019823', '2010-09-20'),
(202013, 'Friedrich', 'Nietzsche', 'CC', '1203981', 'Zaratustramail.com', 'Sin-musicalavida-seriaunerror', '', '2005-04-13'),
(202014, 'Christopher', 'Nolan', 'CC', '1032341', 'inception', 'LeonardoDicaprio', '33019281', '2006-02-08'),
(202015, 'Robert', 'Downey Jr.', 'TI', '1085032', 'Ironman@gmail.com', 'Yyosoyironman2', '3201314', '2010-03-19'),
(202018, 'Marie', 'Curie', 'CC', '1085012', 'Polonio@gmail.com', 'PierreCurie-2Nobel', '30122891', '2004-06-28'),
(202019, 'Isaac', 'Newton', 'CC', '15029385', 'Fisica@gmail.com', 'LamanzanayLafisica', '', '2003-01-05'),
(202020, 'Miguel', 'Buonarroti', 'TI', '1085123', 'David@gmail.com', 'Lacreacion-Adan', '301290103', '2009-09-19');

-- --------------------------------------------------------

--
-- Estructura Stand-in para la vista `vw_ejercicios_evaluados`
-- (Véase abajo para la vista actual)
--
CREATE TABLE `vw_ejercicios_evaluados` (
`id_docente` int(11)
,`id_evaluacion` int(11)
,`id_ejercicio` int(11)
,`titulo` varchar(100)
,`nota` decimal(5,2)
,`fecha_evaluada` date
,`Copia_IDestudiante` int(11)
);

-- --------------------------------------------------------

--
-- Estructura para la vista `auditoria_ejercicio`
--
DROP TABLE IF EXISTS `auditoria_ejercicio`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `auditoria_ejercicio`  AS SELECT `a`.`id_ejercicio` AS `id_ejercicio`, `e`.`titulo` AS `titulo`, `a`.`accion` AS `accion`, `a`.`fecha` AS `fecha` FROM (`auditoria_ejercicios` `a` left join `ejercicios` `e` on(`a`.`id_ejercicio` = `e`.`id_ejercicio`)) ;

-- --------------------------------------------------------

--
-- Estructura para la vista `ejercicios_detalle`
--
DROP TABLE IF EXISTS `ejercicios_detalle`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `ejercicios_detalle`  AS SELECT `ej`.`titulo` AS `titulo`, `ej`.`Tipo_ejercicio` AS `Tipo_ejercicio`, `n`.`nombre` AS `nivel`, `c`.`numero_clase` AS `numero_clase` FROM ((`ejercicios` `ej` join `nivel` `n` on(`ej`.`Copia_IDnivel` = `n`.`id_nivel`)) join `clase` `c` on(`ej`.`Copia_IDclase` = `c`.`id_clase`)) ;

-- --------------------------------------------------------

--
-- Estructura para la vista `estudiantes_clase`
--
DROP TABLE IF EXISTS `estudiantes_clase`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `estudiantes_clase`  AS SELECT `c`.`numero_clase` AS `numero_clase`, `u`.`Nombre` AS `Nombre`, `u`.`Apellido` AS `Apellido` FROM (((`estudiante_clase` `ec` join `estudiante` `e` on(`ec`.`Copia_IDestudiante` = `e`.`id_estudiante`)) join `usuario` `u` on(`e`.`id_usuario` = `u`.`id_usuario`)) join `clase` `c` on(`ec`.`Copia_IDclase` = `c`.`id_clase`)) ;

-- --------------------------------------------------------

--
-- Estructura para la vista `estudiantes_nivel`
--
DROP TABLE IF EXISTS `estudiantes_nivel`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `estudiantes_nivel`  AS SELECT `e`.`id_estudiante` AS `id_estudiante`, `u`.`Nombre` AS `Nombre`, `u`.`Apellido` AS `Apellido`, `n`.`nombre` AS `nivel` FROM ((`estudiante` `e` join `usuario` `u` on(`e`.`id_usuario` = `u`.`id_usuario`)) join `nivel` `n` on(`e`.`Nivel_musical` = `n`.`id_nivel`)) ;

-- --------------------------------------------------------

--
-- Estructura para la vista `promedio_estudiante`
--
DROP TABLE IF EXISTS `promedio_estudiante`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `promedio_estudiante`  AS SELECT `e`.`Copia_IDestudiante` AS `Copia_IDestudiante`, `u`.`Nombre` AS `Nombre`, `u`.`Apellido` AS `Apellido`, avg(`e`.`nota`) AS `promedio` FROM ((`evaluacion` `e` join `estudiante` `es` on(`e`.`Copia_IDestudiante` = `es`.`id_estudiante`)) join `usuario` `u` on(`es`.`id_usuario` = `u`.`id_usuario`)) GROUP BY `e`.`Copia_IDestudiante` ;

-- --------------------------------------------------------

--
-- Estructura para la vista `vw_ejercicios_evaluados`
--
DROP TABLE IF EXISTS `vw_ejercicios_evaluados`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_ejercicios_evaluados`  AS SELECT `d`.`id_docente` AS `id_docente`, `ev`.`id_evaluacion` AS `id_evaluacion`, `ej`.`id_ejercicio` AS `id_ejercicio`, `ej`.`titulo` AS `titulo`, `ev`.`nota` AS `nota`, `ev`.`fecha_evaluada` AS `fecha_evaluada`, `ev`.`Copia_IDestudiante` AS `Copia_IDestudiante` FROM ((`evaluacion` `ev` join `ejercicios` `ej` on(`ev`.`Copia_IDejercicio` = `ej`.`id_ejercicio`)) join `docente` `d` on(`ej`.`Copia_IDdocente` = `d`.`id_docente`)) ;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `auditoria_ejercicios`
--
ALTER TABLE `auditoria_ejercicios`
  ADD PRIMARY KEY (`id_auditoria`);

--
-- Indices de la tabla `clase`
--
ALTER TABLE `clase`
  ADD PRIMARY KEY (`id_clase`),
  ADD KEY `copia_IDdocente` (`copia_IDdocente`);

--
-- Indices de la tabla `docente`
--
ALTER TABLE `docente`
  ADD PRIMARY KEY (`id_docente`);

--
-- Indices de la tabla `ejercicios`
--
ALTER TABLE `ejercicios`
  ADD PRIMARY KEY (`id_ejercicio`),
  ADD KEY `Copia_IDclase` (`Copia_IDclase`),
  ADD KEY `Copia_IDnivel` (`Copia_IDnivel`),
  ADD KEY `idx_ejercicio_clase` (`Copia_IDclase`),
  ADD KEY `idx_ejercicio_nivel` (`Copia_IDnivel`),
  ADD KEY `fk_docente_ejercicio` (`Copia_IDdocente`);

--
-- Indices de la tabla `estudiante`
--
ALTER TABLE `estudiante`
  ADD PRIMARY KEY (`id_estudiante`),
  ADD KEY `Nivel_musical` (`Nivel_musical`);

--
-- Indices de la tabla `estudiante_clase`
--
ALTER TABLE `estudiante_clase`
  ADD KEY `Copia_IDestudiante` (`Copia_IDestudiante`),
  ADD KEY `Copia_IDclase` (`Copia_IDclase`),
  ADD KEY `idx_est_clase_estudiante` (`Copia_IDestudiante`),
  ADD KEY `idx_est_clase_clase` (`Copia_IDclase`);

--
-- Indices de la tabla `evaluacion`
--
ALTER TABLE `evaluacion`
  ADD PRIMARY KEY (`id_evaluacion`),
  ADD KEY `Copia_IDestudiante` (`Copia_IDestudiante`),
  ADD KEY `Copia_IDejercicio` (`Copia_IDejercicio`),
  ADD KEY `idx_eval_estudiante` (`Copia_IDestudiante`),
  ADD KEY `idx_eval_ejercicio` (`Copia_IDejercicio`);

--
-- Indices de la tabla `nivel`
--
ALTER TABLE `nivel`
  ADD PRIMARY KEY (`id_nivel`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`id_usuario`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `auditoria_ejercicios`
--
ALTER TABLE `auditoria_ejercicios`
  MODIFY `id_auditoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `clase`
--
ALTER TABLE `clase`
  ADD CONSTRAINT `clase_ibfk_1` FOREIGN KEY (`copia_IDdocente`) REFERENCES `docente` (`id_docente`);

--
-- Filtros para la tabla `ejercicios`
--
ALTER TABLE `ejercicios`
  ADD CONSTRAINT `ejercicios_ibfk_1` FOREIGN KEY (`Copia_IDclase`) REFERENCES `clase` (`id_clase`),
  ADD CONSTRAINT `ejercicios_ibfk_2` FOREIGN KEY (`Copia_IDnivel`) REFERENCES `nivel` (`id_nivel`),
  ADD CONSTRAINT `fk_docente_ejercicio` FOREIGN KEY (`Copia_IDdocente`) REFERENCES `docente` (`id_docente`);

--
-- Filtros para la tabla `estudiante`
--
ALTER TABLE `estudiante`
  ADD CONSTRAINT `estudiante_ibfk_1` FOREIGN KEY (`Nivel_musical`) REFERENCES `nivel` (`id_nivel`);

--
-- Filtros para la tabla `estudiante_clase`
--
ALTER TABLE `estudiante_clase`
  ADD CONSTRAINT `estudiante_clase_ibfk_1` FOREIGN KEY (`Copia_IDestudiante`) REFERENCES `estudiante` (`id_estudiante`),
  ADD CONSTRAINT `estudiante_clase_ibfk_2` FOREIGN KEY (`Copia_IDclase`) REFERENCES `clase` (`id_clase`);

--
-- Filtros para la tabla `evaluacion`
--
ALTER TABLE `evaluacion`
  ADD CONSTRAINT `evaluacion_ibfk_1` FOREIGN KEY (`Copia_IDestudiante`) REFERENCES `estudiante` (`id_estudiante`),
  ADD CONSTRAINT `evaluacion_ibfk_2` FOREIGN KEY (`Copia_IDejercicio`) REFERENCES `ejercicios` (`id_ejercicio`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
