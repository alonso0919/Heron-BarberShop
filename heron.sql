-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 22-04-2026 a las 18:48:38
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `heron`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `carts`
--

CREATE TABLE `carts` (
  `id_cart` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `guest_session_id` varchar(64) DEFAULT NULL,
  `status` enum('active','ordered','expired','abandoned') NOT NULL DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `expires_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `carts`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cart_items`
--

CREATE TABLE `cart_items` (
  `id_item` int(11) NOT NULL,
  `cart_id` int(11) NOT NULL,
  `product_id` int(11) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_venta`
--

CREATE TABLE `detalle_venta` (
  `id_detalle` int(11) NOT NULL,
  `id_venta` int(11) NOT NULL,
  `id_producto` int(11) DEFAULT NULL,
  `nombre_producto` varchar(255) NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `detalle_venta`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `facturacion_clientes`
--

CREATE TABLE `facturacion_clientes` (
  `id_fiscal` int(11) NOT NULL,
  `id_usuario` int(11) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `rfc` varchar(20) NOT NULL,
  `razon_social` varchar(255) NOT NULL,
  `tax_zip_code` varchar(10) NOT NULL,
  `fiscal_regime` varchar(10) NOT NULL,
  `cfdi_use` varchar(10) NOT NULL,
  `validated_at` datetime DEFAULT NULL,
  `validation_payload` longtext DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `facturacion_clientes`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `facturas_emitidas`
--

CREATE TABLE `facturas_emitidas` (
  `id_factura` int(11) NOT NULL,
  `id_venta` int(11) NOT NULL,
  `id_usuario` int(11) DEFAULT NULL,
  `id_fiscal` int(11) DEFAULT NULL,
  `facturama_cfdi_id` varchar(100) DEFAULT NULL,
  `facturama_uuid` varchar(100) DEFAULT NULL,
  `serie` varchar(20) DEFAULT NULL,
  `folio` varchar(50) DEFAULT NULL,
  `status` enum('issued','canceled','error') NOT NULL DEFAULT 'issued',
  `request_payload` longtext DEFAULT NULL,
  `response_payload` longtext DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `facturas_emitidas`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `servicios`
--

CREATE TABLE `servicios` (
  `id_servicio` int(11) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `precio` decimal(10,2) NOT NULL,
  `duracion_min` int(11) NOT NULL DEFAULT 30,
  `imagen` varchar(255) DEFAULT NULL,
  `categoria` varchar(100) DEFAULT NULL,
  `destacado` tinyint(1) DEFAULT 0,
  `activo` tinyint(1) DEFAULT 1,
  `sat_product_code` varchar(20) NOT NULL DEFAULT '85121609',
  `sat_unit_code` varchar(10) NOT NULL DEFAULT 'E48',
  `sat_unit` varchar(50) NOT NULL DEFAULT 'Servicio',
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `servicios`
--

INSERT INTO `servicios` (`id_servicio`, `nombre`, `descripcion`, `precio`, `duracion_min`, `imagen`, `categoria`, `destacado`, `activo`, `sat_product_code`, `sat_unit_code`, `sat_unit`, `fecha_creacion`) VALUES
(1, 'Corte Clásico', 'Corte de cabello clásico para caballero. Lavado, corte a tijera y peinado incluidos.', 180.00, 30, 'images/ser.png', 'Cortes', 1, 1, '85121609', 'E48', 'Servicio', '2026-04-21 19:24:23'),
(2, 'Skin Fade', 'Degradado a piel con máquina y navaja, estilo moderno definido.', 220.00, 45, 'images/ser1.png', 'Cortes', 1, 1, '85121609', 'E48', 'Servicio', '2026-04-21 19:24:23'),
(3, 'Buzz Cut', 'Corte parejo a máquina (misma medida en toda la cabeza). Rápido y limpio.', 150.00, 20, 'images/ser.png', 'Cortes', 0, 1, '85121609', 'E48', 'Servicio', '2026-04-21 19:24:23'),
(4, 'Afeitado Clásico', 'Afeitado tradicional con navaja, toalla caliente y aceites.', 200.00, 30, 'images/ser1.png', 'Barba', 1, 1, '85121609', 'E48', 'Servicio', '2026-04-21 19:24:23'),
(5, 'Arreglo de Barba', 'Perfilado, recorte y acondicionado de barba.', 160.00, 25, 'images/ser3.png', 'Barba', 0, 1, '85121609', 'E48', 'Servicio', '2026-04-21 19:24:23'),
(6, 'Bigote', 'Perfilado y recorte de bigote.', 100.00, 15, 'images/ser3.png', 'Barba', 0, 1, '85121609', 'E48', 'Servicio', '2026-04-21 19:24:23'),
(7, 'Mascarilla Facial', 'Mascarilla detox con tratamiento hidratante y masaje facial.', 250.00, 40, 'images/ser3.png', 'Estética', 1, 1, '85121609', 'E48', 'Servicio', '2026-04-21 19:24:23'),
(8, 'Tinte / Coloración', 'Coloración completa con tintes profesionales.', 350.00, 60, 'images/ser.png', 'Estética', 0, 1, '85121609', 'E48', 'Servicio', '2026-04-21 19:24:23'),
(9, 'Corte + Barba', 'Paquete combinado: corte de cabello + arreglo de barba.', 300.00, 50, 'images/ser1.png', 'Paquetes', 1, 1, '85121609', 'E48', 'Servicio', '2026-04-21 19:24:23'),
(10, 'Corte + Barba + Facial', 'Paquete completo: corte + barba + mascarilla facial.', 480.00, 75, 'images/ser3.png', 'Paquetes', 1, 1, '85121609', 'E48', 'Servicio', '2026-04-21 19:24:23');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tickets`
--

CREATE TABLE `tickets` (
  `id_ticket` int(11) NOT NULL,
  `id_venta` int(11) NOT NULL,
  `numero_ticket` varchar(50) NOT NULL,
  `contenido` text NOT NULL,
  `fecha_generacion` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tickets`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id_user` int(11) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `direccion` text DEFAULT NULL,
  `edad` int(11) DEFAULT NULL,
  `rol` enum('cliente','admin') NOT NULL DEFAULT 'cliente',
  `fecha_registro` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ventas`
--

CREATE TABLE `ventas` (
  `id_venta` int(11) NOT NULL,
  `id_usuario` int(11) DEFAULT NULL,
  `nombre_cliente` varchar(255) NOT NULL,
  `email_cliente` varchar(255) NOT NULL,
  `telefono_cliente` varchar(20) DEFAULT NULL,
  `total` decimal(10,2) NOT NULL,
  `fecha_venta` timestamp NOT NULL DEFAULT current_timestamp(),
  `estado` enum('pendiente','completado','cancelado') NOT NULL DEFAULT 'pendiente',
  `conekta_order_id` varchar(100) DEFAULT NULL,
  `payment_status` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `ventas`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `webhook_eventos`
--

CREATE TABLE `webhook_eventos` (
  `id_evento` int(11) NOT NULL,
  `provider` varchar(50) NOT NULL DEFAULT 'conekta',
  `event_id` varchar(100) DEFAULT NULL,
  `event_type` varchar(100) DEFAULT NULL,
  `order_id` varchar(100) DEFAULT NULL,
  `payload` longtext DEFAULT NULL,
  `received_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `webhook_eventos`
--

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`id_cart`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `guest_session_id` (`guest_session_id`),
  ADD KEY `status` (`status`);

--
-- Indices de la tabla `cart_items`
--
ALTER TABLE `cart_items`
  ADD PRIMARY KEY (`id_item`),
  ADD KEY `cart_id` (`cart_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indices de la tabla `detalle_venta`
--
ALTER TABLE `detalle_venta`
  ADD PRIMARY KEY (`id_detalle`),
  ADD KEY `id_venta` (`id_venta`),
  ADD KEY `id_producto` (`id_producto`);

--
-- Indices de la tabla `facturacion_clientes`
--
ALTER TABLE `facturacion_clientes`
  ADD PRIMARY KEY (`id_fiscal`),
  ADD KEY `id_usuario` (`id_usuario`),
  ADD KEY `rfc` (`rfc`);

--
-- Indices de la tabla `facturas_emitidas`
--
ALTER TABLE `facturas_emitidas`
  ADD PRIMARY KEY (`id_factura`),
  ADD UNIQUE KEY `id_venta` (`id_venta`),
  ADD UNIQUE KEY `facturama_cfdi_id` (`facturama_cfdi_id`),
  ADD KEY `id_usuario` (`id_usuario`),
  ADD KEY `id_fiscal` (`id_fiscal`);

--
-- Indices de la tabla `servicios`
--
ALTER TABLE `servicios`
  ADD PRIMARY KEY (`id_servicio`);

--
-- Indices de la tabla `tickets`
--
ALTER TABLE `tickets`
  ADD PRIMARY KEY (`id_ticket`),
  ADD UNIQUE KEY `numero_ticket` (`numero_ticket`),
  ADD KEY `id_venta` (`id_venta`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indices de la tabla `ventas`
--
ALTER TABLE `ventas`
  ADD PRIMARY KEY (`id_venta`),
  ADD KEY `id_usuario` (`id_usuario`),
  ADD KEY `conekta_order_id` (`conekta_order_id`);

--
-- Indices de la tabla `webhook_eventos`
--
ALTER TABLE `webhook_eventos`
  ADD PRIMARY KEY (`id_evento`),
  ADD UNIQUE KEY `event_id` (`event_id`),
  ADD KEY `order_id` (`order_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `carts`
--
ALTER TABLE `carts`
  MODIFY `id_cart` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `cart_items`
--
ALTER TABLE `cart_items`
  MODIFY `id_item` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT de la tabla `detalle_venta`
--
ALTER TABLE `detalle_venta`
  MODIFY `id_detalle` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `facturacion_clientes`
--
ALTER TABLE `facturacion_clientes`
  MODIFY `id_fiscal` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `facturas_emitidas`
--
ALTER TABLE `facturas_emitidas`
  MODIFY `id_factura` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `servicios`
--
ALTER TABLE `servicios`
  MODIFY `id_servicio` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `tickets`
--
ALTER TABLE `tickets`
  MODIFY `id_ticket` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `ventas`
--
ALTER TABLE `ventas`
  MODIFY `id_venta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `webhook_eventos`
--
ALTER TABLE `webhook_eventos`
  MODIFY `id_evento` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `carts`
--
ALTER TABLE `carts`
  ADD CONSTRAINT `carts_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `usuarios` (`id_user`) ON DELETE SET NULL;

--
-- Filtros para la tabla `cart_items`
--
ALTER TABLE `cart_items`
  ADD CONSTRAINT `cart_items_ibfk_1` FOREIGN KEY (`cart_id`) REFERENCES `carts` (`id_cart`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `servicios` (`id_servicio`) ON DELETE SET NULL;

--
-- Filtros para la tabla `detalle_venta`
--
ALTER TABLE `detalle_venta`
  ADD CONSTRAINT `detalle_venta_ibfk_1` FOREIGN KEY (`id_venta`) REFERENCES `ventas` (`id_venta`) ON DELETE CASCADE,
  ADD CONSTRAINT `detalle_venta_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `servicios` (`id_servicio`) ON DELETE SET NULL;

--
-- Filtros para la tabla `facturacion_clientes`
--
ALTER TABLE `facturacion_clientes`
  ADD CONSTRAINT `fiscal_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_user`) ON DELETE SET NULL;

--
-- Filtros para la tabla `facturas_emitidas`
--
ALTER TABLE `facturas_emitidas`
  ADD CONSTRAINT `factura_ibfk_1` FOREIGN KEY (`id_venta`) REFERENCES `ventas` (`id_venta`) ON DELETE CASCADE,
  ADD CONSTRAINT `factura_ibfk_2` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_user`) ON DELETE SET NULL,
  ADD CONSTRAINT `factura_ibfk_3` FOREIGN KEY (`id_fiscal`) REFERENCES `facturacion_clientes` (`id_fiscal`) ON DELETE SET NULL;

--
-- Filtros para la tabla `tickets`
--
ALTER TABLE `tickets`
  ADD CONSTRAINT `tickets_ibfk_1` FOREIGN KEY (`id_venta`) REFERENCES `ventas` (`id_venta`) ON DELETE CASCADE;

--
-- Filtros para la tabla `ventas`
--
ALTER TABLE `ventas`
  ADD CONSTRAINT `ventas_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_user`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
