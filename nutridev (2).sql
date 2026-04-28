-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 28-04-2026 a las 06:03:51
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
-- Base de datos: `nutridev`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `carrito`
--

CREATE TABLE `carrito` (
  `id_carrito` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `id_producto` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL DEFAULT 1
) ENGINE=MyISAM DEFAULT CHARSET=utf32 COLLATE=utf32_spanish_ci;

--
-- Volcado de datos para la tabla `carrito`
--

INSERT INTO `carrito` (`id_carrito`, `id_usuario`, `id_producto`, `cantidad`) VALUES
(5, 10, 11, 1),
(6, 10, 18, 1),
(7, 10, 29, 1),
(8, 10, 20, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias`
--

CREATE TABLE `categorias` (
  `id_categoria` int(11) NOT NULL,
  `nombre_categoria` varchar(50) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf32 COLLATE=utf32_spanish_ci;

--
-- Volcado de datos para la tabla `categorias`
--

INSERT INTO `categorias` (`id_categoria`, `nombre_categoria`) VALUES
(1, 'Suplementos'),
(2, 'Snacks'),
(3, 'Cereales'),
(4, 'Smoothies'),
(5, 'Yogurts'),
(6, 'Frutos Secos'),
(7, 'Sopas'),
(8, 'Bebidas'),
(9, 'Deportistas'),
(10, 'Familia'),
(11, 'Bienestar'),
(12, 'Oficina');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalles_pedido`
--

CREATE TABLE `detalles_pedido` (
  `id_detalle` int(11) NOT NULL,
  `id_pedido` int(11) NOT NULL,
  `id_producto` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL DEFAULT 1,
  `precio_unitario` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf16 COLLATE=utf16_spanish_ci;

--
-- Volcado de datos para la tabla `detalles_pedido`
--

INSERT INTO `detalles_pedido` (`id_detalle`, `id_pedido`, `id_producto`, `cantidad`, `precio_unitario`) VALUES
(1, 1, 4, 1, 79900.00),
(2, 2, 11, 4, 25000.20);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pedidos`
--

CREATE TABLE `pedidos` (
  `id_pedido` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `fecha_pedido` datetime NOT NULL DEFAULT current_timestamp(),
  `total` decimal(10,2) NOT NULL,
  `estado` varchar(30) NOT NULL DEFAULT 'pendiente'
) ENGINE=MyISAM DEFAULT CHARSET=utf32 COLLATE=utf32_spanish_ci;

--
-- Volcado de datos para la tabla `pedidos`
--

INSERT INTO `pedidos` (`id_pedido`, `id_usuario`, `fecha_pedido`, `total`, `estado`) VALUES
(1, 8, '2026-04-27 17:20:44', 79900.00, 'pendiente'),
(2, 10, '2026-04-27 20:22:10', 100000.80, 'enviado');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id_producto` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `estado` enum('activo','inactivo') DEFAULT 'activo',
  `stock` int(11) DEFAULT NULL,
  `imagen` varchar(255) DEFAULT NULL,
  `id_categoria` int(11) NOT NULL,
  `fecha_creacion` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=utf32 COLLATE=utf32_spanish_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id_producto`, `nombre`, `precio`, `descripcion`, `estado`, `stock`, `imagen`, `id_categoria`, `fecha_creacion`) VALUES
(2, 'yogurt griego', 6.00, 'yogurt griego fresa alto en colageno', '', 5, NULL, 0, '2026-03-20 20:21:32'),
(4, 'Proteina Vegetal de Guisante 1kg', 79900.00, 'ProteÝna vegetal de alta calidad', 'activo', 100, 'suplemento1.png', 1, '2026-04-27 17:02:47'),
(5, 'Colageno Hidrolizado 300g', 69900.00, 'Colageno para articulaciones y piel', 'activo', 50, 'suplemento2.png', 1, '2026-04-27 17:02:47'),
(6, 'Vitamina C + Zinc 60 cßpsulas', 34900.00, 'Refuerza tu sistema inmune', 'activo', 200, 'suplemento3.png', 1, '2026-04-27 17:02:47'),
(7, 'Ashwagandha 90 cßpsulas', 49900.00, 'Adapt¾geno natural para reducir el estrÚs', 'activo', 150, 'suplemento4.png', 1, '2026-04-27 17:02:47'),
(8, 'Avena Hojuelas', 4200.20, 'Avena en hojuelas', 'activo', 10, '1777330199_cereales1.png', 3, '2026-04-27 17:49:59'),
(9, 'quinoa blanca', 18000.20, 'quinoa blanca', 'activo', 7, '1777330379_cereales2.png', 3, '2026-04-27 17:52:59'),
(10, 'arroz integral', 6990.20, 'arroz integral', 'activo', 14, '1777330470_cereales3.png', 3, '2026-04-27 17:54:30'),
(11, 'chia', 25000.20, 'chia', 'activo', 16, '1777330547_cereales4.png', 3, '2026-04-27 17:55:47'),
(12, 'Chips Manzana', 9500.20, 'Chips de manzanas', 'activo', 17, '1777337272_snaks1.png', 2, '2026-04-27 19:47:52'),
(13, 'Barra Granola', 56000.20, 'Barra de Granola', 'activo', 8, '1777337360_snaks2.png', 2, '2026-04-27 19:49:20'),
(14, 'Tortillas Integrales', 7000.20, 'Tortillas de harina de trigo integral', 'activo', 12, '1777337507_snaks3.png', 2, '2026-04-27 19:51:47'),
(15, 'Kale', 8000.20, 'Kale', 'activo', 3, '1777337671_snaks4.png', 2, '2026-04-27 19:54:31'),
(16, 'Red Smoothie', 14000.20, 'smoothie rojo mango+naranja+fresa', 'activo', 9, '1777337804_smoothie1.png', 4, '2026-04-27 19:56:44'),
(17, 'Batido Verde', 23000.20, 'Batido natural', 'activo', 6, '1777337889_smoothie2.png', 4, '2026-04-27 19:58:09'),
(18, 'Smoothie Arandanos', 78000.20, 'Batido de fruta triturado de arandanos', 'activo', 5, '1777338027_smoothie3.png', 4, '2026-04-27 20:00:27'),
(19, 'Strawberry Banana', 46000.20, 'Batido natural de fresa y banano', 'activo', 7, '1777338111_smoothie4.png', 4, '2026-04-27 20:01:51'),
(20, 'yogurt griego entero', 31000.20, 'yogurt girego entero natural sin dulce', 'activo', 15, '1777338234_yogurts1.png', 5, '2026-04-27 20:03:54'),
(21, 'Yogurt Mora', 3600.20, 'Yogurt natural de mora', 'activo', 17, '1777338312_yogurts2.png', 5, '2026-04-27 20:05:12'),
(22, 'Yogurt Fresa', 3700.20, 'Yogurt de fresa natural', 'activo', 19, '1777338399_yogurts3.png', 5, '2026-04-27 20:06:39'),
(23, 'Yogurt Griego Cereal', 7150.20, 'Yogurt griego con cereal', 'activo', 8, '1777338472_yogurts4.png', 5, '2026-04-27 20:07:52'),
(24, 'Almendra ', 29000.20, 'Almendra natural', 'activo', 15, '1777338604_frutossecos1.png', 6, '2026-04-27 20:10:04'),
(25, 'Nuez Nogal', 19500.20, 'Nuez del nogal con cascara ', 'activo', 3, '1777338720_frutossecos2.png', 6, '2026-04-27 20:12:00'),
(26, 'Mani sin sal', 9300.20, 'Mani sin sal', 'activo', 21, '1777338798_frutossecos3.png', 6, '2026-04-27 20:13:18'),
(27, 'Mix frutos secos', 26900.20, 'Mix de frutos secos', 'activo', 8, '1777338879_frutossecos4.png', 6, '2026-04-27 20:14:39'),
(28, 'Sopa Quinoa', 8100.20, 'Sopa de quinoa sin gluten', 'activo', 3, '1777338969_sopas1.png', 7, '2026-04-27 20:16:09'),
(29, 'Crema Zapallo', 33000.20, 'Crema de Zapallo', 'activo', 5, '1777339087_sopas2.png', 7, '2026-04-27 20:18:07'),
(30, 'Sopa Lentejas', 13000.20, 'Sopa de lentajas', 'activo', 11, '1777339202_sopas3.png', 7, '2026-04-27 20:20:02'),
(31, 'Sopa Pollo', 26000.20, 'Sopa de pollo', 'activo', 18, '1777339616_sopas4.png', 7, '2026-04-27 20:26:56'),
(32, 'Agua Coco', 18900.20, 'Agua de coco', 'activo', 14, '1777339739_bebidas1.png', 8, '2026-04-27 20:28:59'),
(33, 'Jugo Verde', 25000.20, 'Jugo verde expirulina, extracto de te verde, linaza, apio, espinaca, pepino, piña endulzado con estevia', 'activo', 10, '1777339864_bebidas2.png', 8, '2026-04-27 20:31:04'),
(34, 'Te negro', 24000.20, 'Te negro helado', 'activo', 13, '1777339972_bebidas3.png', 8, '2026-04-27 20:32:52'),
(35, 'Kombucha Frutos Rojos', 9000.20, 'Kombucha frutos rojos', 'activo', 15, '1777340049_bebidas4.png', 8, '2026-04-27 20:34:09'),
(36, 'Proteina Suero Leche', 112000.20, 'Proteina a base de suero de leche', 'activo', 5, '1777343108_deportistas1.png', 9, '2026-04-27 21:25:08'),
(37, 'Bebida Isotonic', 98900.20, 'Bebida hidratante isotonic', 'activo', 7, '1777343204_deportistas2.png', 9, '2026-04-27 21:26:44'),
(38, 'Gel energetica', 7400.20, 'Gel energetica Going', 'activo', 15, '1777343285_deportistas3.png', 9, '2026-04-27 21:28:05'),
(39, 'Proteina BiPro', 164000.20, 'Proteina BiPro', 'activo', 5, '1777343389_deportistas4.png', 9, '2026-04-27 21:29:49'),
(40, 'Aceite Coco', 43000.20, 'Aceite organico de coco', 'activo', 11, '1777343475_bienestar1.png', 11, '2026-04-27 21:31:15'),
(41, 'Manzanilla Pura ', 15000.20, 'Manzanilla pura', 'activo', 13, '1777343550_bienestar2.png', 11, '2026-04-27 21:32:30'),
(42, 'Superblinds Detox', 12000.20, 'Superblinds Detox verde', 'activo', 15, '1777343633_bienestar3.png', 11, '2026-04-27 21:33:53'),
(43, 'Miel Pura Cruda', 33000.20, 'Miel 100% Pura Cruda', 'activo', 23, '1777343714_bienestar4.png', 11, '2026-04-27 21:35:14'),
(44, 'Avena Manzana y arandanos', 28000.20, 'Avena quaker', 'activo', 17, '1777343850_familia1.png', 10, '2026-04-27 21:37:30'),
(45, 'Frutos Semillas', 38000.20, 'Mix de frutos y semillas origen nutritivo', 'activo', 9, '1777343929_familia2.png', 10, '2026-04-27 21:38:49'),
(46, 'Cereal Nutritivo Multi Granos ', 43000.20, 'Cereal nutritivo multi granos', 'activo', 18, '1777344020_familia3.png', 10, '2026-04-27 21:40:20'),
(47, 'Salitinas Integrales', 9300.20, 'Paquete de galletas saltinas integrales ', 'activo', 15, '1777344099_familia4.png', 10, '2026-04-27 21:41:39'),
(48, 'Chips Quinoa', 3500.20, 'Chips de quinoa', 'activo', 7, '1777344168_oficina1.png', 12, '2026-04-27 21:42:48'),
(49, 'Mix Mani Energetico', 8200.20, 'Snack mix de mani energetico', 'activo', 8, '1777344253_oficina2.png', 12, '2026-04-27 21:44:13'),
(50, 'Suero Arandanos', 26200.20, 'Suero de arandanos welchs', 'activo', 3, '1777344350_oficina3.png', 12, '2026-04-27 21:45:50'),
(51, 'Barra Proteina Chocolate ', 17850.20, 'Barra de proteina de chocolate bajo en azucar y grasa saturada ', 'activo', 20, '1777344465_oficina4.png', 12, '2026-04-27 21:47:45');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id_usuario` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(225) NOT NULL,
  `rol` varchar(20) NOT NULL DEFAULT 'usuario',
  `fecha_registro` datetime NOT NULL DEFAULT current_timestamp(),
  `foto` varchar(225) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf32 COLLATE=utf32_spanish_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id_usuario`, `nombre`, `email`, `password`, `rol`, `fecha_registro`, `foto`) VALUES
(10, 'Alejandro', 'alejandro16tamara@gmail.com', '$2y$10$EILCAzBTcEd8jWXGe62e3uzL9Wm2cy7b8wmOd/KHmQd3VTUvTlH.2', 'cliente', '2026-04-27 18:45:22', 'https://lh3.googleusercontent.com/a/ACg8ocLV9gDH9wtkiXjFa21CKe1xBOLnuWZKk2Fa_O2XK-DF9PRFIZ7B=s96-c'),
(9, 'facundo', 'facundo@gmail.com', '$2y$10$VourNOfkQ1l8TBHIgcH3aeOilW52lLcAat4hjaQ.N6RGFOCXzybsC', 'admin', '2026-04-19 21:12:18', ''),
(8, 'Sebastian', 'Sebastian@gmail.com', '$2y$10$9NrosYXW7W.kKaGOJlyVKuyD5oNFIeyiQAJQrA0qFrk/UsmmZNnbe', 'user', '2026-03-26 18:29:44', '1777334781_wp12349058-resident-evil-pc-wallpapers.jpg');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `carrito`
--
ALTER TABLE `carrito`
  ADD PRIMARY KEY (`id_carrito`),
  ADD KEY `id_producto` (`id_producto`),
  ADD KEY `id_usuario` (`id_usuario`);

--
-- Indices de la tabla `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`id_categoria`);

--
-- Indices de la tabla `detalles_pedido`
--
ALTER TABLE `detalles_pedido`
  ADD PRIMARY KEY (`id_detalle`);

--
-- Indices de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  ADD PRIMARY KEY (`id_pedido`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id_producto`),
  ADD KEY `id_categoria` (`id_categoria`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `carrito`
--
ALTER TABLE `carrito`
  MODIFY `id_carrito` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `categorias`
--
ALTER TABLE `categorias`
  MODIFY `id_categoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de la tabla `detalles_pedido`
--
ALTER TABLE `detalles_pedido`
  MODIFY `id_detalle` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `pedidos`
--
ALTER TABLE `pedidos`
  MODIFY `id_pedido` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id_producto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
