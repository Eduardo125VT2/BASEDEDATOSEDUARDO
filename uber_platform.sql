-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 04-11-2025 a las 02:17:27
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
-- Base de datos: `uber_platform`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `administradores`
--

CREATE TABLE `administradores` (
  `usuario_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `administradores`
--

INSERT INTO `administradores` (`usuario_id`) VALUES
(1),
(2),
(3),
(4),
(5),
(6),
(7),
(8),
(9),
(10),
(11),
(12),
(13),
(14),
(15),
(16),
(17),
(18),
(19),
(20);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `conductores`
--

CREATE TABLE `conductores` (
  `usuario_id` bigint(20) UNSIGNED NOT NULL,
  `vehiculo` varchar(120) NOT NULL,
  `estado` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `conductores`
--

INSERT INTO `conductores` (`usuario_id`, `vehiculo`, `estado`) VALUES
(1, 'Toyota Corolla', 1),
(2, 'Chevrolet Spark', 1),
(3, 'Nissan Sentra', 1),
(4, 'Mazda 3', 1),
(5, 'Renault Logan', 1),
(6, 'Hyundai Accent', 1),
(7, 'Kia Rio', 1),
(8, 'Suzuki Swift', 1),
(9, 'Toyota Yaris', 1),
(10, 'Volkswagen Gol', 1),
(11, 'Fiat Uno', 1),
(12, 'Chevrolet Aveo', 1),
(13, 'Nissan Versa', 1),
(14, 'Mazda CX3', 1),
(15, 'Toyota Hilux', 1),
(16, 'Kia Picanto', 1),
(17, 'Hyundai i10', 1),
(18, 'Renault Sandero', 1),
(19, 'Chevrolet Sail', 1),
(20, 'Ford Fiesta', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pagos`
--

CREATE TABLE `pagos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `viaje_id` bigint(20) UNSIGNED NOT NULL,
  `monto` decimal(10,2) NOT NULL,
  `metodo_pago` varchar(50) NOT NULL,
  `estado_pago` enum('PENDIENTE','APROBADO','RECHAZADO','REEMBOLSADO') NOT NULL DEFAULT 'PENDIENTE',
  `numero_recibo` varchar(50) DEFAULT NULL,
  `fecha_pago` timestamp NOT NULL DEFAULT current_timestamp(),
  `pasajero_id` bigint(20) UNSIGNED NOT NULL,
  `admin_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pagos`
--

INSERT INTO `pagos` (`id`, `viaje_id`, `monto`, `metodo_pago`, `estado_pago`, `numero_recibo`, `fecha_pago`, `pasajero_id`, `admin_id`) VALUES
(1, 1, 15000.00, 'Tarjeta', 'APROBADO', 'R001', '2025-11-04 01:16:38', 1, 1),
(2, 2, 12000.00, 'Efectivo', 'APROBADO', 'R002', '2025-11-04 01:16:38', 2, 2),
(3, 3, 18000.00, 'Tarjeta', 'PENDIENTE', 'R003', '2025-11-04 01:16:38', 3, 3),
(4, 4, 25000.00, 'Nequi', 'APROBADO', 'R004', '2025-11-04 01:16:38', 4, 4),
(5, 5, 30000.00, 'Daviplata', 'RECHAZADO', 'R005', '2025-11-04 01:16:38', 5, 5),
(6, 6, 22000.00, 'Tarjeta', 'APROBADO', 'R006', '2025-11-04 01:16:38', 6, 6),
(7, 7, 11000.00, 'Efectivo', 'APROBADO', 'R007', '2025-11-04 01:16:38', 7, 7),
(8, 8, 17000.00, 'Tarjeta', 'APROBADO', 'R008', '2025-11-04 01:16:38', 8, 8),
(9, 9, 19000.00, 'Nequi', 'APROBADO', 'R009', '2025-11-04 01:16:38', 9, 9),
(10, 10, 13000.00, 'Tarjeta', 'REEMBOLSADO', 'R010', '2025-11-04 01:16:38', 10, 10),
(11, 11, 16000.00, 'Daviplata', 'APROBADO', 'R011', '2025-11-04 01:16:38', 11, 11),
(12, 12, 14000.00, 'Efectivo', 'APROBADO', 'R012', '2025-11-04 01:16:38', 12, 12),
(13, 13, 15500.00, 'Tarjeta', 'PENDIENTE', 'R013', '2025-11-04 01:16:38', 13, 13),
(14, 14, 17500.00, 'Nequi', 'APROBADO', 'R014', '2025-11-04 01:16:38', 14, 14),
(15, 15, 18500.00, 'Tarjeta', 'APROBADO', 'R015', '2025-11-04 01:16:38', 15, 15),
(16, 16, 19500.00, 'Tarjeta', 'APROBADO', 'R016', '2025-11-04 01:16:38', 16, 16),
(17, 17, 20500.00, 'Daviplata', 'RECHAZADO', 'R017', '2025-11-04 01:16:38', 17, 17),
(18, 18, 21500.00, 'Efectivo', 'APROBADO', 'R018', '2025-11-04 01:16:38', 18, 18),
(19, 19, 22500.00, 'Tarjeta', 'APROBADO', 'R019', '2025-11-04 01:16:38', 19, 19),
(20, 20, 23500.00, 'Nequi', 'APROBADO', 'R020', '2025-11-04 01:16:38', 20, 20);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pasajeros`
--

CREATE TABLE `pasajeros` (
  `usuario_id` bigint(20) UNSIGNED NOT NULL,
  `metodo_pago` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `pasajeros`
--

INSERT INTO `pasajeros` (`usuario_id`, `metodo_pago`) VALUES
(1, 'Tarjeta'),
(2, 'Efectivo'),
(3, 'Tarjeta'),
(4, 'Nequi'),
(5, 'Daviplata'),
(6, 'Tarjeta'),
(7, 'Efectivo'),
(8, 'Tarjeta'),
(9, 'Nequi'),
(10, 'Tarjeta'),
(11, 'Daviplata'),
(12, 'Efectivo'),
(13, 'Tarjeta'),
(14, 'Nequi'),
(15, 'Tarjeta'),
(16, 'Tarjeta'),
(17, 'Daviplata'),
(18, 'Efectivo'),
(19, 'Tarjeta'),
(20, 'Nequi');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `identificacion` varchar(30) NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `email` varchar(120) NOT NULL,
  `telefono` varchar(30) DEFAULT NULL,
  `direccion` varchar(200) DEFAULT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `identificacion`, `nombre`, `email`, `telefono`, `direccion`, `fecha_nacimiento`, `creado_en`) VALUES
(1, '1001', 'Ana López', 'ana1@mail.com', '3001111111', 'Calle 1', '1990-01-10', '2025-11-04 01:14:11'),
(2, '1002', 'Carlos Ruiz', 'carlos2@mail.com', '3002222222', 'Calle 2', '1988-02-11', '2025-11-04 01:14:11'),
(3, '1003', 'María Pérez', 'maria3@mail.com', '3003333333', 'Calle 3', '1995-03-12', '2025-11-04 01:14:11'),
(4, '1004', 'Pedro Gómez', 'pedro4@mail.com', '3004444444', 'Calle 4', '1980-04-13', '2025-11-04 01:14:11'),
(5, '1005', 'Lucía Torres', 'lucia5@mail.com', '3005555555', 'Calle 5', '1992-05-14', '2025-11-04 01:14:11'),
(6, '1006', 'Jorge Vera', 'jorge6@mail.com', '3006666666', 'Calle 6', '1993-06-15', '2025-11-04 01:14:11'),
(7, '1007', 'Laura Díaz', 'laura7@mail.com', '3007777777', 'Calle 7', '1994-07-16', '2025-11-04 01:14:11'),
(8, '1008', 'David Ortiz', 'david8@mail.com', '3008888888', 'Calle 8', '1991-08-17', '2025-11-04 01:14:11'),
(9, '1009', 'Camila Rojas', 'camila9@mail.com', '3009999999', 'Calle 9', '1990-09-18', '2025-11-04 01:14:11'),
(10, '1010', 'Santiago Gil', 'santiago10@mail.com', '3010000000', 'Calle 10', '1997-10-19', '2025-11-04 01:14:11'),
(11, '1011', 'Luisa Mora', 'luisa11@mail.com', '3011111111', 'Calle 11', '1996-11-20', '2025-11-04 01:14:11'),
(12, '1012', 'Andrés Gómez', 'andres12@mail.com', '3012222222', 'Calle 12', '1993-12-21', '2025-11-04 01:14:11'),
(13, '1013', 'Natalia Reyes', 'natalia13@mail.com', '3013333333', 'Calle 13', '1992-01-22', '2025-11-04 01:14:11'),
(14, '1014', 'Felipe Pardo', 'felipe14@mail.com', '3014444444', 'Calle 14', '1989-02-23', '2025-11-04 01:14:11'),
(15, '1015', 'Elena Suárez', 'elena15@mail.com', '3015555555', 'Calle 15', '1990-03-24', '2025-11-04 01:14:11'),
(16, '1016', 'Ricardo Peña', 'ricardo16@mail.com', '3016666666', 'Calle 16', '1991-04-25', '2025-11-04 01:14:11'),
(17, '1017', 'Valeria Navas', 'valeria17@mail.com', '3017777777', 'Calle 17', '1998-05-26', '2025-11-04 01:14:11'),
(18, '1018', 'Diego Castro', 'diego18@mail.com', '3018888888', 'Calle 18', '1995-06-27', '2025-11-04 01:14:11'),
(19, '1019', 'Mónica Rincón', 'monica19@mail.com', '3019999999', 'Calle 19', '1994-07-28', '2025-11-04 01:14:11'),
(20, '1020', 'Tomás Rivas', 'tomas20@mail.com', '3020000000', 'Calle 20', '1999-08-29', '2025-11-04 01:14:11');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `viajes`
--

CREATE TABLE `viajes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `pasajero_id` bigint(20) UNSIGNED NOT NULL,
  `conductor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `origen` varchar(200) NOT NULL,
  `destino` varchar(200) NOT NULL,
  `usuario_recogido` varchar(120) DEFAULT NULL,
  `estado_viaje` enum('SOLICITADO','ASIGNADO','EN_CURSO','FINALIZADO','CANCELADO') NOT NULL DEFAULT 'SOLICITADO',
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `viajes`
--

INSERT INTO `viajes` (`id`, `pasajero_id`, `conductor_id`, `origen`, `destino`, `usuario_recogido`, `estado_viaje`, `creado_en`) VALUES
(1, 1, 2, 'Buga', 'Tuluá', 'Ana López', 'FINALIZADO', '2025-11-04 01:16:24'),
(2, 2, 3, 'Cali', 'Palmira', 'Carlos Ruiz', 'FINALIZADO', '2025-11-04 01:16:24'),
(3, 3, 4, 'Medellín', 'Envigado', 'María Pérez', 'EN_CURSO', '2025-11-04 01:16:24'),
(4, 4, 5, 'Bogotá', 'Chía', 'Pedro Gómez', 'EN_CURSO', '2025-11-04 01:16:24'),
(5, 5, 6, 'Buga', 'Zarzal', 'Lucía Torres', 'ASIGNADO', '2025-11-04 01:16:24'),
(6, 6, 7, 'Tuluá', 'Cali', 'Jorge Vera', 'ASIGNADO', '2025-11-04 01:16:24'),
(7, 7, 8, 'Cali', 'Jamundí', 'Laura Díaz', 'SOLICITADO', '2025-11-04 01:16:24'),
(8, 8, 9, 'Buga', 'Yotoco', 'David Ortiz', 'FINALIZADO', '2025-11-04 01:16:24'),
(9, 9, 10, 'Palmira', 'Pradera', 'Camila Rojas', 'FINALIZADO', '2025-11-04 01:16:24'),
(10, 10, 11, 'Buga', 'Cali', 'Santiago Gil', 'CANCELADO', '2025-11-04 01:16:24'),
(11, 11, 12, 'Cali', 'Buga', 'Luisa Mora', 'FINALIZADO', '2025-11-04 01:16:24'),
(12, 12, 13, 'Zarzal', 'Roldanillo', 'Andrés Gómez', 'FINALIZADO', '2025-11-04 01:16:24'),
(13, 13, 14, 'Buga', 'Palmira', 'Natalia Reyes', 'EN_CURSO', '2025-11-04 01:16:24'),
(14, 14, 15, 'Tuluá', 'Andalucía', 'Felipe Pardo', 'ASIGNADO', '2025-11-04 01:16:24'),
(15, 15, 16, 'Buga', 'La Habana', 'Elena Suárez', 'EN_CURSO', '2025-11-04 01:16:24'),
(16, 16, 17, 'Cali', 'Jamundí', 'Ricardo Peña', 'FINALIZADO', '2025-11-04 01:16:24'),
(17, 17, 18, 'Palmira', 'Pradera', 'Valeria Navas', 'FINALIZADO', '2025-11-04 01:16:24'),
(18, 18, 19, 'Buga', 'Cali', 'Diego Castro', 'CANCELADO', '2025-11-04 01:16:24'),
(19, 19, 20, 'Cali', 'Palmira', 'Mónica Rincón', 'FINALIZADO', '2025-11-04 01:16:24'),
(20, 20, 1, 'Jamundí', 'Buga', 'Tomás Rivas', 'FINALIZADO', '2025-11-04 01:16:24');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `administradores`
--
ALTER TABLE `administradores`
  ADD PRIMARY KEY (`usuario_id`);

--
-- Indices de la tabla `conductores`
--
ALTER TABLE `conductores`
  ADD PRIMARY KEY (`usuario_id`);

--
-- Indices de la tabla `pagos`
--
ALTER TABLE `pagos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_pagos_viaje` (`viaje_id`),
  ADD KEY `ix_pagos_pasajero` (`pasajero_id`),
  ADD KEY `ix_pagos_admin` (`admin_id`);

--
-- Indices de la tabla `pasajeros`
--
ALTER TABLE `pasajeros`
  ADD PRIMARY KEY (`usuario_id`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_usuarios_email` (`email`);

--
-- Indices de la tabla `viajes`
--
ALTER TABLE `viajes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ix_viajes_pasajero` (`pasajero_id`),
  ADD KEY `ix_viajes_conductor` (`conductor_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `pagos`
--
ALTER TABLE `pagos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT de la tabla `viajes`
--
ALTER TABLE `viajes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `administradores`
--
ALTER TABLE `administradores`
  ADD CONSTRAINT `fk_admins_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `conductores`
--
ALTER TABLE `conductores`
  ADD CONSTRAINT `fk_conductores_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `pagos`
--
ALTER TABLE `pagos`
  ADD CONSTRAINT `fk_pagos_admin` FOREIGN KEY (`admin_id`) REFERENCES `administradores` (`usuario_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pagos_pasajero` FOREIGN KEY (`pasajero_id`) REFERENCES `pasajeros` (`usuario_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pagos_viaje` FOREIGN KEY (`viaje_id`) REFERENCES `viajes` (`id`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `pasajeros`
--
ALTER TABLE `pasajeros`
  ADD CONSTRAINT `fk_pasajeros_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `viajes`
--
ALTER TABLE `viajes`
  ADD CONSTRAINT `fk_viajes_conductor` FOREIGN KEY (`conductor_id`) REFERENCES `conductores` (`usuario_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_viajes_pasajero` FOREIGN KEY (`pasajero_id`) REFERENCES `pasajeros` (`usuario_id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
