DROP DATABASE IF EXISTS Eón_DB;
CREATE DATABASE Eón_DB CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE Eón_DB;

CREATE DATABASE IF NOT EXISTS eon_ecommerce
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE eon_ecommerce;


CREATE TABLE roles (
  id_rol INT NOT NULL AUTO_INCREMENT,
  name VARCHAR(50) NOT NULL,
  PRIMARY KEY (id_rol)
) ENGINE=InnoDB;

CREATE TABLE users (
  id_usuario INT NOT NULL AUTO_INCREMENT,
  nombre VARCHAR(100) NOT NULL,
  correo VARCHAR(150) NOT NULL UNIQUE,
  contrasena VARCHAR(255) NOT NULL,
  fecha_registro DATETIME NOT NULL,
  id_rol INT NOT NULL,
  activo TINYINT(1) NOT NULL DEFAULT 1,
  imagen MEDIUMTEXT,
  PRIMARY KEY (id_usuario),
  CONSTRAINT fk_users_rol FOREIGN KEY (id_rol) REFERENCES roles (id_rol)
) ENGINE=InnoDB;

CREATE TABLE vendedores (
  id_vendedor INT NOT NULL AUTO_INCREMENT,
  id_usuario INT NOT NULL,
  nombre_emprendimiento VARCHAR(150) NOT NULL,
  telefono VARCHAR(25) NOT NULL,
  logo MEDIUMTEXT,
  PRIMARY KEY (id_vendedor),
  CONSTRAINT fk_vendedores_usuario FOREIGN KEY (id_usuario) REFERENCES users (id_usuario)
) ENGINE=InnoDB;

CREATE TABLE compradores (
  id_comprador INT NOT NULL AUTO_INCREMENT,
  id_usuario INT NOT NULL,
  apellido VARCHAR(100) NOT NULL,
  PRIMARY KEY (id_comprador),
  CONSTRAINT fk_compradores_usuario FOREIGN KEY (id_usuario) REFERENCES users (id_usuario)
) ENGINE=InnoDB;

CREATE TABLE categoria (
  id_categoria INT NOT NULL AUTO_INCREMENT,
  nombre_categoria VARCHAR(100) NOT NULL,
  descripcion TEXT,
  imagen MEDIUMTEXT,
  PRIMARY KEY (id_categoria)
) ENGINE=InnoDB;

CREATE TABLE productos (
  id_producto INT NOT NULL AUTO_INCREMENT,
  id_vendedor INT NOT NULL,
  nombre_producto VARCHAR(150) NOT NULL,
  descripcion TEXT,
  precio DECIMAL(10, 2) NOT NULL,
  id_categoria INT NOT NULL,
  imagen MEDIUMTEXT,
  PRIMARY KEY (id_producto),
  CONSTRAINT fk_productos_vendedor FOREIGN KEY (id_vendedor) REFERENCES vendedores (id_vendedor),
  CONSTRAINT fk_productos_categoria FOREIGN KEY (id_categoria) REFERENCES categoria (id_categoria)
) ENGINE=InnoDB;

CREATE TABLE inventario (
  id_inventario INT NOT NULL AUTO_INCREMENT,
  id_producto INT NOT NULL,
  stock INT NOT NULL DEFAULT 0,
  ubicacion_bodega VARCHAR(150),
  PRIMARY KEY (id_inventario),
  CONSTRAINT fk_inventario_producto FOREIGN KEY (id_producto) REFERENCES productos (id_producto)
) ENGINE=InnoDB;

CREATE TABLE metodos_pago (
  id_metodo INT NOT NULL AUTO_INCREMENT,
  nombre_metodo VARCHAR(100) NOT NULL,
  descripcion TEXT,
  icono MEDIUMTEXT,
  PRIMARY KEY (id_metodo)
) ENGINE=InnoDB;

CREATE TABLE cupones (
  id_cupon INT NOT NULL AUTO_INCREMENT,
  codigo VARCHAR(50) NOT NULL UNIQUE,
  descuento_porcentaje INT NOT NULL,
  activo TINYINT(1) NOT NULL DEFAULT 1,
  banner MEDIUMTEXT,
  PRIMARY KEY (id_cupon)
) ENGINE=InnoDB;

CREATE TABLE direcciones (
  id_direccion INT NOT NULL AUTO_INCREMENT,
  id_usuario INT NOT NULL,
  calle VARCHAR(200) NOT NULL,
  ciudad VARCHAR(100) NOT NULL,
  codigo_postal VARCHAR(20) NOT NULL,
  pais VARCHAR(100) NOT NULL,
  PRIMARY KEY (id_direccion),
  CONSTRAINT fk_direcciones_usuario FOREIGN KEY (id_usuario) REFERENCES users (id_usuario)
) ENGINE=InnoDB;

CREATE TABLE pedidos (
  id_pedido INT NOT NULL AUTO_INCREMENT,
  id_comprador INT NOT NULL,
  fecha_pedido DATETIME NOT NULL,
  estado VARCHAR(50) NOT NULL,
  id_direccion INT NOT NULL,
  total DECIMAL(10, 2) NOT NULL,
  PRIMARY KEY (id_pedido),
  CONSTRAINT fk_pedidos_comprador FOREIGN KEY (id_comprador) REFERENCES compradores (id_comprador),
  CONSTRAINT fk_pedidos_direccion FOREIGN KEY (id_direccion) REFERENCES direcciones (id_direccion)
) ENGINE=InnoDB;

CREATE TABLE detalles_pedido (
  id_detalle_pedido INT NOT NULL AUTO_INCREMENT,
  id_pedido INT NOT NULL,
  id_producto INT NOT NULL,
  cantidad INT NOT NULL,
  precio_unitario DECIMAL(10, 2) NOT NULL,
  PRIMARY KEY (id_detalle_pedido),
  CONSTRAINT fk_detalles_pedido FOREIGN KEY (id_pedido) REFERENCES pedidos (id_pedido),
  CONSTRAINT fk_detalles_producto FOREIGN KEY (id_producto) REFERENCES productos (id_producto)
) ENGINE=InnoDB;

CREATE TABLE historial_pagos (
  id_historial INT NOT NULL AUTO_INCREMENT,
  id_pedido INT NOT NULL,
  id_metodo INT NOT NULL,
  monto_pagado DECIMAL(10, 2) NOT NULL,
  fecha_pago DATETIME NOT NULL,
  estado_pago VARCHAR(50) NOT NULL,
  PRIMARY KEY (id_historial),
  CONSTRAINT fk_pagos_pedido FOREIGN KEY (id_pedido) REFERENCES pedidos (id_pedido),
  CONSTRAINT fk_pagos_metodo FOREIGN KEY (id_metodo) REFERENCES metodos_pago (id_metodo)
) ENGINE=InnoDB;

CREATE TABLE envios (
  id_envio INT NOT NULL AUTO_INCREMENT,
  id_pedido INT NOT NULL,
  empresa_envio VARCHAR(100) NOT NULL,
  numero_guia VARCHAR(100) NOT NULL,
  estado_envio VARCHAR(50) NOT NULL,
  PRIMARY KEY (id_envio),
  CONSTRAINT fk_envios_pedido FOREIGN KEY (id_pedido) REFERENCES pedidos (id_pedido)
) ENGINE=InnoDB;

CREATE TABLE facturas (
  id_factura INT NOT NULL AUTO_INCREMENT,
  id_pedido INT NOT NULL,
  fecha_emision DATETIME NOT NULL,
  monto_total DECIMAL(10, 2) NOT NULL,
  codigo_qr MEDIUMTEXT,
  PRIMARY KEY (id_factura),
  CONSTRAINT fk_facturas_pedido FOREIGN KEY (id_pedido) REFERENCES pedidos (id_pedido)
) ENGINE=InnoDB;

CREATE TABLE valoracion (
  id_valoracion INT NOT NULL AUTO_INCREMENT,
  id_comprador INT NOT NULL,
  id_producto INT NOT NULL,
  calificacion TINYINT NOT NULL,
  comentario TEXT,
  fecha DATETIME NOT NULL,
  PRIMARY KEY (id_valoracion),
  CONSTRAINT fk_valoracion_comprador FOREIGN KEY (id_comprador) REFERENCES compradores (id_comprador),
  CONSTRAINT fk_valoracion_producto FOREIGN KEY (id_producto) REFERENCES productos (id_producto)
) ENGINE=InnoDB;

CREATE TABLE carrito (
  id_carrito INT NOT NULL AUTO_INCREMENT,
  id_comprador INT NOT NULL,
  fecha_creacion DATETIME NOT NULL,
  PRIMARY KEY (id_carrito),
  CONSTRAINT fk_carrito_comprador FOREIGN KEY (id_comprador) REFERENCES compradores (id_comprador)
) ENGINE=InnoDB;

CREATE TABLE carrito_detalles (
  id_detalle_carrito INT NOT NULL AUTO_INCREMENT,
  id_carrito INT NOT NULL,
  id_producto INT NOT NULL,
  cantidad INT NOT NULL,
  PRIMARY KEY (id_detalle_carrito),
  CONSTRAINT fk_carrito_detalles_carrito FOREIGN KEY (id_carrito) REFERENCES carrito (id_carrito),
  CONSTRAINT fk_carrito_detalles_producto FOREIGN KEY (id_producto) REFERENCES productos (id_producto)
) ENGINE=InnoDB;

CREATE TABLE favoritos (
  id_favorito INT NOT NULL AUTO_INCREMENT,
  id_comprador INT NOT NULL,
  id_producto INT NOT NULL,
  PRIMARY KEY (id_favorito),
  CONSTRAINT fk_favoritos_comprador FOREIGN KEY (id_comprador) REFERENCES compradores (id_comprador),
  CONSTRAINT fk_favoritos_producto FOREIGN KEY (id_producto) REFERENCES productos (id_producto)
) ENGINE=InnoDB;


INSERT INTO roles (id_rol, name) VALUES
(1, 'admin'),
(2, 'vendedor'),
(3, 'cliente');

INSERT INTO users (id_usuario, nombre, correo, contrasena, fecha_registro, id_rol, activo, imagen) VALUES
(1, 'Administrador Eón', 'admin@eon.com', '$2a$10$rdUsFH95ZJB/D2ABDr7V1uOayxgWY6enVYpmVgbOheKa6r/sC1kbe', '2026-12-02 17:43:52', 1, 1, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxMDAiIGhlaWdodD0iMTAwIj48cmVjdCB3aWR0aD0iMTAwIiBoZWlnaHQ9IjEwMCIgZmlsbD0iIzFlMjkzYiIvPjx0ZXh0IHg9IjUwIiB5PSI2MiIgZm9udC1mYW1pbHk9InNhbnMtc2VyaWYiIGZvbnQtc2l6ZT0iMzYiIGZpbGw9IiNmZmYiIHRleHQtYW5jaG9yPSJtaWRkbGUiPkFFPC90ZXh0Pjwvc3ZnPg=='),
(2, 'María', 'emaria@eon.com', '$2a$10$1bOSvBGp7avvwNex0M/e6Oh0qvz/jtn.aO0hBnd3Y7yVqu3SMx9k6', '2026-12-02 17:45:32', 2, 1, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxMDAiIGhlaWdodD0iMTAwIj48cmVjdCB3aWR0aD0iMTAwIiBoZWlnaHQ9IjEwMCIgZmlsbD0iI2RiMjc3NyIvPjx0ZXh0IHg9IjUwIiB5PSI2MiIgZm9udC1mYW1pbHk9InNhbnMtc2VyaWYiIGZvbnQtc2l6ZT0iNDAiIGZpbGw9IiNmZmYiIHRleHQtYW5jaG9yPSJtaWRkbGUiPk08L3RleHQ+PC9zdmc+'),
(3, 'Laura', 'claurag@eon.com', '$2a$10$vCn27fE0RC.WqwVrKmTO.ufimIEJ3qIvO20YezFCiZvPFH6JVaFli', '2026-12-02 17:45:32', 3, 1, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxMDAiIGhlaWdodD0iMTAwIj48cmVjdCB3aWR0aD0iMTAwIiBoZWlnaHQ9IjEwMCIgZmlsbD0iIzdiMmNiZiIvPjx0ZXh0IHg9IjUwIiB5PSI2MiIgZm9udC1mYW1pbHk9InNhbnMtc2VyaWYiIGZvbnQtc2l6ZT0iNDAiIGZpbGw9IiNmZmYiIHRleHQtYW5jaG9yPSJtaWRkbGUiPkw8L3RleHQ+PC9zdmc+'),
(4, 'Juanito', 'Chapst@gmail.com', '$2b$10$6DsV57/x2SYrl9ajA83cl.vOQ42ppNIIFl2.Ple8v6qv0Hec6xO/6', '2026-12-03 01:51:11', 3, 1, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxMDAiIGhlaWdodD0iMTAwIj48cmVjdCB3aWR0aD0iMTAwIiBoZWlnaHQ9IjEwMCIgZmlsbD0iIzI1NjNlYiIvPjx0ZXh0IHg9IjUwIiB5PSI2MiIgZm9udC1mYW1pbHk9InNhbnMtc2VyaWYiIGZvbnQtc2l6ZT0iNDAiIGZpbGw9IiNmZmYiIHRleHQtYW5jaG9yPSJtaWRkbGUiPko8L3RleHQ+PC9zdmc+'),
(5, 'PEPE', 'Danian22t@gmail.com', '$2b$10$Taxn5Z1V75JG/Gd7fjldd.K70z/h3KqmQKuf/Dp9lqYVouRMZZo9q', '2026-12-03 01:56:17', 3, 1, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxMDAiIGhlaWdodD0iMTAwIj48cmVjdCB3aWR0aD0iMTAwIiBoZWlnaHQ9IjEwMCIgZmlsbD0iIzA1OTY2OSIvPjx0ZXh0IHg9IjUwIiB5PSI2MiIgZm9udC1mYW1pbHk9InNhbnMtc2VyaWYiIGZvbnQtc2l6ZT0iNDAiIGZpbGw9IiNmZmYiIHRleHQtYW5jaG9yPSJtaWRkbGUiPlA8L3RleHQ+PC9zdmc+'),
(6, 'Dayana ', 'Dayanita@gamail.com', '$2b$10$lHm.EaxMl/NRM9cz9Fs36upvvHRE15oano5m75ulokHDjX/un0kvi', '2026-12-03 02:28:14', 3, 1, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxMDAiIGhlaWdodD0iMTAwIj48cmVjdCB3aWR0aD0iMTAwIiBoZWlnaHQ9IjEwMCIgZmlsbD0iI2Q5NzcwNiIvPjx0ZXh0IHg9IjUwIiB5PSI2MiIgZm9udC1mYW1pbHk9InNhbnMtc2VyaWYiIGZvbnQtc2l6ZT0iNDAiIGZpbGw9IiNmZmYiIHRleHQtYW5jaG9yPSJtaWRkbGUiPkQ8L3RleHQ+PC9zdmc+'),
(7, 'Diana', 'roaDan@gmail.com', '$2b$10$hAXTQg/wAgbNkGX8UOz1suu2DV1NoHERbGBWbesarjPcJnIsJ7pOC', '2026-12-03 02:35:42', 3, 1, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxMDAiIGhlaWdodD0iMTAwIj48cmVjdCB3aWR0aD0iMTAwIiBoZWlnaHQ9IjEwMCIgZmlsbD0iIzBkOTQ4OCIvPjx0ZXh0IHg9IjUwIiB5PSI2MiIgZm9udC1mYW1pbHk9InNhbnMtc2VyaWYiIGZvbnQtc2l6ZT0iNDAiIGZpbGw9IiNmZmYiIHRleHQtYW5jaG9yPSJtaWRkbGUiPkQ8L3RleHQ+PC9zdmc+'),
(8, 'Sandra', 'Sandra_q12@gmail.com', '$2b$10$0do3OSUlp4ySWRhHUN1hXehtwH0sKqsXrjaaHm.PLHdYp2wjLS3D2', '2026-12-03 03:01:36', 3, 1, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxMDAiIGhlaWdodD0iMTAwIj48cmVjdCB3aWR0aD0iMTAwIiBoZWlnaHQ9IjEwMCIgZmlsbD0iI2RjMjYyNiIvPjx0ZXh0IHg9IjUwIiB5PSI2MiIgZm9udC1mYW1pbHk9InNhbnMtc2VyaWYiIGZvbnQtc2l6ZT0iNDAiIGZpbGw9IiNmZmYiIHRleHQtYW5jaG9yPSJtaWRkbGUiPlM8L3RleHQ+PC9zdmc+'),
(9, 'ayo', 'ayo@gmail.com', '$2a$10$O/lO7mcDZdoRcHgi7bjhQedTwRmOD/8uXgZaSTS2OLoXtS4A3IiHi', '2026-12-06 23:17:46', 3, 1, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxMDAiIGhlaWdodD0iMTAwIj48cmVjdCB3aWR0aD0iMTAwIiBoZWlnaHQ9IjEwMCIgZmlsbD0iIzRmNDZlNSIvPjx0ZXh0IHg9IjUwIiB5PSI2MiIgZm9udC1mYW1pbHk9InNhbnMtc2VyaWYiIGZvbnQtc2l6ZT0iNDAiIGZpbGw9IiNmZmYiIHRleHQtYW5jaG9yPSJtaWRkbGUiPkE8L3RleHQ+PC9zdmc+'),
(10, 'Andrea Camargo', 'Andrwuw232@gmail.com', '$2a$10$QOSqtZanmspaE9WwrTm0qu99AxbUO.oEC5vW95AdQVGxjz0EeW/zK', '2026-12-07 02:43:40', 3, 1, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxMDAiIGhlaWdodD0iMTAwIj48cmVjdCB3aWR0aD0iMTAwIiBoZWlnaHQ9IjEwMCIgZmlsbD0iIzkzMzNlYSIvPjx0ZXh0IHg9IjUwIiB5PSI2MiIgZm9udC1mYW1pbHk9InNhbnMtc2VyaWYiIGZvbnQtc2l6ZT0iMzYiIGZpbGw9IiNmZmYiIHRleHQtYW5jaG9yPSJtaWRkbGUiPkFDPC90ZXh0Pjwvc3ZnPg=='),
(11, 'Danna', 'Dannnaiia@gmail.com', '$2a$10$dPRRXZ3NsF2c.ftm4DDsqexgo2UoLtb1/dbwXRBcY.vAA/5vrNWNG', '2026-12-07 02:53:52', 3, 1, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxMDAiIGhlaWdodD0iMTAwIj48cmVjdCB3aWR0aD0iMTAwIiBoZWlnaHQ9IjEwMCIgZmlsbD0iI2UxMWQ0OCIvPjx0ZXh0IHg9IjUwIiB5PSI2MiIgZm9udC1mYW1pbHk9InNhbnMtc2VyaWYiIGZvbnQtc2l6ZT0iNDAiIGZpbGw9IiNmZmYiIHRleHQtYW5jaG9yPSJtaWRkbGUiPkQ8L3RleHQ+PC9zdmc+'),
(12, 'Daniel', 'Danny@outlook.com', '$2a$10$5HdR7j0Mp17h8c1slaw09enANseAcy2aMknTm4ZHQNODmE.tYI8kC', '2026-12-07 05:02:07', 2, 1, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxMDAiIGhlaWdodD0iMTAwIj48cmVjdCB3aWR0aD0iMTAwIiBoZWlnaHQ9IjEwMCIgZmlsbD0iIzAyODRjNyIvPjx0ZXh0IHg9IjUwIiB5PSI2MiIgZm9udC1mYW1pbHk9InNhbnMtc2VyaWYiIGZvbnQtc2l6ZT0iNDAiIGZpbGw9IiNmZmYiIHRleHQtYW5jaG9yPSJtaWRkbGUiPkQ8L3RleHQ+PC9zdmc+'),
(13, 'Mario', 'Mario@gmail.com', '$2a$10$YOLuzFvlGwt1cFhxXO0lmeemECxMhb4dVsVDhhC23aFobby.vFM/K', '2026-12-07 05:03:57', 3, 1, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxMDAiIGhlaWdodD0iMTAwIj48cmVjdCB3aWR0aD0iMTAwIiBoZWlnaHQ9IjEwMCIgZmlsbD0iIzE2YTM0YSIvPjx0ZXh0IHg9IjUwIiB5PSI2MiIgZm9udC1mYW1pbHk9InNhbnMtc2VyaWYiIGZvbnQtc2l6ZT0iNDAiIGZpbGw9IiNmZmYiIHRleHQtYW5jaG9yPSJtaWRkbGUiPk08L3RleHQ+PC9zdmc+'),
(14, 'roxxo', 'rozobarretodanielalejandro@gmail.com', '$2a$10$jXTjgZAmgi7Cgo4HYMj/hOsOiiTCih.8TLwmVDUe2U9k.Lk9OY16u', '2026-12-07 16:29:25', 2, 1, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxMDAiIGhlaWdodD0iMTAwIj48cmVjdCB3aWR0aD0iMTAwIiBoZWlnaHQ9IjEwMCIgZmlsbD0iIzMzNDE1NSIvPjx0ZXh0IHg9IjUwIiB5PSI2MiIgZm9udC1mYW1pbHk9InNhbnMtc2VyaWYiIGZvbnQtc2l6ZT0iNDAiIGZpbGw9IiNmZmYiIHRleHQtYW5jaG9yPSJtaWRkbGUiPlI8L3RleHQ+PC9zdmc+'),
(15, 'daniel', 'roxxodaniel@gmail.com', '$2a$10$g9CvOWsA2tgzI0tQ0kVGNuu7I5OxTlktcWTu8n5svsIe.KdqJn9My', '2026-12-07 16:31:37', 3, 1, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxMDAiIGhlaWdodD0iMTAwIj48cmVjdCB3aWR0aD0iMTAwIiBoZWlnaHQ9IjEwMCIgZmlsbD0iI2VhNTgwYyIvPjx0ZXh0IHg9IjUwIiB5PSI2MiIgZm9udC1mYW1pbHk9InNhbnMtc2VyaWYiIGZvbnQtc2l6ZT0iNDAiIGZpbGw9IiNmZmYiIHRleHQtYW5jaG9yPSJtaWRkbGUiPkQ8L3RleHQ+PC9zdmc+');

INSERT INTO vendedores (id_vendedor, id_usuario, nombre_emprendimiento, telefono, logo) VALUES
(1, 3, 'Tech & Hogar Store', '+573205554433', 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxMjAiIGhlaWdodD0iMTIwIj48cmVjdCB3aWR0aD0iMTIwIiBoZWlnaHQ9IjEyMCIgcng9IjI0IiBmaWxsPSIjMGYxNzJhIi8+PHRleHQgeD0iNjAiIHk9IjY4IiBmb250LWZhbWlseT0ic2Fucy1zZXJpZiIgZm9udC1zaXplPSIyOCIgZmlsbD0iIzM4YmRmOCIgdGV4dC1hbmNob3I9Im1pZGRsZSI+VCZhbXA7SDwvdGV4dD48L3N2Zz4='),
(2, 1, 'SportFit Colombia', '+573001234567', 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxMjAiIGhlaWdodD0iMTIwIj48cmVjdCB3aWR0aD0iMTIwIiBoZWlnaHQ9IjEyMCIgcng9IjI0IiBmaWxsPSIjMTQ1MzJkIi8+PHRleHQgeD0iNjAiIHk9IjY4IiBmb250LWZhbWlseT0ic2Fucy1zZXJpZiIgZm9udC1zaXplPSIzMiIgZmlsbD0iIzRhZGU4MCIgdGV4dC1hbmNob3I9Im1pZGRsZSI+U0Y8L3RleHQ+PC9zdmc+'),
(3, 2, 'Estética Eón María', '+573001112233', 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxMjAiIGhlaWdodD0iMTIwIj48cmVjdCB3aWR0aD0iMTIwIiBoZWlnaHQ9IjEyMCIgcng9IjI0IiBmaWxsPSIjODMxODQzIi8+PHRleHQgeD0iNjAiIHk9IjY4IiBmb250LWZhbWlseT0ic2Fucy1zZXJpZiIgZm9udC1zaXplPSIzMiIgZmlsbD0iI2Y0NzJiNiIgdGV4dC1hbmNob3I9Im1pZGRsZSI+RU08L3RleHQ+PC9zdmc+'),
(4, 12, 'Moda Urbana Daniel', '+573104445566', 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxMjAiIGhlaWdodD0iMTIwIj48cmVjdCB3aWR0aD0iMTIwIiBoZWlnaHQ9IjEyMCIgcng9IjI0IiBmaWxsPSIjMzM0MTU1Ii8+PHRleHQgeD0iNjAiIHk9IjY4IiBmb250LWZhbWlseT0ic2Fucy1zZXJpZiIgZm9udC1zaXplPSIzMiIgZmlsbD0iI2UydThmMCIgdGV4dC1hbmNob3I9Im1pZGRsZSI+VjQ8L3RleHQ+PC9zdmc+'),
(5, 14, 'Roxxo Atelier Bogotá', '+573157778899', 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxMjAiIGhlaWdodD0iMTIwIj48cmVjdCB3aWR0aD0iMTIwIiBoZWlnaHQ9IjEyMCIgcng9IjI0IiBmaWxsPSIjMzM0MTU1Ii8+PHRleHQgeD0iNjAiIHk9IjY4IiBmb250LWZhbWlseT0ic2Fucy1zZXJpZiIgZm9udC1zaXplPSIzMiIgZmlsbD0iI2UydThmMCIgdGV4dC1hbmNob3I9Im1pZGRsZSI+VjU8L3RleHQ+PC9zdmc+');

INSERT INTO compradores (id_comprador, id_usuario, apellido) VALUES
(1, 2, 'Martínez'),
(2, 3, 'Rodríguez'),
(3, 3, 'Gómez'),
(4, 13, 'Hugo'),
(5, 15, 'Rozo'),
(6, 1, 'Principal'),
(7, 4, 'Pérez'),
(8, 5, 'Ramírez'),
(9, 6, 'Torres'),
(10, 7, 'Roa'),
(11, 8, 'Quintero'),
(12, 9, 'Moreno'),
(13, 10, 'Camargo'),
(14, 11, 'Suárez'),
(15, 12, 'Vargas'),
(16, 14, 'Barreto');

INSERT INTO categoria (id_categoria, nombre_categoria, descripcion, imagen) VALUES
(1, 'Camisetas y Tops', 'Camisetas básicas, estampadas, polos y blusas de uso diario.', 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxMjAiIGhlaWdodD0iMTIwIj48cmVjdCB3aWR0aD0iMTIwIiBoZWlnaHQ9IjEyMCIgcng9IjE2IiBmaWxsPSIjMWUyOTNiIi8+PHBhdGggZD0iTTM1LDQwIEw0OCwzMCBMNzIsMzAgTDg1LDQwIEw5NSw1NSBMODAsNjUgTDc1LDU1IEw3NSw5MCBMNDUsOTAgTDQ1LDU1IEw0MCw2NSBMMjUsNTUgWiIgZmlsbD0iIzM4YmRmOCIvPjwvc3ZnPg=='),
(2, 'Pantalones y Jeans', 'Jeans en denim, pantalones cargo, joggers y pantalones de vestir.', 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxMjAiIGhlaWdodD0iMTIwIj48cmVjdCB3aWR0aD0iMTIwIiBoZWlnaHQ9IjEyMCIgcng9IjE2IiBmaWxsPSIjMTcyNTU0Ii8+PHBhdGggZD0iTTQwLDI1IEw4MCwyNSBMODUsOTUgTDY1LDk1IEw2MCw1NSBMNTUsOTUgTDM1LDk1IFoiIGZpbGw9IiM2MGE1ZmEiLz48L3N2Zz4='),
(3, 'Chaquetas y Abrigos', 'Chaquetas impermeables, buzos con capucha, blazers y abrigos de temporada.', 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxMjAiIGhlaWdodD0iMTIwIj48cmVjdCB3aWR0aD0iMTIwIiBoZWlnaHQ9IjEyMCIgcng9IjE2IiBmaWxsPSIjMzEyZTgxIi8+PHBhdGggZD0iTTMwLDM1IEw0NSwyNSBMNzUsMjUgTDkwLDM1IEw5NSw4MCBMODAsODAgTDc1LDQ1IEw3NSw5NSBMNDUsOTUgTDQ1LDQ1IEw0MCw4MCBMMjUsODAgWiIgZmlsbD0iI2E3OGJmYSIvPjwvc3ZnPg=='),
(4, 'Vestidos y Faldas', 'Vestidos casuales, elegantes de noche y faldas en diversos cortes y telas.', 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxMjAiIGhlaWdodD0iMTIwIj48cmVjdCB3aWR0aD0iMTIwIiBoZWlnaHQ9IjEyMCIgcng9IjE2IiBmaWxsPSIjODMxODQzIi8+PHBhdGggZD0iTTQ4LDI1IEw3MiwyNSBMNjgsNDUgTDg4LDk1IEwzMiw5NSBMNTIsNDUgWiIgZmlsbD0iI2Y0NzJiNiIvPjwvc3ZnPg=='),
(5, 'Ropa Deportiva', 'Leggings, pantalonetas, camisetas transpirables y conjuntos para entrenamiento.', 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxMjAiIGhlaWdodD0iMTIwIj48cmVjdCB3aWR0aD0iMTIwIiBoZWlnaHQ9IjEyMCIgcng9IjE2IiBmaWxsPSIjMDY0ZTNjIi8+PGNpcmNsZSBjeD0iNjAiIGN5PSI2MCIgcj0iMjYiIGZpbGw9IiMzNGQzOTkiLz48L3N2Zz4='),
(6, 'Ropa Formal y Sastrería', 'Camisas de botones, trajes completos, corbatas y prendas ejecutivas.', 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIxMjAiIGhlaWdodD0iMTIwIj48cmVjdCB3aWR0aD0iMTIwIiBoZWlnaHQ9IjEyMCIgcng9IjE2IiBmaWxsPSIjMTgxODFiIi8+PHBvbHlnb24gcG9pbnRzPSI2MCwzMCA1Miw0NSAyNSw5NSA5NSw5NSA2OCw0NSIgZmlsbD0iI2U0ZTRlNyIvPjwvc3ZnPg==');

INSERT INTO productos (id_producto, id_vendedor, nombre_producto, descripcion, precio, id_categoria, imagen) VALUES
(1, 1, 'Camiseta Básica Algodón Pima', 'Camiseta cuello redondo 100% algodón peruano de corte regular, suave al tacto y transpirable.', 45.99, 1, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIyMDAiIGhlaWdodD0iMjAwIj48cmVjdCB3aWR0aD0iMjAwIiBoZWlnaHQ9IjIwMCIgcng9IjIwIiBmaWxsPSIjMGYxNzJhIi8+PHBhdGggZD0iTTU1LDYwIEw3OCw0NSBMMTIyLDQ1IEwxNDUsNjAgTDE2NSw4NSBMMTQwLDEwMCBMMTMwLDg1IEwxMzAsMTYwIEw3MCwxNjAgTDcwLDg1IEw2MCwxMDAgTDM1LDg1IFoiIGZpbGw9IiNmOGZhZmMiLz48L3N2Zz4='),
(2, 2, 'Camiseta Oversize Urbana Negra', 'Camiseta de caída amplia en algodón grueso de 240g con acabado lavado vintage.', 62.50, 1, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIyMDAiIGhlaWdodD0iMjAwIj48cmVjdCB3aWR0aD0iMjAwIiBoZWlnaHQ9IjIwMCIgcng9IjIwIiBmaWxsPSIjMzM0MTU1Ii8+PHBhdGggZD0iTTU1LDYwIEw3OCw0NSBMMTIyLDQ1IEwxNDUsNjAgTDE2NSw4NSBMMTQwLDEwMCBMMTMwLDg1IEwxMzAsMTYwIEw3MCwxNjAgTDcwLDg1IEw2MCwxMDAgTDM1LDg1IFoiIGZpbGw9IiMwOTBiMTQiLz48L3N2Zz4='),
(3, 4, 'Polo Clásico Piqué Azul Marino', 'Camiseta tipo polo con cuello tejido, dos botones frontales y bordado minimalista en el pecho.', 78.00, 1, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIyMDAiIGhlaWdodD0iMjAwIj48cmVjdCB3aWR0aD0iMjAwIiBoZWlnaHQ9IjIwMCIgcng9IjIwIiBmaWxsPSIjZThmMWZmIi8+PHBhdGggZD0iTTU1LDYwIEw3OCw0NSBMMTIyLDQ1IEwxNDUsNjAgTDE2NSw4NSBMMTQwLDEwMCBMMTMwLDg1IEwxMzAsMTYwIEw3MCwxNjAgTDcwLDg1IEw2MCwxMDAgTDM1LDg1IFoiIGZpbGw9IiMxZTNkOGEiLz48L3N2Zz4='),
(4, 5, 'Blusa Fluida Manga Larga', 'Blusa ligera en tela viscosa con caída elegante y puños abotonados.', 85.00, 1, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIyMDAiIGhlaWdodD0iMjAwIj48cmVjdCB3aWR0aD0iMjAwIiBoZWlnaHQ9IjIwMCIgcng9IjIwIiBmaWxsPSIjNWUwNzI0Ii8+PHBhdGggZD0iTTU1LDYwIEw3OCw0NSBMMTIyLDQ1IEwxNDUsNjAgTDE2NSw4NSBMMTQwLDEwMCBMMTMwLDg1IEwxMzAsMTYwIEw3MCwxNjAgTDcwLDg1IEw2MCwxMDAgTDM1LDg1IFoiIGZpbGw9IiNmYmNmZTgiLz48L3N2Zz4='),
(5, 1, 'Jean Slim Fit Índigo', 'Jean clásico en denim elástico azul oscuro de cinco bolsillos con costuras reforzadas.', 129.99, 2, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIyMDAiIGhlaWdodD0iMjAwIj48cmVjdCB3aWR0aD0iMjAwIiBoZWlnaHQ9IjIwMCIgcng9IjIwIiBmaWxsPSIjMGYxNzJhIi8+PHBhdGggZD0iTTY1LDQwIEwxMzUsNDAgTDE0NSwxNzAgTDExMCwxNzAgTDEwMCw5NSBMOTAsMTcwIEw1NSwxNzAgWiIgZmlsbD0iIzI1NjNlYiIvPjwvc3ZnPg=='),
(6, 4, 'Pantalón Cargo Gabardina Verde', 'Pantalón cargo de corte recto en dril resistente con bolsillos laterales utilitarios y pretina ajustable.', 135.50, 2, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIyMDAiIGhlaWdodD0iMjAwIj48cmVjdCB3aWR0aD0iMjAwIiBoZWlnaHQ9IjIwMCIgcng9IjIwIiBmaWxsPSIjMWMyOTFkIi8+PHBhdGggZD0iTTY1LDQwIEwxMzUsNDAgTDE0NSwxNzAgTDExMCwxNzAgTDEwMCw5NSBMOTAsMTcwIEw1NSwxNzAgWiIgZmlsbD0iIzRkN2MwZiIvPjwvc3ZnPg=='),
(7, 2, 'Jogger Algodón Perchado Gris', 'Pantalón deportivo casual con interior afelpado suave, cordón en cintura y bota en rib.', 89.90, 2, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIyMDAiIGhlaWdodD0iMjAwIj48cmVjdCB3aWR0aD0iMjAwIiBoZWlnaHQ9IjIwMCIgcng9IjIwIiBmaWxsPSIjMTgxODFiIi8+PHBhdGggZD0iTTY1LDQwIEwxMzUsNDAgTDE0NSwxNzAgTDExMCwxNzAgTDEwMCw5NSBMOTAsMTcwIEw1NSwxNzAgWiIgZmlsbD0iIzk0YTNiOCIvPjwvc3ZnPg=='),
(8, 5, 'Jean Wide Leg Tiro Alto', 'Jean de pierna ancha y tiro alto en tono azul claro lavado, ideal para looks casuales.', 142.00, 2, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIyMDAiIGhlaWdodD0iMjAwIj48cmVjdCB3aWR0aD0iMjAwIiBoZWlnaHQ9IjIwMCIgcng9IjIwIiBmaWxsPSIjMTcyNTU0Ii8+PHBhdGggZD0iTTY1LDQwIEwxMzUsNDAgTDE1MCwxNzAgTDExMCwxNzAgTDEwMCw5NSBMOTAsMTcwIEw1MCwxNzAgWiIgZmlsbD0iIzkzYzVmZCIvPjwvc3ZnPg=='),
(9, 1, 'Chaqueta Denim Clásica', 'Chaqueta vaquera atemporal con botones metálicos, bolsillos en el pecho y ajuste cómodo.', 165.00, 3, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIyMDAiIGhlaWdodD0iMjAwIj48cmVjdCB3aWR0aD0iMjAwIiBoZWlnaHQ9IjIwMCIgcng9IjIwIiBmaWxsPSIjMGYxNzJhIi8+PHBhdGggZD0iTTUwLDU1IEw3NSw0MCBMMTI1LDQwIEwxNTAsNTUgTDE2MCwxMzUgTDEzNSwxMzUgTDEyNSw3NSBMMTI1LDE2NSBMNzUsMTY1IEw3NSw3NSBMNjUsMTM1IEw0MCwxMzUgWiIgZmlsbD0iIzNiODJmNiIvPjwvc3ZnPg=='),
(10, 2, 'Chaqueta Rompevientos Impermeable', 'Chaqueta ligera repelente al agua con capucha ajustable, cierre sellado y bolsillos con cremallera.', 149.99, 3, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIyMDAiIGhlaWdodD0iMjAwIj48cmVjdCB3aWR0aD0iMjAwIiBoZWlnaHQ9IjIwMCIgcng9IjIwIiBmaWxsPSIjMTgxODFiIi8+PHBhdGggZD0iTTUwLDU1IEw3NSw0MCBMMTI1LDQwIEwxNTAsNTUgTDE2MCwxMzUgTDEzNSwxMzUgTDEyNSw3NSBMMTI1LDE2NSBMNzUsMTY1IEw3NSw3NSBMNjUsMTM1IEw0MCwxMzUgWiIgZmlsbD0iI2Y1OWUwYiIvPjwvc3ZnPg=='),
(11, 4, 'Hoodie Capucha Pesado Negro', 'Sudadera con capucha forrada, bolsillo tipo canguro y tejido grueso ideal para clima frío.', 118.00, 3, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIyMDAiIGhlaWdodD0iMjAwIj48cmVjdCB3aWR0aD0iMjAwIiBoZWlnaHQ9IjIwMCIgcng9IjIwIiBmaWxsPSIjMzM0MTU1Ii8+PHBhdGggZD0iTTUwLDU1IEw3NSw0MCBMMTI1LDQwIEwxNTAsNTUgTDE2MCwxMzUgTDEzNSwxMzUgTDEyNSw3NSBMMTI1LDE2NSBMNzUsMTY1IEw3NSw3NSBMNjUsMTM1IEw0MCwxMzUgWiIgZmlsbD0iIzA5MGIxNCIvPjwvc3ZnPg=='),
(12, 5, 'Vestido Midi Floral de Verano', 'Vestido fresco de largo medio con estampado botánico, tirantes ajustables y cintura elástica.', 132.00, 4, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIyMDAiIGhlaWdodD0iMjAwIj48cmVjdCB3aWR0aD0iMjAwIiBoZWlnaHQ9IjIwMCIgcng9IjIwIiBmaWxsPSIjNTAwNzI0Ii8+PHBhdGggZD0iTTgwLDQwIEwxMjAsNDAgTDExNSw4MCBMMTQ1LDE2NSBMNTUsMTY1IEw4NSw4MCBaIiBmaWxsPSIjZjQ3MmI2Ii8+PC9zdmc+'),
(13, 1, 'Vestido Negro Corto Elegante', 'Vestido entallado de corte clásico con escote cuadrado, ideal para eventos nocturnos.', 158.50, 4, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIyMDAiIGhlaWdodD0iMjAwIj48cmVjdCB3aWR0aD0iMjAwIiBoZWlnaHQ9IjIwMCIgcng9IjIwIiBmaWxsPSIjMjcyNzJhIi8+PHBhdGggZD0iTTgwLDQwIEwxMjAsNDAgTDExNSw4MCBMMTM1LDE1NSBMNjUsMTU1IEw4NSw4MCBaIiBmaWxsPSIjMDkwYjE0Ii8+PC9zdmc+'),
(14, 5, 'Falda Plisada Satín Champagne', 'Falda midi de acabado satinado con pliegues finos y cintura elástica oculta de alta comodidad.', 96.00, 4, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIyMDAiIGhlaWdodD0iMjAwIj48cmVjdCB3aWR0aD0iMjAwIiBoZWlnaHQ9IjIwMCIgcng9IjIwIiBmaWxsPSIjNDUxYTAzIi8+PHBhdGggZD0iTTc1LDU1IEwxMjUsNTUgTDE0NSwxNTUgTDU1LDE1NSBaIiBmaWxsPSIjZmRlNjhhIi8+PC9zdmc+'),
(15, 2, 'Leggings Deportivos Compresión Alta', 'Mallas deportivas de tiro alto sin costuras frontales, tejido opaco de secado rápido.', 92.00, 5, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIyMDAiIGhlaWdodD0iMjAwIj48cmVjdCB3aWR0aD0iMjAwIiBoZWlnaHQ9IjIwMCIgcng9IjIwIiBmaWxsPSIjMDY0ZTNjIi8+PHBhdGggZD0iTTcwLDQwIEwxMzAsNDAgTDEzNSwxNzAgTDExMCwxNzAgTDEwMCw5MCBMOTAsMTcwIEw2NSwxNzAgWiIgZmlsbD0iIzEwYjk4MSIvPjwvc3ZnPg=='),
(16, 2, 'Camiseta Deportiva Dry-Fit', 'Camiseta ultraligera microperforada que controla la humedad durante entrenamientos intensos.', 58.00, 5, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIyMDAiIGhlaWdodD0iMjAwIj48cmVjdCB3aWR0aD0iMjAwIiBoZWlnaHQ9IjIwMCIgcng9IjIwIiBmaWxsPSIjMGYxNzJhIi8+PHBhdGggZD0iTTU1LDYwIEw3OCw0NSBMMTIyLDQ1IEwxNDUsNjAgTDE2NSw4NSBMMTQwLDEwMCBMMTMwLDg1IEwxMzAsMTYwIEw3MCwxNjAgTDcwLDg1IEw2MCwxMDAgTDM1LDg1IFoiIGZpbGw9IiMyMmM1NWUiLz48L3N2Zz4='),
(17, 4, 'Pantaloneta Running 2 en 1', 'Short deportivo con licra interna de soporte, bolsillo trasero con cierre y detalles reflectivos.', 68.50, 5, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIyMDAiIGhlaWdodD0iMjAwIj48cmVjdCB3aWR0aD0iMjAwIiBoZWlnaHQ9IjIwMCIgcng9IjIwIiBmaWxsPSIjMWMyOTFkIi8+PHBhdGggZD0iTTYwLDU1IEwxNDAsNTUgTDE1MCwxMjUgTDEwNSwxMjUgTDEwMCw5NSBMOTUsMTI1IEw1MCwxMjUgWiIgZmlsbD0iIzg0Y2MxNiIvPjwvc3ZnPg=='),
(18, 4, 'Camisa Oxford Blanca Slim', 'Camisa formal de manga larga en algodón Oxford con cuello abotonado y corte entallado.', 112.00, 6, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIyMDAiIGhlaWdodD0iMjAwIj48cmVjdCB3aWR0aD0iMjAwIiBoZWlnaHQ9IjIwMCIgcng9IjIwIiBmaWxsPSIjMWUyOTNiIi8+PHBhdGggZD0iTTU1LDYwIEw3OCw0NSBMMTIyLDQ1IEwxNDUsNjAgTDE2MCwxNDAgTDEzOCwxNDAgTDEzMCw4MCBMMTMwLDE2NSBMNzAsMTY1IEw3MCw4MCBMNjIsMTQwIEw0MCwxNDAgWiIgZmlsbD0iI2ZmZmZmZiIvPjwvc3ZnPg=='),
(19, 1, 'Blazer Estructurado Negro', 'Saco sastre de un botón con solapa clásica, forro interno satinado y bolsillos de ribete.', 215.00, 6, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIyMDAiIGhlaWdodD0iMjAwIj48cmVjdCB3aWR0aD0iMjAwIiBoZWlnaHQ9IjIwMCIgcng9IjIwIiBmaWxsPSIjMzc0MTUxIi8+PHBhdGggZD0iTTUwLDU1IEw3NSw0MCBMMTI1LDQwIEwxNTAsNTUgTDE2MCwxMzUgTDEzNSwxMzUgTDEyNSw3NSBMMTI1LDE2NSBMNzUsMTY1IEw3NSw3NSBMNjUsMTM1IEw0MCwxMzUgWiIgZmlsbD0iIzExMTgyNyIvPjwvc3ZnPg=='),
(20, 5, 'Pantalón de Vestir Pinzas Beige', 'Pantalón sastre de pierna recta con pinzas frontales, caída fluida y cierre oculto.', 124.99, 6, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIyMDAiIGhlaWdodD0iMjAwIj48cmVjdCB3aWR0aD0iMjAwIiBoZWlnaHQ9IjIwMCIgcng9IjIwIiBmaWxsPSIjMjkyNTI0Ii8+PHBhdGggZD0iTTY1LDQwIEwxMzUsNDAgTDE0MiwxNzAgTDExMCwxNzAgTDEwMCw5NSBMOTAsMTcwIEw1OCwxNzAgWiIgZmlsbD0iI2Q2ZDNkMSIvPjwvc3ZnPg==');

INSERT INTO inventario (id_inventario, id_producto, stock, ubicacion_bodega) VALUES
(1, 1, 45, 'Bodega Norte - Pasillo A1'),
(2, 2, 32, 'Bodega Norte - Pasillo A2'),
(3, 3, 28, 'Bodega Central - Pasillo B1'),
(4, 4, 20, 'Bodega Central - Pasillo B2'),
(5, 5, 40, 'Bodega Sur - Pasillo C1'),
(6, 6, 25, 'Bodega Sur - Pasillo C2'),
(7, 7, 35, 'Bodega Norte - Pasillo C3'),
(8, 8, 22, 'Bodega Central - Pasillo C4'),
(9, 9, 18, 'Bodega Norte - Pasillo D1'),
(10, 10, 24, 'Bodega Central - Pasillo D2'),
(11, 11, 30, 'Bodega Sur - Pasillo D3'),
(12, 12, 19, 'Bodega Norte - Pasillo E1'),
(13, 13, 15, 'Bodega Central - Pasillo E2'),
(14, 14, 27, 'Bodega Sur - Pasillo E3'),
(15, 15, 50, 'Bodega Norte - Pasillo F1'),
(16, 16, 42, 'Bodega Central - Pasillo F2'),
(17, 17, 36, 'Bodega Sur - Pasillo F3'),
(18, 18, 29, 'Bodega Norte - Pasillo G1'),
(19, 19, 14, 'Bodega Central - Pasillo G2'),
(20, 20, 21, 'Bodega Sur - Pasillo G3');

INSERT INTO metodos_pago (id_metodo, nombre_metodo, descripcion, icono) VALUES
(1, 'Tarjeta de Crédito', 'Pago con tarjetas Visa, Mastercard o American Express.', 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSI2NCIgaGVpZ2h0PSI0NCI+PHJlY3Qgd2lkdGg9IjY0IiBoZWlnaHQ9IjQ0IiByeD0iNiIgZmlsbD0iIzFlMjkzYiIvPjxyZWN0IHg9IjAiIHk9IjEwIiB3aWR0aD0iNjQiIGhlaWdodD0iOCIgZmlsbD0iIzk0YTNiOCIvPjxyZWN0IHg9IjgiIHk9IjI2IiB3aWR0aD0iMTYiIGhlaWdodD0iOCIgZmlsbD0iI2ZiYmYyNCIvPjwvc3ZnPg=='),
(2, 'PSE', 'Transferencia bancaria electrónica directa desde cuenta de ahorros o corriente.', 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSI2NCIgaGVpZ2h0PSI0NCI+PHJlY3Qgd2lkdGg9IjY0IiBoZWlnaHQ9IjQ0IiByeD0iNiIgZmlsbD0iIzFkNGVkOCIvPjx0ZXh0IHg9IjMyIiB5PSIyOCIgZm9udC1mYW1pbHk9InNhbnMtc2VyaWYiIGZvbnQtc2l6ZT0iMTYiIGZvbnQtd2VpZ2h0PSJib2xkIiBmaWxsPSIjZmZmIiB0ZXh0LWFuY2hvcj0ibWlkZGxlIj5QU0U8L3RleHQ+PC9zdmc+'),
(3, 'Pago Contra Entrega', 'Pago en efectivo al momento de recibir el paquete.', 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSI2NCIgaGVpZ2h0PSI0NCI+PHJlY3Qgd2lkdGg9IjY0IiBoZWlnaHQ9IjQ0IiByeD0iNiIgZmlsbD0iIzE1ODAzZCIvPjxjaXJjbGUgY3g9IjMyIiBjeT0iMjIiIHI9IjEwIiBmaWxsPSIjODZlZjk5Ii8+PC9zdmc+');

INSERT INTO cupones (id_cupon, codigo, descuento_porcentaje, activo, banner) VALUES
(1, 'BIENVENIDO10', 10, 1, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIyMDAiIGhlaWdodD0iODAiPjxyZWN0IHdpZHRoPSIyMDAiIGhlaWdodD0iODAiIHJ4PSI4IiBmaWxsPSIjMjU2M2ViIi8+PHRleHQgeD0iMTAwIiB5PSI0OCIgZm9udC1mYW1pbHk9InNhbnMtc2VyaWYiIGZvbnQtc2l6ZT0iMjQiIGZvbnQtd2VpZ2h0PSJib2xkIiBmaWxsPSIjZmZmIiB0ZXh0LWFuY2hvcj0ibWlkZGxlIj4xMCUgT0ZGPC90ZXh0Pjwvc3ZnPg=='),
(2, 'VERANO25', 25, 1, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIyMDAiIGhlaWdodD0iODAiPjxyZWN0IHdpZHRoPSIyMDAiIGhlaWdodD0iODAiIHJ4PSI4IiBmaWxsPSIjZTk3NzA2Ii8+PHRleHQgeD0iMTAwIiB5PSI0OCIgZm9udC1mYW1pbHk9InNhbnMtc2VyaWYiIGZvbnQtc2l6ZT0iMjQiIGZvbnQtd2VpZ2h0PSJib2xkIiBmaWxsPSIjZmZmIiB0ZXh0LWFuY2hvcj0ibWlkZGxlIj4yNSUgT0ZGPC90ZXh0Pjwvc3ZnPg=='),
(3, 'BLACKFRIDAY50', 50, 0, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIyMDAiIGhlaWdodD0iODAiPjxyZWN0IHdpZHRoPSIyMDAiIGhlaWdodD0iODAiIHJ4PSI4IiBmaWxsPSIjMTEyODI3Ii8+PHRleHQgeD0iMTAwIiB5PSI0OCIgZm9udC1mYW1pbHk9InNhbnMtc2VyaWYiIGZvbnQtc2l6ZT0iMjQiIGZvbnQtd2VpZ2h0PSJib2xkIiBmaWxsPSIjZjU5ZTBiIiB0ZXh0LWFuY2hvcj0ibWlkZGxlIj41MCUgT0ZGPC90ZXh0Pjwvc3ZnPg==');

INSERT INTO direcciones (id_direccion, id_usuario, calle, ciudad, codigo_postal, pais) VALUES
(1, 1, 'Calle 85 # 15-40', 'Bogotá', '110221', 'Colombia'),
(2, 2, 'Carrera 43A # 1-50', 'Medellín', '050021', 'Colombia'),
(3, 3, 'Avenida 6N # 28-10', 'Cali', '760046', 'Colombia'),
(4, 2, 'Calle 85 # 15-40, Local 201', 'Bogotá', '110221', 'Colombia'),
(5, 3, 'Carrera 43A # 1-50, Apto 402', 'Medellín', '050021', 'Colombia'),
(6, 12, 'Calle 127 # 19-30', 'Bogotá', '110121', 'Colombia'),
(7, 14, 'Carrera 15 # 93-60', 'Bogotá', '110221', 'Colombia'),
(8, 4, 'Calle 53 # 24-15', 'Bogotá', '111311', 'Colombia'),
(9, 5, 'Carrera 7 # 40-62', 'Bogotá', '110231', 'Colombia'),
(10, 6, 'Avenida Suba # 115-20', 'Bogotá', '111111', 'Colombia'),
(11, 7, 'Calle 140 # 12-45', 'Bogotá', '110121', 'Colombia'),
(12, 8, 'Carrera 68 # 75A-50', 'Bogotá', '111061', 'Colombia'),
(13, 9, 'Calle 26 # 69-76', 'Bogotá', '111071', 'Colombia'),
(14, 10, 'Carrera 13 # 63-39', 'Bogotá', '110231', 'Colombia'),
(15, 11, 'Calle 116 # 18B-25', 'Bogotá', '110111', 'Colombia'),
(16, 13, 'Avenida Boyacá # 80-94', 'Bogotá', '111061', 'Colombia'),
(17, 15, 'Carrera 30 # 45-03', 'Bogotá', '111321', 'Colombia');

INSERT INTO pedidos (id_pedido, id_comprador, fecha_pedido, estado, id_direccion, total) VALUES
(1, 2, '2026-11-29 11:10:00', 'Entregado', 3, 305.97),
(2, 3, '2026-12-01 17:00:00', 'En camino', 5, 165.00),
(3, 6, '2026-12-03 10:15:00', 'Entregado', 1, 254.99),
(4, 1, '2026-12-03 14:20:00', 'En camino', 2, 228.00),
(5, 7, '2026-12-04 09:00:00', 'Entregado', 8, 180.50),
(6, 8, '2026-12-04 16:45:00', 'Entregado', 9, 236.00),
(7, 9, '2026-12-05 11:30:00', 'En camino', 10, 227.99),
(8, 10, '2026-12-05 18:10:00', 'Entregado', 11, 254.50),
(9, 11, '2026-12-06 12:00:00', 'En camino', 12, 228.00),
(10, 12, '2026-12-06 19:20:00', 'Entregado', 13, 203.90),
(11, 13, '2026-12-07 08:30:00', 'Entregado', 14, 224.00),
(12, 14, '2026-12-07 11:10:00', 'En camino', 15, 327.00),
(13, 15, '2026-12-07 15:40:00', 'Entregado', 6, 195.50),
(14, 4, '2026-12-07 18:00:00', 'En camino', 16, 267.98),
(15, 16, '2026-12-08 09:45:00', 'Entregado', 7, 292.99),
(16, 5, '2026-12-08 14:20:00', 'En camino', 17, 250.50);

INSERT INTO detalles_pedido (id_detalle_pedido, id_pedido, id_producto, cantidad, precio_unitario) VALUES
(1, 1, 1, 1, 45.99),
(2, 1, 5, 2, 129.99),
(3, 2, 9, 1, 165.00),
(4, 3, 2, 2, 62.50),
(5, 3, 5, 1, 129.99),
(6, 4, 12, 1, 132.00),
(7, 4, 14, 1, 96.00),
(8, 5, 11, 1, 118.00),
(9, 5, 2, 1, 62.50),
(10, 6, 3, 2, 78.00),
(11, 6, 16, 1, 58.00),
(12, 7, 4, 1, 85.00),
(13, 7, 8, 1, 142.00),
(14, 8, 13, 1, 158.50),
(15, 8, 14, 1, 96.00),
(16, 9, 15, 1, 92.00),
(17, 9, 17, 2, 68.50),
(18, 10, 7, 1, 89.90),
(19, 10, 16, 2, 58.00),
(20, 11, 18, 2, 112.00),
(21, 12, 19, 1, 215.00),
(22, 12, 18, 1, 112.00),
(23, 13, 6, 1, 135.50),
(24, 13, 16, 1, 58.00),
(25, 14, 10, 1, 149.99),
(26, 14, 11, 1, 118.00),
(27, 15, 19, 1, 215.00),
(28, 15, 3, 1, 78.00),
(29, 16, 15, 1, 92.00),
(30, 16, 13, 1, 158.50);

INSERT INTO historial_pagos (id_historial, id_pedido, id_metodo, monto_pagado, fecha_pago, estado_pago) VALUES
(1, 1, 1, 305.97, '2026-11-29 11:11:30', 'Aprobado'),
(2, 2, 2, 165.00, '2026-12-01 17:01:40', 'Aprobado'),
(3, 3, 1, 254.99, '2026-12-03 10:16:00', 'Aprobado'),
(4, 4, 2, 228.00, '2026-12-03 14:21:00', 'Aprobado'),
(5, 5, 3, 180.50, '2026-12-04 09:02:00', 'Aprobado'),
(6, 6, 1, 236.00, '2026-12-04 16:46:00', 'Aprobado'),
(7, 7, 2, 227.99, '2026-12-05 11:32:00', 'Aprobado'),
(8, 8, 1, 254.50, '2026-12-05 18:12:00', 'Aprobado'),
(9, 9, 2, 228.00, '2026-12-06 12:05:00', 'Aprobado'),
(10, 10, 1, 203.90, '2026-12-06 19:22:00', 'Aprobado'),
(11, 11, 3, 224.00, '2026-12-07 08:35:00', 'Aprobado'),
(12, 12, 1, 327.00, '2026-12-07 11:15:00', 'Aprobado'),
(13, 13, 2, 195.50, '2026-12-07 15:42:00', 'Aprobado'),
(14, 14, 1, 267.98, '2026-12-07 18:05:00', 'Aprobado'),
(15, 15, 2, 292.99, '2026-12-08 09:50:00', 'Aprobado'),
(16, 16, 1, 250.50, '2026-12-08 14:25:00', 'Aprobado');

INSERT INTO envios (id_envio, id_pedido, empresa_envio, numero_guia, estado_envio) VALUES
(1, 1, 'Servientrega', 'GUIA-987654321', 'Entregado'),
(2, 2, 'Coordinadora', 'GUIA-123456789', 'En tránsito'),
(3, 3, 'Inter Rapidísimo', 'GUIA-300400501', 'Entregado'),
(4, 4, 'Servientrega', 'GUIA-300400502', 'En tránsito'),
(5, 5, 'Envía', 'GUIA-300400503', 'Entregado'),
(6, 6, 'Coordinadora', 'GUIA-300400504', 'Entregado'),
(7, 7, 'Servientrega', 'GUIA-300400505', 'En tránsito'),
(8, 8, 'Inter Rapidísimo', 'GUIA-300400506', 'Entregado'),
(9, 9, 'Envía', 'GUIA-300400507', 'En tránsito'),
(10, 10, 'Servientrega', 'GUIA-300400508', 'Entregado'),
(11, 11, 'Coordinadora', 'GUIA-300400509', 'Entregado'),
(12, 12, 'Inter Rapidísimo', 'GUIA-300400510', 'En tránsito'),
(13, 13, 'Servientrega', 'GUIA-300400511', 'Entregado'),
(14, 14, 'Envía', 'GUIA-300400512', 'En tránsito'),
(15, 15, 'Coordinadora', 'GUIA-300400513', 'Entregado'),
(16, 16, 'Servientrega', 'GUIA-300400514', 'En tránsito');

INSERT INTO facturas (id_factura, id_pedido, fecha_emision, monto_total, codigo_qr) VALUES
(1, 1, '2026-11-29 11:12:00', 305.97, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSI4MCIgaGVpZ2h0PSI4MCI+PHJlY3Qgd2lkdGg9IjgwIiBoZWlnaHQ9IjgwIiBmaWxsPSIjZmZmIi8+PHJlY3QgeD0iMTAiIHk9IjEwIiB3aWR0aD0iMjAiIGhlaWdodD0iMjAiIGZpbGw9IiMwMDAiLz48cmVjdCB4PSI1MCIgeT0iMTAiIHdpZHRoPSIyMCIgaGVpZ2h0PSIyMCIgZmlsbD0iIzAwMCIvPjxyZWN0IHg9IjEwIiB5PSI1MCIgd2lkdGg9IjIwIiBoZWlnaHQ9IjIwIiBmaWxsPSIjMDAwIi8+PHJlY3QgeD0iNDAiIHk9IjQwIiB3aWR0aD0iMTUiIGhlaWdodD0iMTUiIGZpbGw9IiMwMDAiLz48L3N2Zz4='),
(2, 2, '2026-12-01 17:02:15', 165.00, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSI4MCIgaGVpZ2h0PSI4MCI+PHJlY3Qgd2lkdGg9IjgwIiBoZWlnaHQ9IjgwIiBmaWxsPSIjZmZmIi8+PHJlY3QgeD0iMTAiIHk9IjEwIiB3aWR0aD0iMjAiIGhlaWdodD0iMjAiIGZpbGw9IiMwMDAiLz48cmVjdCB4PSI1MCIgeT0iMTAiIHdpZHRoPSIyMCIgaGVpZ2h0PSIyMCIgZmlsbD0iIzAwMCIvPjxyZWN0IHg9IjEwIiB5PSI1MCIgd2lkdGg9IjIwIiBoZWlnaHQ9IjIwIiBmaWxsPSIjMDAwIi8+PHJlY3QgeD0iNDUiIHk9IjQ1IiB3aWR0aD0iMjAiIGhlaWdodD0iMjAiIGZpbGw9IiMwMDAiLz48L3N2Zz4='),
(3, 3, '2026-12-03 10:17:00', 254.99, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSI4MCIgaGVpZ2h0PSI4MCI+PHJlY3Qgd2lkdGg9IjgwIiBoZWlnaHQ9IjgwIiBmaWxsPSIjZmZmIi8+PHJlY3QgeD0iMTAiIHk9IjEwIiB3aWR0aD0iMjAiIGhlaWdodD0iMjAiIGZpbGw9IiMwMDAiLz48cmVjdCB4PSI1MCIgeT0iMTAiIHdpZHRoPSIyMCIgaGVpZ2h0PSIyMCIgZmlsbD0iIzAwMCIvPjxyZWN0IHg9IjEwIiB5PSI1MCIgd2lkdGg9IjIwIiBoZWlnaHQ9IjIwIiBmaWxsPSIjMDAwIi8+PHJlY3QgeD0iNDAiIHk9IjQwIiB3aWR0aD0iMTUiIGhlaWdodD0iMTUiIGZpbGw9IiMwMDAiLz48L3N2Zz4='),
(4, 4, '2026-12-03 14:22:00', 228.00, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSI4MCIgaGVpZ2h0PSI4MCI+PHJlY3Qgd2lkdGg9IjgwIiBoZWlnaHQ9IjgwIiBmaWxsPSIjZmZmIi8+PHJlY3QgeD0iMTAiIHk9IjEwIiB3aWR0aD0iMjAiIGhlaWdodD0iMjAiIGZpbGw9IiMwMDAiLz48cmVjdCB4PSI1MCIgeT0iMTAiIHdpZHRoPSIyMCIgaGVpZ2h0PSIyMCIgZmlsbD0iIzAwMCIvPjxyZWN0IHg9IjEwIiB5PSI1MCIgd2lkdGg9IjIwIiBoZWlnaHQ9IjIwIiBmaWxsPSIjMDAwIi8+PHJlY3QgeD0iNDUiIHk9IjQ1IiB3aWR0aD0iMjAiIGhlaWdodD0iMjAiIGZpbGw9IiMwMDAiLz48L3N2Zz4='),
(5, 5, '2026-12-04 09:03:00', 180.50, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSI4MCIgaGVpZ2h0PSI4MCI+PHJlY3Qgd2lkdGg9IjgwIiBoZWlnaHQ9IjgwIiBmaWxsPSIjZmZmIi8+PHJlY3QgeD0iMTAiIHk9IjEwIiB3aWR0aD0iMjAiIGhlaWdodD0iMjAiIGZpbGw9IiMwMDAiLz48cmVjdCB4PSI1MCIgeT0iMTAiIHdpZHRoPSIyMCIgaGVpZ2h0PSIyMCIgZmlsbD0iIzAwMCIvPjxyZWN0IHg9IjEwIiB5PSI1MCIgd2lkdGg9IjIwIiBoZWlnaHQ9IjIwIiBmaWxsPSIjMDAwIi8+PHJlY3QgeD0iNDAiIHk9IjQwIiB3aWR0aD0iMTUiIGhlaWdodD0iMTUiIGZpbGw9IiMwMDAiLz48L3N2Zz4='),
(6, 6, '2026-12-04 16:47:00', 236.00, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSI4MCIgaGVpZ2h0PSI4MCI+PHJlY3Qgd2lkdGg9IjgwIiBoZWlnaHQ9IjgwIiBmaWxsPSIjZmZmIi8+PHJlY3QgeD0iMTAiIHk9IjEwIiB3aWR0aD0iMjAiIGhlaWdodD0iMjAiIGZpbGw9IiMwMDAiLz48cmVjdCB4PSI1MCIgeT0iMTAiIHdpZHRoPSIyMCIgaGVpZ2h0PSIyMCIgZmlsbD0iIzAwMCIvPjxyZWN0IHg9IjEwIiB5PSI1MCIgd2lkdGg9IjIwIiBoZWlnaHQ9IjIwIiBmaWxsPSIjMDAwIi8+PHJlY3QgeD0iNDUiIHk9IjQ1IiB3aWR0aD0iMjAiIGhlaWdodD0iMjAiIGZpbGw9IiMwMDAiLz48L3N2Zz4='),
(7, 7, '2026-12-05 11:33:00', 227.99, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSI4MCIgaGVpZ2h0PSI4MCI+PHJlY3Qgd2lkdGg9IjgwIiBoZWlnaHQ9IjgwIiBmaWxsPSIjZmZmIi8+PHJlY3QgeD0iMTAiIHk9IjEwIiB3aWR0aD0iMjAiIGhlaWdodD0iMjAiIGZpbGw9IiMwMDAiLz48cmVjdCB4PSI1MCIgeT0iMTAiIHdpZHRoPSIyMCIgaGVpZ2h0PSIyMCIgZmlsbD0iIzAwMCIvPjxyZWN0IHg9IjEwIiB5PSI1MCIgd2lkdGg9IjIwIiBoZWlnaHQ9IjIwIiBmaWxsPSIjMDAwIi8+PHJlY3QgeD0iNDAiIHk9IjQwIiB3aWR0aD0iMTUiIGhlaWdodD0iMTUiIGZpbGw9IiMwMDAiLz48L3N2Zz4='),
(8, 8, '2026-12-05 18:13:00', 254.50, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSI4MCIgaGVpZ2h0PSI4MCI+PHJlY3Qgd2lkdGg9IjgwIiBoZWlnaHQ9IjgwIiBmaWxsPSIjZmZmIi8+PHJlY3QgeD0iMTAiIHk9IjEwIiB3aWR0aD0iMjAiIGhlaWdodD0iMjAiIGZpbGw9IiMwMDAiLz48cmVjdCB4PSI1MCIgeT0iMTAiIHdpZHRoPSIyMCIgaGVpZ2h0PSIyMCIgZmlsbD0iIzAwMCIvPjxyZWN0IHg9IjEwIiB5PSI1MCIgd2lkdGg9IjIwIiBoZWlnaHQ9IjIwIiBmaWxsPSIjMDAwIi8+PHJlY3QgeD0iNDUiIHk9IjQ1IiB3aWR0aD0iMjAiIGhlaWdodD0iMjAiIGZpbGw9IiMwMDAiLz48L3N2Zz4='),
(9, 9, '2026-12-06 12:06:00', 228.00, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSI4MCIgaGVpZ2h0PSI4MCI+PHJlY3Qgd2lkdGg9IjgwIiBoZWlnaHQ9IjgwIiBmaWxsPSIjZmZmIi8+PHJlY3QgeD0iMTAiIHk9IjEwIiB3aWR0aD0iMjAiIGhlaWdodD0iMjAiIGZpbGw9IiMwMDAiLz48cmVjdCB4PSI1MCIgeT0iMTAiIHdpZHRoPSIyMCIgaGVpZ2h0PSIyMCIgZmlsbD0iIzAwMCIvPjxyZWN0IHg9IjEwIiB5PSI1MCIgd2lkdGg9IjIwIiBoZWlnaHQ9IjIwIiBmaWxsPSIjMDAwIi8+PHJlY3QgeD0iNDAiIHk9IjQwIiB3aWR0aD0iMTUiIGhlaWdodD0iMTUiIGZpbGw9IiMwMDAiLz48L3N2Zz4='),
(10, 10, '2026-12-06 19:23:00', 203.90, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSI4MCIgaGVpZ2h0PSI4MCI+PHJlY3Qgd2lkdGg9IjgwIiBoZWlnaHQ9IjgwIiBmaWxsPSIjZmZmIi8+PHJlY3QgeD0iMTAiIHk9IjEwIiB3aWR0aD0iMjAiIGhlaWdodD0iMjAiIGZpbGw9IiMwMDAiLz48cmVjdCB4PSI1MCIgeT0iMTAiIHdpZHRoPSIyMCIgaGVpZ2h0PSIyMCIgZmlsbD0iIzAwMCIvPjxyZWN0IHg9IjEwIiB5PSI1MCIgd2lkdGg9IjIwIiBoZWlnaHQ9IjIwIiBmaWxsPSIjMDAwIi8+PHJlY3QgeD0iNDUiIHk9IjQ1IiB3aWR0aD0iMjAiIGhlaWdodD0iMjAiIGZpbGw9IiMwMDAiLz48L3N2Zz4='),
(11, 11, '2026-12-07 08:36:00', 224.00, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSI4MCIgaGVpZ2h0PSI4MCI+PHJlY3Qgd2lkdGg9IjgwIiBoZWlnaHQ9IjgwIiBmaWxsPSIjZmZmIi8+PHJlY3QgeD0iMTAiIHk9IjEwIiB3aWR0aD0iMjAiIGhlaWdodD0iMjAiIGZpbGw9IiMwMDAiLz48cmVjdCB4PSI1MCIgeT0iMTAiIHdpZHRoPSIyMCIgaGVpZ2h0PSIyMCIgZmlsbD0iIzAwMCIvPjxyZWN0IHg9IjEwIiB5PSI1MCIgd2lkdGg9IjIwIiBoZWlnaHQ9IjIwIiBmaWxsPSIjMDAwIi8+PHJlY3QgeD0iNDAiIHk9IjQwIiB3aWR0aD0iMTUiIGhlaWdodD0iMTUiIGZpbGw9IiMwMDAiLz48L3N2Zz4='),
(12, 12, '2026-12-07 11:16:00', 327.00, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSI4MCIgaGVpZ2h0PSI4MCI+PHJlY3Qgd2lkdGg9IjgwIiBoZWlnaHQ9IjgwIiBmaWxsPSIjZmZmIi8+PHJlY3QgeD0iMTAiIHk9IjEwIiB3aWR0aD0iMjAiIGhlaWdodD0iMjAiIGZpbGw9IiMwMDAiLz48cmVjdCB4PSI1MCIgeT0iMTAiIHdpZHRoPSIyMCIgaGVpZ2h0PSIyMCIgZmlsbD0iIzAwMCIvPjxyZWN0IHg9IjEwIiB5PSI1MCIgd2lkdGg9IjIwIiBoZWlnaHQ9IjIwIiBmaWxsPSIjMDAwIi8+PHJlY3QgeD0iNDUiIHk9IjQ1IiB3aWR0aD0iMjAiIGhlaWdodD0iMjAiIGZpbGw9IiMwMDAiLz48L3N2Zz4='),
(13, 13, '2026-12-07 15:43:00', 195.50, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSI4MCIgaGVpZ2h0PSI4MCI+PHJlY3Qgd2lkdGg9IjgwIiBoZWlnaHQ9IjgwIiBmaWxsPSIjZmZmIi8+PHJlY3QgeD0iMTAiIHk9IjEwIiB3aWR0aD0iMjAiIGhlaWdodD0iMjAiIGZpbGw9IiMwMDAiLz48cmVjdCB4PSI1MCIgeT0iMTAiIHdpZHRoPSIyMCIgaGVpZ2h0PSIyMCIgZmlsbD0iIzAwMCIvPjxyZWN0IHg9IjEwIiB5PSI1MCIgd2lkdGg9IjIwIiBoZWlnaHQ9IjIwIiBmaWxsPSIjMDAwIi8+PHJlY3QgeD0iNDAiIHk9IjQwIiB3aWR0aD0iMTUiIGhlaWdodD0iMTUiIGZpbGw9IiMwMDAiLz48L3N2Zz4='),
(14, 14, '2026-12-07 18:06:00', 267.98, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSI4MCIgaGVpZ2h0PSI4MCI+PHJlY3Qgd2lkdGg9IjgwIiBoZWlnaHQ9IjgwIiBmaWxsPSIjZmZmIi8+PHJlY3QgeD0iMTAiIHk9IjEwIiB3aWR0aD0iMjAiIGhlaWdodD0iMjAiIGZpbGw9IiMwMDAiLz48cmVjdCB4PSI1MCIgeT0iMTAiIHdpZHRoPSIyMCIgaGVpZ2h0PSIyMCIgZmlsbD0iIzAwMCIvPjxyZWN0IHg9IjEwIiB5PSI1MCIgd2lkdGg9IjIwIiBoZWlnaHQ9IjIwIiBmaWxsPSIjMDAwIi8+PHJlY3QgeD0iNDUiIHk9IjQ1IiB3aWR0aD0iMjAiIGhlaWdodD0iMjAiIGZpbGw9IiMwMDAiLz48L3N2Zz4='),
(15, 15, '2026-12-08 09:51:00', 292.99, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSI4MCIgaGVpZ2h0PSI4MCI+PHJlY3Qgd2lkdGg9IjgwIiBoZWlnaHQ9IjgwIiBmaWxsPSIjZmZmIi8+PHJlY3QgeD0iMTAiIHk9IjEwIiB3aWR0aD0iMjAiIGhlaWdodD0iMjAiIGZpbGw9IiMwMDAiLz48cmVjdCB4PSI1MCIgeT0iMTAiIHdpZHRoPSIyMCIgaGVpZ2h0PSIyMCIgZmlsbD0iIzAwMCIvPjxyZWN0IHg9IjEwIiB5PSI1MCIgd2lkdGg9IjIwIiBoZWlnaHQ9IjIwIiBmaWxsPSIjMDAwIi8+PHJlY3QgeD0iNDAiIHk9IjQwIiB3aWR0aD0iMTUiIGhlaWdodD0iMTUiIGZpbGw9IiMwMDAiLz48L3N2Zz4='),
(16, 16, '2026-12-08 14:26:00', 250.50, 'data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSI4MCIgaGVpZ2h0PSI4MCI+PHJlY3Qgd2lkdGg9IjgwIiBoZWlnaHQ9IjgwIiBmaWxsPSIjZmZmIi8+PHJlY3QgeD0iMTAiIHk9IjEwIiB3aWR0aD0iMjAiIGhlaWdodD0iMjAiIGZpbGw9IiMwMDAiLz48cmVjdCB4PSI1MCIgeT0iMTAiIHdpZHRoPSIyMCIgaGVpZ2h0PSIyMCIgZmlsbD0iIzAwMCIvPjxyZWN0IHg9IjEwIiB5PSI1MCIgd2lkdGg9IjIwIiBoZWlnaHQ9IjIwIiBmaWxsPSIjMDAwIi8+PHJlY3QgeD0iNDUiIHk9IjQ1IiB3aWR0aD0iMjAiIGhlaWdodD0iMjAiIGZpbGw9IiMwMDAiLz48L3N2Zz4=');

INSERT INTO valoracion (id_valoracion, id_comprador, id_producto, calificacion, comentario, fecha) VALUES
(1, 2, 1, 5, 'Excelente calidad de algodón y muy cómoda.', '2026-11-30 15:40:00'),
(2, 2, 3, 4, 'Muy buen corte y tela fresca.', '2026-12-01 08:20:00');

INSERT INTO carrito (id_carrito, id_comprador, fecha_creacion) VALUES
(1, 2, '2026-11-28 10:05:00'),
(2, 4, '2026-12-01 16:20:45'),
(3, 6, '2026-12-08 10:00:00'),
(4, 1, '2026-12-08 10:05:00'),
(5, 7, '2026-12-08 10:10:00'),
(6, 8, '2026-12-08 10:15:00'),
(7, 9, '2026-12-08 10:20:00'),
(8, 10, '2026-12-08 10:25:00'),
(9, 11, '2026-12-08 10:30:00'),
(10, 12, '2026-12-08 10:35:00'),
(11, 13, '2026-12-08 10:40:00'),
(12, 14, '2026-12-08 10:45:00'),
(13, 15, '2026-12-08 10:50:00'),
(14, 16, '2026-12-08 10:55:00'),
(15, 5, '2026-12-08 11:00:00');

INSERT INTO carrito_detalles (id_detalle_carrito, id_carrito, id_producto, cantidad) VALUES
(1, 1, 1, 1),
(2, 1, 5, 2),
(3, 2, 11, 1),
(4, 2, 6, 1),
(5, 3, 19, 1),
(6, 3, 18, 1),
(7, 4, 4, 1),
(8, 4, 14, 1),
(9, 5, 2, 2),
(10, 5, 7, 1),
(11, 6, 3, 1),
(12, 6, 9, 1),
(13, 7, 8, 1),
(14, 7, 12, 1),
(15, 8, 13, 1),
(16, 8, 1, 2),
(17, 9, 15, 1),
(18, 9, 16, 1),
(19, 10, 10, 1),
(20, 10, 17, 1),
(21, 11, 20, 1),
(22, 11, 3, 1),
(23, 12, 12, 1),
(24, 12, 4, 1),
(25, 13, 6, 1),
(26, 13, 11, 1),
(27, 14, 19, 1),
(28, 14, 20, 1),
(29, 15, 2, 1),
(30, 15, 9, 1);

INSERT INTO favoritos (id_favorito, id_comprador, id_producto) VALUES
(1, 2, 5),
(2, 4, 11),
(3, 1, 12),
(4, 5, 15),
(5, 6, 19),
(6, 6, 10),
(7, 1, 14),
(8, 2, 9),
(9, 7, 2),
(10, 7, 6),
(11, 8, 3),
(12, 8, 16),
(13, 9, 8),
(14, 9, 4),
(15, 10, 13),
(16, 10, 12),
(17, 11, 15),
(18, 11, 17),
(19, 12, 7),
(20, 12, 11),
(21, 13, 18),
(22, 13, 20),
(23, 14, 14),
(24, 14, 1),
(25, 15, 9),
(26, 15, 5),
(27, 4, 10),
(28, 16, 19),
(29, 16, 13),
(30, 5, 2);