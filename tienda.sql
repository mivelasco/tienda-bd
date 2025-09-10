-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 11, 2025 at 12:47 AM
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
-- Database: `tienda`
--

-- --------------------------------------------------------

--
-- Table structure for table `categoria`
--

CREATE TABLE `categoria` (
  `id_categoria` int(11) NOT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `descripcion` text DEFAULT NULL,
  `id_categoria_padre` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categoria`
--

INSERT INTO `categoria` (`id_categoria`, `nombre`, `descripcion`, `id_categoria_padre`) VALUES
(1, 'Alimentos', 'Productos comestibles básicos', NULL),
(2, 'Bebidas', 'Todo tipo de bebidas', NULL),
(3, 'Frutas y Verduras', 'Productos frescos del campo', NULL),
(4, 'Lácteos', 'Leche y derivados', 1),
(5, 'Snacks', 'Comida rápida y empaques pequeños', 1),
(6, 'Carnes', 'Carne de res, cerdo y pollo', 1),
(7, 'Electrónica', 'Dispositivos electrónicos', NULL),
(8, 'Hogar', 'Productos para el hogar', NULL),
(9, 'Panadería', 'Panes, galletas y repostería', 1),
(10, 'Aseo', 'Productos de limpieza', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `cliente`
--

CREATE TABLE `cliente` (
  `id_cliente` int(11) NOT NULL,
  `nombre_cliente` varchar(100) DEFAULT NULL,
  `empresa` varchar(100) DEFAULT NULL,
  `correo` varchar(100) DEFAULT NULL,
  `direccion` varchar(150) DEFAULT NULL,
  `ciudad` varchar(50) DEFAULT NULL,
  `pais` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cliente`
--

INSERT INTO `cliente` (`id_cliente`, `nombre_cliente`, `empresa`, `correo`, `direccion`, `ciudad`, `pais`) VALUES
(1, 'Juan Alvarez', 'InnovaTech', 'juan@innovatech.com', 'Calle 5 #40-12', 'Bogotá', 'Colombia'),
(2, 'Marta Ruiz', 'AgroCol', 'marta@agrocol.com', 'Cra 22 #14-33', 'Medellín', 'Colombia'),
(3, 'Pedro Castillo', 'Construandes', 'pedro@construandes.com', 'Calle 80 #25-40', 'Cali', 'Colombia'),
(4, 'Ana Morales', 'TextilesSA', 'ana@textiles.com', 'Av. 30 #45-18', 'Bogotá', 'Colombia'),
(5, 'Luis Vargas', 'ColCafé', 'luis@colcafe.com', 'Cra 12 #60-22', 'Manizales', 'Colombia'),
(6, 'Claudia Reyes', 'Distribuciones Norte', 'claudia@dn.com', 'Calle 20 #11-50', 'Barranquilla', 'Colombia'),
(7, 'Ricardo López', 'TecnoPlus', 'ricardo@tecno.com', 'Av. Boyacá 120', 'Bogotá', 'Colombia'),
(8, 'Sandra Díaz', 'Mercados del Sur', 'sandra@mercados.com', 'Cra 10 #12-40', 'Cali', 'Colombia'),
(9, 'Fernando Gutiérrez', 'EnergíaYA', 'fernando@energia.com', 'Calle 100 #25-05', 'Cartagena', 'Colombia'),
(10, 'Patricia Mendoza', 'Alimentos Express', 'patricia@alimentos.com', 'Cra 15 #33-22', 'Medellín', 'Colombia');

-- --------------------------------------------------------

--
-- Table structure for table `compra`
--

CREATE TABLE `compra` (
  `id_compra` int(11) NOT NULL,
  `id_cliente` int(11) DEFAULT NULL,
  `id_empleado` int(11) DEFAULT NULL,
  `precio_total` decimal(12,2) DEFAULT NULL,
  `fecha_compra` date DEFAULT NULL,
  `detalles_envio` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `compra`
--

INSERT INTO `compra` (`id_compra`, `id_cliente`, `id_empleado`, `precio_total`, `fecha_compra`, `detalles_envio`) VALUES
(1, 1, 2, 25.50, '2025-09-01', 'Envío estándar'),
(2, 2, 3, 40.00, '2025-09-02', 'Entrega rápida'),
(3, 3, 1, 1200.00, '2025-09-02', 'Entrega especial'),
(4, 4, 4, 18.30, '2025-09-03', 'Envío estándar'),
(5, 5, 5, 35.00, '2025-09-04', 'Entrega rápida'),
(6, 6, 6, 22.00, '2025-09-05', 'Envío estándar'),
(7, 7, 2, 75.50, '2025-09-06', 'Entrega inmediata'),
(8, 8, 3, 12.00, '2025-09-06', 'Envío estándar'),
(9, 9, 4, 65.00, '2025-09-07', 'Entrega rápida'),
(10, 10, 5, 95.80, '2025-09-08', 'Envío especial');

-- --------------------------------------------------------

--
-- Table structure for table `detalle_compra`
--

CREATE TABLE `detalle_compra` (
  `id_detalle` int(11) NOT NULL,
  `id_compra` int(11) DEFAULT NULL,
  `id_producto` int(11) DEFAULT NULL,
  `precio_unitario` decimal(10,2) DEFAULT NULL,
  `cantidad` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `detalle_compra`
--

INSERT INTO `detalle_compra` (`id_detalle`, `id_compra`, `id_producto`, `precio_unitario`, `cantidad`) VALUES
(1, 1, 1, 4.50, 2),
(2, 1, 3, 2.80, 3),
(3, 2, 2, 3.00, 5),
(4, 2, 5, 5.20, 4),
(5, 3, 8, 1200.00, 1),
(6, 4, 10, 3.80, 3),
(7, 5, 7, 15.00, 2),
(8, 6, 6, 4.00, 5),
(9, 7, 4, 6.50, 6),
(10, 8, 9, 12.00, 1),
(11, 9, 2, 3.00, 10),
(12, 10, 1, 4.50, 5);

-- --------------------------------------------------------

--
-- Table structure for table `empleado`
--

CREATE TABLE `empleado` (
  `id_empleado` int(11) NOT NULL,
  `nombres` varchar(50) DEFAULT NULL,
  `apellidos` varchar(50) DEFAULT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `direccion` varchar(150) DEFAULT NULL,
  `ciudad` varchar(50) DEFAULT NULL,
  `pais` varchar(50) DEFAULT NULL,
  `id_supervisor` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `empleado`
--

INSERT INTO `empleado` (`id_empleado`, `nombres`, `apellidos`, `fecha_nacimiento`, `direccion`, `ciudad`, `pais`, `id_supervisor`) VALUES
(1, 'Santiago', 'Pérez', '1980-05-10', 'Calle 10 #45-23', 'Popayán', 'Colombia', NULL),
(2, 'Miguel', 'Velasco', '1985-08-20', 'Cra 15 #12-30', 'Popayán', 'Colombia', 1),
(3, 'Andrés', 'García', '1990-03-15', 'Av. Caracas 90', 'Bogotá', 'Colombia', 1),
(4, 'Laura', 'Ramirez', '1992-09-05', 'Calle 25 #14-11', 'Cali', 'Colombia', 2),
(5, 'Felipe', 'Martínez', '1987-12-01', 'Calle 50 #30-21', 'Bogotá', 'Colombia', 1),
(6, 'Diana', 'Lara', '1995-11-25', 'Cra 8 #45-17', 'Medellín', 'Colombia', 2),
(7, 'Camilo', 'Torres', '1983-06-18', 'Calle 60 #10-40', 'Cali', 'Colombia', 1),
(8, 'Sofía', 'Gómez', '1998-01-09', 'Calle 12 #8-23', 'Barranquilla', 'Colombia', 3),
(9, 'Jorge', 'Rodríguez', '1982-02-14', 'Av. Boyacá 120', 'Bogotá', 'Colombia', 1),
(10, 'Paula', 'Ríos', '1993-07-07', 'Calle 100 #12-05', 'Cartagena', 'Colombia', 5);

-- --------------------------------------------------------

--
-- Table structure for table `producto`
--

CREATE TABLE `producto` (
  `id_producto` int(11) NOT NULL,
  `nombre_producto` varchar(100) DEFAULT NULL,
  `id_categoria` int(11) DEFAULT NULL,
  `cantidad_por_unidad` varchar(50) DEFAULT NULL,
  `precio_unitario` decimal(10,2) DEFAULT NULL,
  `unidades_en_stock` int(11) DEFAULT NULL,
  `descontinuado` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `producto`
--

INSERT INTO `producto` (`id_producto`, `nombre_producto`, `id_categoria`, `cantidad_por_unidad`, `precio_unitario`, `unidades_en_stock`, `descontinuado`) VALUES
(1, 'Manzanas', 3, '1 kg', 4.50, 100, 1),
(2, 'Plátanos', 3, '1 kg', 3.00, 120, 1),
(3, 'Leche Entera', 4, '1 litro', 2.80, 80, 0),
(4, 'Queso Mozzarella', 4, '500 g', 6.50, 50, 0),
(5, 'Galletas de Chocolate', 9, 'Caja de 12', 5.20, 60, 0),
(6, 'Jugo de Naranja', 2, '1 litro', 4.00, 90, 0),
(7, 'Pollo Entero', 6, '2 kg', 15.00, 40, 0),
(8, 'Televisor LED 40\"', 7, 'Unidad', 1200.00, 10, 0),
(9, 'Detergente en Polvo', 10, '2 kg', 12.00, 70, 0),
(10, 'Pan Integral', 9, 'Paquete de 10', 3.80, 50, 1),
(11, 'Arroz Blanco', 1, '1 kg', 4.20, 100, 1),
(12, 'Papas Fritas', 5, 'Bolsa 200g', 5.50, 200, 1),
(13, 'Lentejas', 1, '1 kg', 3.60, 150, 1),
(14, 'Chocolatina', 5, 'Unidad 50g', 4.00, 300, 1),
(15, 'Harina de Trigo', 1, '1 kg', 3.90, 100, 1),
(16, 'Aceite Vegetal', 1, '1 litro', 5.50, 80, 1),
(17, 'Sal Refinada', 1, '1 kg', 2.00, 200, 0),
(18, 'Galletas de Vainilla', 5, 'Caja 10', 4.20, 120, 1),
(19, 'Nachos con Queso', 5, 'Bolsa 150g', 6.00, 90, 1),
(20, 'Palomitas de Maíz', 5, 'Bolsa 100g', 3.80, 150, 0),
(21, 'Peras', 3, '1 kg', 4.00, 90, 1),
(22, 'Uvas', 3, '500 g', 5.20, 70, 1),
(23, 'Mangos', 3, '1 kg', 6.00, 60, 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categoria`
--
ALTER TABLE `categoria`
  ADD PRIMARY KEY (`id_categoria`),
  ADD KEY `id_categoria_padre` (`id_categoria_padre`);

--
-- Indexes for table `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`id_cliente`);

--
-- Indexes for table `compra`
--
ALTER TABLE `compra`
  ADD PRIMARY KEY (`id_compra`),
  ADD KEY `id_cliente` (`id_cliente`),
  ADD KEY `id_empleado` (`id_empleado`);

--
-- Indexes for table `detalle_compra`
--
ALTER TABLE `detalle_compra`
  ADD PRIMARY KEY (`id_detalle`),
  ADD KEY `id_compra` (`id_compra`),
  ADD KEY `id_producto` (`id_producto`);

--
-- Indexes for table `empleado`
--
ALTER TABLE `empleado`
  ADD PRIMARY KEY (`id_empleado`),
  ADD KEY `id_supervisor` (`id_supervisor`);

--
-- Indexes for table `producto`
--
ALTER TABLE `producto`
  ADD PRIMARY KEY (`id_producto`),
  ADD KEY `id_categoria` (`id_categoria`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categoria`
--
ALTER TABLE `categoria`
  MODIFY `id_categoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `cliente`
--
ALTER TABLE `cliente`
  MODIFY `id_cliente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `compra`
--
ALTER TABLE `compra`
  MODIFY `id_compra` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `detalle_compra`
--
ALTER TABLE `detalle_compra`
  MODIFY `id_detalle` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `empleado`
--
ALTER TABLE `empleado`
  MODIFY `id_empleado` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `producto`
--
ALTER TABLE `producto`
  MODIFY `id_producto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `categoria`
--
ALTER TABLE `categoria`
  ADD CONSTRAINT `categoria_ibfk_1` FOREIGN KEY (`id_categoria_padre`) REFERENCES `categoria` (`id_categoria`);

--
-- Constraints for table `compra`
--
ALTER TABLE `compra`
  ADD CONSTRAINT `compra_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`),
  ADD CONSTRAINT `compra_ibfk_2` FOREIGN KEY (`id_empleado`) REFERENCES `empleado` (`id_empleado`);

--
-- Constraints for table `detalle_compra`
--
ALTER TABLE `detalle_compra`
  ADD CONSTRAINT `detalle_compra_ibfk_1` FOREIGN KEY (`id_compra`) REFERENCES `compra` (`id_compra`),
  ADD CONSTRAINT `detalle_compra_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id_producto`);

--
-- Constraints for table `empleado`
--
ALTER TABLE `empleado`
  ADD CONSTRAINT `empleado_ibfk_1` FOREIGN KEY (`id_supervisor`) REFERENCES `empleado` (`id_empleado`);

--
-- Constraints for table `producto`
--
ALTER TABLE `producto`
  ADD CONSTRAINT `producto_ibfk_1` FOREIGN KEY (`id_categoria`) REFERENCES `categoria` (`id_categoria`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
