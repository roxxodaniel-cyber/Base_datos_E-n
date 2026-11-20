DROP DATABASE IF EXISTS Eón_DB;
CREATE DATABASE Eón_DB CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE Eón_DB;

CREATE TABLE roles (
    id_rol INT AUTO_INCREMENT PRIMARY KEY,
    nombre_rol VARCHAR(50) NOT NULL
);

CREATE TABLE usuarios (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    correo VARCHAR(100) UNIQUE NOT NULL,
    contrasena VARCHAR(255) NOT NULL,
    telefono VARCHAR(20),
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE usuario_roles (
    id_usuario INT,
    id_rol INT,
    PRIMARY KEY (id_usuario, id_rol),
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario) ON DELETE CASCADE,
    FOREIGN KEY (id_rol) REFERENCES roles(id_rol) ON DELETE CASCADE
);

CREATE TABLE categorias (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre_categoria VARCHAR(100) NOT NULL,
    descripcion TEXT
);

CREATE TABLE productos (
    id_producto INT AUTO_INCREMENT PRIMARY KEY,
    nombre_producto VARCHAR(100) NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10, 2) NOT NULL,
    id_categoria INT,
    FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria) ON DELETE CASCADE
);

CREATE TABLE inventario (
    id_inventario INT AUTO_INCREMENT PRIMARY KEY,
    id_producto INT,
    stock INT NOT NULL,
    ubicacion_bodega VARCHAR(50),
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto) ON DELETE CASCADE
);

CREATE TABLE metodos_pago (
    id_metodo INT AUTO_INCREMENT PRIMARY KEY,
    nombre_metodo VARCHAR(50) NOT NULL,
    descripcion VARCHAR(100)
);

CREATE TABLE direcciones (
    id_direccion INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT,
    calle VARCHAR(150) NOT NULL,
    ciudad VARCHAR(50) NOT NULL,
    codigo_postal VARCHAR(20),
    pais VARCHAR(50) NOT NULL,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario) ON DELETE CASCADE
);

CREATE TABLE carrito (
    id_carrito INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario) ON DELETE CASCADE
);

CREATE TABLE carrito_detalles (
    id_detalle_carrito INT AUTO_INCREMENT PRIMARY KEY,
    id_carrito INT,
    id_producto INT,
    cantidad INT NOT NULL,
    FOREIGN KEY (id_carrito) REFERENCES carrito(id_carrito) ON DELETE CASCADE,
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto) ON DELETE CASCADE
);

CREATE TABLE pedidos (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT,
    fecha_pedido TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    estado VARCHAR(50) NOT NULL,
    total DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario) ON DELETE CASCADE
);

CREATE TABLE detalle_pedidos (
    id_detalle_pedido INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT,
    id_producto INT,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido) ON DELETE CASCADE,
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto) ON DELETE CASCADE
);

CREATE TABLE facturas (
    id_factura INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT,
    fecha_emision TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    monto_total DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido) ON DELETE CASCADE
);

CREATE TABLE envios (
    id_envio INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT,
    empresa_envio VARCHAR(50) NOT NULL,
    numero_guia VARCHAR(100) NOT NULL,
    estado_envio VARCHAR(50) NOT NULL,
    FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido) ON DELETE CASCADE
);

CREATE TABLE valoraciones (
    id_valoracion INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT,
    id_producto INT,
    calificacion INT CHECK (calificacion BETWEEN 1 AND 5),
    comentario TEXT,
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario) ON DELETE CASCADE,
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto) ON DELETE CASCADE
);

CREATE TABLE favoritos (
    id_favorito INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT,
    id_producto INT,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario) ON DELETE CASCADE,
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto) ON DELETE CASCADE
);

CREATE TABLE cupones (
    id_cupon INT AUTO_INCREMENT PRIMARY KEY,
    codigo VARCHAR(50) UNIQUE NOT NULL,
    descuento_porcentaje DECIMAL(5, 2) NOT NULL,
    activo BOOLEAN DEFAULT TRUE
);

CREATE TABLE historial_pagos (
    id_historial INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT,
    id_metodo INT,
    monto_pagado DECIMAL(10, 2) NOT NULL,
    fecha_pago TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    estado_pago VARCHAR(50) NOT NULL,
    FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido) ON DELETE CASCADE,
    FOREIGN KEY (id_metodo) REFERENCES metodos_pago(id_metodo) ON DELETE CASCADE
);

INSERT INTO roles (nombre_rol) VALUES 
('Administrador'), ('Cliente'), ('Vendedor'), ('Soporte'), ('Supervisor'),
('Moderador'), ('Proveedor'), ('Invitado'), ('Auditor'), ('Logística'),
('Finanzas'), ('Marketing'), ('Desarrollador'), ('Gerente'), ('Socio'),
('Cajero'), ('Almacenista'), ('Seguridad'), ('Asistente'), ('Analista');

INSERT INTO usuarios (nombre, apellido, correo, contrasena, telefono) VALUES 
('Daniel', 'Rozo', 'roxxodaniel@mail.com', SHA2('SONICOPO18', 256), '3224393586'),
('Ana', 'Pérez', 'ana@mail.com', SHA2('pass123', 256), '3002223344'),
('Luis', 'Rodríguez', 'luis@mail.com', SHA2('pass123', 256), '3003334455'),
('María', 'López', 'maria@mail.com', SHA2('pass123', 256), '3004445566'),
('Jorge', 'Martínez', 'jorge@mail.com', SHA2('pass123', 256), '3005556677'),
('Lucía', 'Fernández', 'lucia@mail.com', SHA2('pass123', 256), '3006667788'),
('Pedro', 'García', 'pedro@mail.com', SHA2('pass123', 256), '3007778899'),
('Sofía', 'Díaz', 'sofia@mail.com', SHA2('pass123', 256), '3008889900'),
('Mateo', 'Álvarez', 'mateo@mail.com', SHA2('pass123', 256), '3009990011'),
('Valeria', 'Romero', 'valeria@mail.com', SHA2('pass123', 256), '3011112233'),
('David', 'Torres', 'david@mail.com', SHA2('pass123', 256), '3012223344'),
('Camila', 'Ruiz', 'camila@mail.com', SHA2('pass123', 256), '3013334455'),
('Gabriel', 'Vargas', 'gabriel@mail.com', SHA2('pass123', 256), '3014445566'),
('Elena', 'Castro', 'elena@mail.com', SHA2('pass123', 256), '3015556677'),
('Diego', 'Ortiz', 'diego@mail.com', SHA2('pass123', 256), '3016667788'),
('Valentina', 'Silva', 'valentina@mail.com', SHA2('pass123', 256), '3017778899'),
('Andrés', 'Mendoza', 'andres@mail.com', SHA2('pass123', 256), '3018889900'),
('Daniela', 'Juárez', 'daniela@mail.com', SHA2('pass123', 256), '3019990011'),
('Manuel', 'Rojas', 'manuel@mail.com', SHA2('pass123', 256), '3021112233'),
('Paula', 'Medina', 'paula@mail.com', SHA2('pass123', 256), '3022223344');

INSERT INTO usuario_roles (id_usuario, id_rol) VALUES 
(1, 1), (2, 2), (3, 2), (4, 3), (5, 2),
(6, 2), (7, 4), (8, 2), (9, 2), (10, 5),
(11, 2), (12, 2), (13, 6), (14, 2), (15, 2),
(16, 7), (17, 2), (18, 2), (19, 8), (20, 2);

INSERT INTO categorias (nombre_categoria, descripcion) VALUES 
('Electrónica', 'Dispositivos y gadgets tecnológicos'),
('Ropa', 'Vestimenta para hombres y mujeres'),
('Hogar', 'Artículos de decoración y cocina'),
('Deportes', 'Equipamiento y ropa deportiva'),
('Juguetes', 'Juegos para niños de todas las edades'),
('Libros', 'Literatura, ciencia y ficción'),
('Belleza', 'Cuidado personal y cosméticos'),
('Automotriz', 'Accesorios para vehículos'),
('Mascotas', 'Alimentos y juguetes para animales'),
('Salud', 'Vitaminas y suplementos'),
('Alimentos', 'Comestibles y abarrotes'),
('Herramientas', 'Equipos de ferretería'),
('Muebles', 'Sillas, escritorios y mesas'),
('Calzado', 'Zapatos y tenis de moda'),
('Jardinería', 'Plantas y herramientas de jardín'),
('Oficina', 'Papelería y artículos de escritorio'),
('Música', 'Instrumentos musicales y accesorios'),
('Cine', 'Películas en formato físico y digital'),
('Videojuegos', 'Consolas y juegos virtuales'),
('Arte', 'Pinturas y materiales artísticos');

INSERT INTO productos (nombre_producto, descripcion, precio, id_categoria) VALUES 
('Smartphone', 'Teléfono inteligente de última generación', 450.00, 1),
('Camisa Casual', 'Camisa de algodón manga larga', 25.50, 2),
('Licuadora', 'Licuadora de 3 velocidades', 60.00, 3),
('Balón de Fútbol', 'Balón profesional cosido a mano', 30.00, 4),
('Muñeca', 'Muñeca articulada con accesorios', 15.00, 5),
('Novela de Ciencia Ficción', 'Libro de pasta blanda', 18.99, 6),
('Crema Hidratante', 'Crema facial para piel seca', 12.50, 7),
('Soporte Celular Auto', 'Soporte magnético para rejilla', 9.99, 8),
('Comida para Perro', 'Bolsa de 10kg sabor pollo', 35.00, 9),
('Vitamina C', 'Frasco de 100 tabletas', 14.00, 10),
('Café Molido', 'Café tostado colombiano 500g', 8.50, 11),
('Taladro Percutor', 'Taladro eléctrico 600W', 75.00, 12),
('Silla de Oficina', 'Silla ergonómica ajustable', 120.00, 13),
('Tenis Deportivos', 'Zapatillas para correr', 55.00, 14),
('Manguera de Jardín', 'Manguera flexible de 15 metros', 22.00, 15),
('Cuaderno Profesional', 'Cuaderno de 100 hojas raya', 2.50, 16),
('Guitarra Acústica', 'Guitarra estándar de madera', 150.00, 17),
('Película Blu-Ray', 'Película de acción en alta definición', 19.99, 18),
('Consola de Videojuegos', 'Consola con 1 control incluido', 299.99, 19),
('Set de Pinturas', 'Kit de 12 óleos con pinceles', 24.99, 20);

INSERT INTO inventario (id_producto, stock, ubicacion_bodega) VALUES 
(1, 50, 'Bodega A'), (2, 120, 'Bodega B'), (3, 40, 'Bodega A'), (4, 85, 'Bodega C'),
(5, 60, 'Bodega B'), (6, 200, 'Bodega D'), (7, 150, 'Bodega A'), (8, 90, 'Bodega C'),
(9, 75, 'Bodega B'), (10, 110, 'Bodega D'), (11, 300, 'Bodega A'), (12, 25, 'Bodega C'),
(13, 30, 'Bodega B'), (14, 95, 'Bodega D'), (15, 65, 'Bodega A'), (16, 500, 'Bodega C'),
(17, 15, 'Bodega B'), (18, 80, 'Bodega D'), (19, 20, 'Bodega A'), (20, 70, 'Bodega C');

INSERT INTO metodos_pago (nombre_metodo, descripcion) VALUES 
('Tarjeta de Crédito', 'Visa, MasterCard, American Express'),
('Tarjeta de Débito', 'Cuentas de ahorros y corrientes'),
('PayPal', 'Pago seguro en línea'),
('Efectivo contra entrega', 'Pago al recibir el producto'),
('Transferencia Bancaria', 'PSE o transferencia directa'),
('Nequi', 'Billetera digital'),
('Daviplata', 'Billetera digital'),
('Bitcoin', 'Criptomoneda'),
('Apple Pay', 'Pago móvil'),
('Google Pay', 'Pago móvil'),
('Cheque', 'Pago comercial'),
('Saldo a favor', 'Billetera interna'),
('Crédito Tienda', 'Financiamiento directo'),
('Pago en OXXO', 'Efectivo en puntos de pago'),
('Western Union', 'Giro internacional'),
('Mercado Pago', 'Plataforma de pagos'),
('Zelle', 'Transferencia internacional'),
('Venmo', 'Pago digital'),
('Cryptopay', 'Pago en criptomonedas alternas'),
('Vale de Despensa', 'Vales empresariales');

INSERT INTO direcciones (id_usuario, ciudad, pais, calle, codigo_postal) VALUES 
(1, 'Bogotá', 'Colombia', 'Calle 100 # 15-20', '110111'),
(2, 'Medellín', 'Colombia', 'Carrera 45 # 30-10', '050001'),
(3, 'Cali', 'Colombia', 'Avenida 6N # 20-30', '760001'),
(4, 'Barranquilla', 'Colombia', 'Calle 72 # 50-12', '080001'),
(5, 'Cartagena', 'Colombia', 'Bocagrande Carrera 3 # 5-20', '130001'),
(6, 'Bogotá', 'Colombia', 'Transversal 55 # 12-40', '111121'),
(7, 'Medellín', 'Colombia', 'Calle 10 # 40-20', '050021'),
(8, 'Cali', 'Colombia', 'Calle 5 # 70-15', '760032'),
(9, 'Bogotá', 'Colombia', 'Calle 53 # 20-10', '110221'),
(10, 'Bucaramanga', 'Colombia', 'Carrera 27 # 45-30', '680001'),
(11, 'Manizales', 'Colombia', 'Avenida Santander # 60-12', '170001'),
(12, 'Pereira', 'Colombia', 'Calle 14 # 7-30', '660001'),
(13, 'Bogotá', 'Colombia', 'Calle 80 # 11-45', '110911'),
(14, 'Cúcuta', 'Colombia', 'Avenida 0 # 10-20', '540001'),
(15, 'Ibagué', 'Colombia', 'Carrera 5 # 25-10', '730001'),
(16, 'Villavicencio', 'Colombia', 'Calle 33 # 40-15', '500001'),
(17, 'Santa Marta', 'Colombia', 'Carrera 1 # 20-10', '470001'),
(18, 'Bogotá', 'Colombia', 'Calle 127 # 19-30', '110131'),
(19, 'Medellín', 'Colombia', 'Carrera 70 # 40-50', '050031'),
(20, 'Cali', 'Colombia', 'Calle 14 # 80-25', '760043');

INSERT INTO carrito (id_usuario) VALUES 
(1), (2), (3), (4), (5), (6), (7), (8), (9), (10),
(11), (12), (13), (14), (15), (16), (17), (18), (19), (20);

INSERT INTO carrito_detalles (id_carrito, id_producto, cantidad) VALUES 
(1, 1, 1), (2, 3, 2), (3, 5, 1), (4, 2, 3), (5, 4, 1),
(6, 6, 2), (7, 8, 1), (8, 7, 4), (9, 10, 1), (10, 9, 2),
(11, 12, 1), (12, 11, 3), (13, 14, 1), (14, 13, 1), (15, 16, 5),
(16, 15, 2), (17, 18, 1), (18, 17, 1), (19, 20, 2), (20, 19, 1);

INSERT INTO pedidos (id_usuario, estado, total) VALUES 
(1, 'Entregado', 450.00), (2, 'En proceso', 120.00), (3, 'Pendiente', 15.00),
(4, 'Enviado', 76.50), (5, 'Entregado', 30.00), (6, 'Cancelado', 37.98),
(7, 'Entregado', 9.99), (8, 'En proceso', 50.00), (9, 'Entregado', 14.00),
(10, 'Enviado', 35.00), (11, 'Entregado', 75.00), (12, 'Pendiente', 25.50),
(13, 'En proceso', 120.00), (14, 'Entregado', 55.00), (15, 'Enviado', 110.00),
(16, 'Entregado', 5.00), (17, 'Pendiente', 150.00), (18, 'En proceso', 19.99),
(19, 'Entregado', 599.98), (20, 'Enviado', 24.99);

INSERT INTO detalle_pedidos (id_pedido, id_producto, cantidad, precio_unitario) VALUES 
(1, 1, 1, 450.00), (2, 3, 2, 60.00), (3, 5, 1, 15.00), (4, 2, 3, 25.50), (5, 4, 1, 30.00),
(6, 6, 2, 18.99), (7, 8, 1, 9.99), (8, 7, 4, 12.50), (9, 10, 1, 14.00), (10, 9, 1, 35.00),
(11, 12, 1, 75.00), (12, 2, 1, 25.50), (13, 13, 1, 120.00), (14, 14, 1, 55.00), (15, 15, 5, 22.00),
(16, 16, 2, 2.50), (17, 17, 1, 150.00), (18, 18, 1, 19.99), (19, 19, 2, 299.99), (20, 20, 1, 24.99);

INSERT INTO facturas (id_pedido, monto_total) VALUES 
(1, 450.00), (2, 120.00), (3, 15.00), (4, 76.50), (5, 30.00),
(6, 37.98), (7, 9.99), (8, 50.00), (9, 14.00), (10, 35.00),
(11, 75.00), (12, 25.50), (13, 120.00), (14, 55.00), (15, 110.00),
(16, 5.00), (17, 150.00), (18, 19.99), (19, 599.98), (20, 24.99);

INSERT INTO envios (id_pedido, empresa_envio, numero_guia, estado_envio) VALUES 
(1, 'Servientrega', 'GUIA1001', 'Entregado'), (2, 'Deprisa', 'GUIA1002', 'En tránsito'),
(3, 'TCC', 'GUIA1003', 'En bodega'), (4, 'Coordinadora', 'GUIA1004', 'En camino'),
(5, 'Servientrega', 'GUIA1005', 'Entregado'), (6, 'Deprisa', 'GUIA1006', 'Cancelado'),
(7, 'TCC', 'GUIA1007', 'Entregado'), (8, 'Coordinadora', 'GUIA1008', 'En camino'),
(9, 'Servientrega', 'GUIA1009', 'Entregado'), (10, 'Deprisa', 'GUIA1010', 'En tránsito'),
(11, 'TCC', 'GUIA1011', 'Entregado'), (12, 'Coordinadora', 'GUIA1012', 'En bodega'),
(13, 'Servientrega', 'GUIA1013', 'En tránsito'), (14, 'Deprisa', 'GUIA1014', 'Entregado'),
(15, 'TCC', 'GUIA1015', 'En camino'), (16, 'Coordinadora', 'GUIA1016', 'Entregado'),
(17, 'Servientrega', 'GUIA1017', 'En bodega'), (18, 'Deprisa', 'GUIA1018', 'En tránsito'),
(19, 'TCC', 'GUIA1019', 'Entregado'), (20, 'Coordinadora', 'GUIA1020', 'En camino');

INSERT INTO valoraciones (id_usuario, id_producto, calificacion, comentario) VALUES 
(1, 1, 5, 'Excelente producto, muy recomendado'),
(2, 3, 4, 'Buena calidad, funciona bien'),
(3, 5, 5, 'A mi hija le encantó'),
(4, 2, 3, 'La tela es un poco delgada'),
(5, 4, 5, 'Excelente balón para entrenar'),
(6, 6, 4, 'Buena lectura, entretenido'),
(7, 8, 5, 'Sostiene el celular muy firme'),
(8, 7, 4, 'Hidrata muy bien la piel'),
(9, 10, 5, 'Muy buenas vitaminas'),
(10, 9, 5, 'A mi perro le gusta mucho'),
(11, 12, 4, 'Tiene muy buena potencia'),
(12, 11, 5, 'El café tiene un aroma increíble'),
(13, 13, 4, 'Cómoda para trabajar muchas horas'),
(14, 14, 3, 'Están bien, pero un poco justos'),
(15, 15, 4, 'Flexible y no se dobla fácilmente'),
(16, 16, 5, 'Excelente calidad de papel'),
(17, 17, 4, 'Suena muy bien para el precio'),
(18, 18, 5, 'La calidad de imagen es genial'),
(19, 19, 5, 'La mejor consola de todas'),
(20, 20, 4, 'Buenos colores y texturas');

INSERT INTO favoritos (id_usuario, id_producto) VALUES 
(1, 1), (2, 3), (3, 5), (4, 2), (5, 4),
(6, 6), (7, 8), (8, 7), (9, 10), (10, 9),
(11, 12), (12, 11), (13, 14), (14, 13), (15, 16),
(16, 15), (17, 18), (18, 17), (19, 20), (20, 19);

INSERT INTO cupones (codigo, descuento_porcentaje, activo) VALUES 
('DESC10', 10.00, TRUE), ('PROMO20', 20.00, TRUE), ('BIENVENIDA', 15.00, TRUE),
('OFERTA5', 5.00, TRUE), ('BLACKFRIDAY', 50.00, FALSE), ('VERANO25', 25.00, TRUE),
('NAVIDAD30', 30.00, FALSE), ('FLASH10', 10.00, TRUE), ('SUPER50', 50.00, TRUE),
('VIPUSER', 12.50, TRUE), ('PRIMERA', 20.00, TRUE), ('ESPECIAL', 10.00, TRUE),
('ANIVERSARIO', 35.00, TRUE), ('REGALO', 5.00, TRUE), ('CLUB', 15.00, TRUE),
('LOCURA', 40.00, FALSE), ('SECRETO', 22.00, TRUE), ('GOLDEN', 18.00, TRUE),
('EXPRESS', 8.00, TRUE), ('FINAL', 60.00, FALSE);

INSERT INTO historial_pagos (id_pedido, id_metodo, monto_pagado, estado_pago) VALUES 
(1, 1, 450.00, 'Aprobado'), (2, 2, 120.00, 'Pendiente'), (3, 3, 15.00, 'Aprobado'),
(4, 4, 76.50, 'Aprobado'), (5, 5, 30.00, 'Aprobado'), (6, 6, 37.98, 'Rechazado'),
(7, 7, 9.99, 'Aprobado'), (8, 8, 50.00, 'Pendiente'), (9, 9, 14.00, 'Aprobado'),
(10, 10, 35.00, 'Aprobado'), (11, 11, 75.00, 'Aprobado'), (12, 12, 25.50, 'Pendiente'),
(13, 13, 120.00, 'Aprobado'), (14, 14, 55.00, 'Aprobado'), (15, 15, 110.00, 'Aprobado'),
(16, 16, 5.00, 'Aprobado'), (17, 17, 150.00, 'Pendiente'), (18, 18, 19.99, 'Aprobado'),
(19, 19, 599.98, 'Aprobado'), (20, 20, 24.99, 'Aprobado');