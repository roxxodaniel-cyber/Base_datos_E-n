USE eon_ecommerce;

SET SQL_SAFE_UPDATES = 0;


-- Consultas SELECT

SELECT * FROM productos;
SELECT nombre_producto, precio FROM productos WHERE precio > 50.00;
SELECT u.nombre, c.apellido FROM users u INNER JOIN compradores c ON u.id_usuario = c.id_usuario WHERE c.apellido LIKE 'G%';
SELECT nombre_categoria, descripcion FROM categoria;
SELECT id_producto, stock FROM inventario WHERE stock < 50;
SELECT nombre_metodo FROM metodos_pago;
SELECT id_pedido, total FROM pedidos WHERE estado = 'Entregado';
SELECT codigo, descuento_porcentaje FROM cupones WHERE activo = 1;
SELECT id_producto, comentario FROM valoracion WHERE calificacion = 5;
SELECT numero_guia, estado_envio FROM envios WHERE empresa_envio = 'Servientrega';
SELECT * FROM historial_pagos;


-- DELETE

DELETE FROM productos WHERE id_producto = 20;
DELETE FROM users WHERE id_usuario = 20;
DELETE FROM categoria WHERE id_categoria = 20;
DELETE FROM favoritos WHERE id_favorito = 20;
DELETE FROM direcciones WHERE id_direccion = 20;
DELETE FROM metodos_pago WHERE id_metodo = 20;
DELETE FROM carrito_detalles WHERE id_detalle_carrito = 20;


-- UPDATE

UPDATE productos SET precio = 500.00 WHERE id_producto = 1;
UPDATE inventario SET stock = 100 WHERE id_producto = 2;
UPDATE pedidos SET estado = 'Entregado' WHERE id_pedido = 3;
UPDATE vendedores SET telefono = '3009998877' WHERE id_usuario = 1;
UPDATE categoria SET descripcion = 'Dispositivos de última tecnología' WHERE id_categoria = 1;
UPDATE cupones SET activo = 0 WHERE id_cupon = 5;
UPDATE direcciones SET ciudad = 'Medellín' WHERE id_direccion = 1;
UPDATE envios SET empresa_envio = 'Deprisa' WHERE id_envio = 1;
UPDATE valoracion SET comentario = 'Muy buen producto actualizado' WHERE id_valoracion = 1;
UPDATE historial_pagos SET monto_pagado = 460.00 WHERE id_historial = 1;

-- Consultas INNER JOIN


SELECT p.nombre_producto, c.nombre_categoria FROM productos p INNER JOIN categoria c ON p.id_categoria = c.id_categoria;
SELECT u.nombre, d.ciudad, d.pais FROM users u INNER JOIN direcciones d ON u.id_usuario = d.id_usuario;
SELECT p.id_pedido, u.nombre, p.total FROM pedidos p INNER JOIN compradores c ON p.id_comprador = c.id_comprador INNER JOIN users u ON c.id_usuario = u.id_usuario;
SELECT p.nombre_producto, i.stock, i.ubicacion_bodega FROM productos p INNER JOIN inventario i ON p.id_producto = i.id_producto;
SELECT pe.id_pedido, f.monto_total, f.fecha_emision FROM pedidos pe INNER JOIN facturas f ON pe.id_pedido = f.id_pedido;
SELECT p.id_pedido, e.empresa_envio, e.numero_guia FROM pedidos p INNER JOIN envios e ON p.id_pedido = e.id_pedido;
SELECT u.nombre, pr.nombre_producto, v.calificacion FROM valoracion v INNER JOIN compradores c ON v.id_comprador = c.id_comprador INNER JOIN users u ON c.id_usuario = u.id_usuario INNER JOIN productos pr ON v.id_producto = pr.id_producto;
SELECT c.id_carrito, pr.nombre_producto, cd.cantidad FROM carrito c INNER JOIN carrito_detalles cd ON c.id_carrito = cd.id_carrito INNER JOIN productos pr ON cd.id_producto = pr.id_producto;
SELECT hp.id_historial, mp.nombre_metodo, hp.monto_pagado FROM historial_pagos hp INNER JOIN metodos_pago mp ON hp.id_metodo = mp.id_metodo;
SELECT u.nombre, r.name AS nombre_rol FROM users u INNER JOIN roles r ON u.id_rol = r.id_rol;


-- Consultas LEFT JOIN

SELECT u.nombre, p.id_pedido FROM users u LEFT JOIN compradores c ON u.id_usuario = c.id_usuario LEFT JOIN pedidos p ON c.id_comprador = p.id_comprador;
SELECT c.nombre_categoria, p.nombre_producto FROM categoria c LEFT JOIN productos p ON c.id_categoria = p.id_categoria;
SELECT pr.nombre_producto, i.stock FROM productos pr LEFT JOIN inventario i ON pr.id_producto = i.id_producto;
SELECT u.nombre, d.ciudad FROM users u LEFT JOIN direcciones d ON u.id_usuario = d.id_usuario;
SELECT p.id_pedido, f.id_factura FROM pedidos p LEFT JOIN facturas f ON p.id_pedido = f.id_pedido;
SELECT p.id_pedido, e.estado_envio FROM pedidos p LEFT JOIN envios e ON p.id_pedido = e.id_pedido;
SELECT mp.nombre_metodo, hp.monto_pagado FROM metodos_pago mp LEFT JOIN historial_pagos hp ON mp.id_metodo = hp.id_metodo;
SELECT pr.nombre_producto, v.calificacion FROM productos pr LEFT JOIN valoracion v ON pr.id_producto = v.id_producto;
SELECT u.nombre, c.id_carrito FROM users u LEFT JOIN compradores comp ON u.id_usuario = comp.id_usuario LEFT JOIN carrito c ON comp.id_comprador = c.id_comprador;
SELECT r.name AS nombre_rol, u.id_usuario FROM roles r LEFT JOIN users u ON r.id_rol = u.id_rol;


-- Consultas RIGHT JOIN

SELECT u.nombre, p.id_pedido FROM pedidos p INNER JOIN compradores c ON p.id_comprador = c.id_comprador RIGHT JOIN users u ON c.id_usuario = u.id_usuario;
SELECT c.nombre_categoria, p.nombre_producto FROM productos p RIGHT JOIN categoria c ON c.id_categoria = p.id_categoria;
SELECT p.nombre_producto, i.stock FROM inventario i RIGHT JOIN productos p ON i.id_producto = p.id_producto;
SELECT u.nombre, d.calle FROM direcciones d RIGHT JOIN users u ON d.id_usuario = u.id_usuario;
SELECT p.id_pedido, f.monto_total FROM facturas f RIGHT JOIN pedidos p ON f.id_pedido = p.id_pedido;
SELECT p.id_pedido, e.numero_guia FROM envios e RIGHT JOIN pedidos p ON e.id_pedido = p.id_pedido;
SELECT mp.nombre_metodo, hp.monto_pagado FROM historial_pagos hp RIGHT JOIN metodos_pago mp ON hp.id_metodo = mp.id_metodo;
SELECT pr.nombre_producto, v.comentario FROM valoracion v RIGHT JOIN productos pr ON v.id_producto = pr.id_producto;
SELECT u.nombre, c.id_carrito FROM carrito c INNER JOIN compradores comp ON c.id_comprador = comp.id_comprador RIGHT JOIN users u ON comp.id_usuario = u.id_usuario;
SELECT c.id_carrito, cd.cantidad FROM carrito_detalles cd RIGHT JOIN carrito c ON cd.id_carrito = c.id_carrito;


-- Subconsultas en SELECT

SELECT u.nombre, (SELECT COUNT(*) FROM pedidos p INNER JOIN compradores c ON p.id_comprador = c.id_comprador WHERE c.id_usuario = u.id_usuario) AS total_pedidos FROM users u;
SELECT nombre_producto, (SELECT stock FROM inventario WHERE inventario.id_producto = productos.id_producto) AS stock_actual FROM productos;
SELECT nombre_categoria, (SELECT COUNT(*) FROM productos WHERE productos.id_categoria = categoria.id_categoria) AS total_productos FROM categoria;
SELECT nombre, (SELECT COUNT(*) FROM direcciones WHERE direcciones.id_usuario = users.id_usuario) AS total_direcciones FROM users;
SELECT u.nombre, (SELECT COUNT(*) FROM favoritos f INNER JOIN compradores c ON f.id_comprador = c.id_comprador WHERE c.id_usuario = u.id_usuario) AS total_favoritos FROM users u;
SELECT nombre_producto, precio, (SELECT AVG(precio) FROM productos) AS promedio_general FROM productos;
SELECT id_pedido, total, (SELECT monto_total FROM facturas WHERE facturas.id_pedido = pedidos.id_pedido) AS monto_factura FROM pedidos;
SELECT u.nombre, (SELECT COUNT(*) FROM valoracion v INNER JOIN compradores c ON v.id_comprador = c.id_comprador WHERE c.id_usuario = u.id_usuario) AS total_valoraciones FROM users u;
SELECT nombre_metodo, (SELECT COUNT(*) FROM historial_pagos WHERE historial_pagos.id_metodo = metodos_pago.id_metodo) AS total_usos FROM metodos_pago;
SELECT nombre_producto, (SELECT SUM(cantidad) FROM detalles_pedido WHERE detalles_pedido.id_producto = productos.id_producto) AS total_vendido FROM productos;


-- Subconsultas en FROM

SELECT * FROM (SELECT id_categoria, AVG(precio) AS promedio FROM productos GROUP BY id_categoria) AS sub;
SELECT * FROM (SELECT c.id_usuario, SUM(p.total) AS total_gastado FROM pedidos p INNER JOIN compradores c ON p.id_comprador = c.id_comprador GROUP BY c.id_usuario) AS sub;
SELECT * FROM (SELECT ubicacion_bodega, SUM(stock) AS total_stock FROM inventario GROUP BY ubicacion_bodega) AS sub;
SELECT * FROM (SELECT id_categoria, COUNT(*) AS cantidad FROM productos GROUP BY id_categoria) AS sub;
SELECT * FROM (SELECT id_producto, AVG(calificacion) AS promedio_calificacion FROM valoracion GROUP BY id_producto) AS sub;
SELECT * FROM (SELECT estado, COUNT(*) AS total FROM pedidos GROUP BY estado) AS sub;
SELECT * FROM (SELECT id_categoria, MAX(precio) AS max_precio FROM productos GROUP BY id_categoria) AS sub;
SELECT * FROM (SELECT pais, COUNT(*) AS total FROM direcciones GROUP BY pais) AS sub;
SELECT * FROM (SELECT id_metodo, SUM(monto_pagado) AS total_pagado FROM historial_pagos GROUP BY id_metodo) AS sub;
SELECT * FROM (SELECT descuento_porcentaje, COUNT(*) AS total FROM cupones GROUP BY descuento_porcentaje) AS sub;


-- Subconsultas en WHERE

SELECT * FROM productos WHERE precio > (SELECT AVG(precio) FROM productos);
SELECT * FROM users WHERE id_usuario IN (SELECT c.id_usuario FROM compradores c INNER JOIN pedidos p ON c.id_comprador = p.id_comprador);
SELECT * FROM productos WHERE id_producto IN (SELECT id_producto FROM inventario WHERE stock > 50);
SELECT * FROM pedidos WHERE total > (SELECT AVG(total) FROM pedidos);
SELECT * FROM categoria WHERE id_categoria IN (SELECT id_categoria FROM productos);
SELECT * FROM users WHERE id_usuario IN (SELECT id_usuario FROM direcciones);
SELECT * FROM productos WHERE id_producto IN (SELECT id_producto FROM valoracion WHERE calificacion = 5);
SELECT * FROM metodos_pago WHERE id_metodo IN (SELECT id_metodo FROM historial_pagos);
SELECT * FROM cupones WHERE descuento_porcentaje > (SELECT AVG(descuento_porcentaje) FROM cupones);
SELECT * FROM users WHERE id_usuario IN (SELECT c.id_usuario FROM compradores c INNER JOIN favoritos f ON c.id_comprador = f.id_comprador);


-- Subconsultas en UPDATE

UPDATE productos SET precio = precio * 1.10 WHERE id_categoria IN (SELECT id_categoria FROM categoria WHERE nombre_categoria = 'Camisetas y Tops');
UPDATE pedidos SET estado = 'Procesado' WHERE id_comprador IN (SELECT c.id_comprador FROM compradores c INNER JOIN users u ON c.id_usuario = u.id_usuario WHERE u.nombre = 'Laura');
UPDATE inventario SET stock = stock + 10 WHERE id_producto IN (SELECT id_producto FROM productos WHERE precio < 20);
UPDATE categoria SET descripcion = 'Categoría de productos premium' WHERE id_categoria IN (SELECT id_categoria FROM productos WHERE precio > 200);
UPDATE vendedores SET telefono = '0000000000' WHERE id_usuario NOT IN (SELECT c.id_usuario FROM compradores c INNER JOIN pedidos p ON c.id_comprador = p.id_comprador);
UPDATE envios SET estado_envio = 'Completado' WHERE id_pedido IN (SELECT id_pedido FROM pedidos WHERE estado = 'Entregado');
UPDATE valoracion SET calificacion = 5 WHERE id_comprador IN (SELECT c.id_comprador FROM compradores c INNER JOIN users u ON c.id_usuario = u.id_usuario WHERE u.correo = 'claurag@eon.com');
UPDATE historial_pagos SET monto_pagado = monto_pagado * 1.05 WHERE id_pedido IN (SELECT id_pedido FROM pedidos WHERE total > 100);
UPDATE direcciones SET ciudad = 'Bogotá D.C.' WHERE id_usuario IN (SELECT id_usuario FROM compradores WHERE apellido = 'Gómez');


-- Subconsultas en DELETE

DELETE FROM productos WHERE id_producto NOT IN (SELECT id_producto FROM inventario);
DELETE FROM users WHERE id_usuario NOT IN (SELECT c.id_usuario FROM compradores c INNER JOIN pedidos p ON c.id_comprador = p.id_comprador);
DELETE FROM valoracion WHERE calificacion < (SELECT avg_val FROM (SELECT AVG(calificacion) AS avg_val FROM valoracion) AS temp);
DELETE FROM productos WHERE precio > (SELECT avg_precio FROM (SELECT AVG(precio) AS avg_precio FROM productos) AS temp);
DELETE FROM carrito WHERE id_comprador NOT IN (SELECT id_comprador FROM compradores);
DELETE FROM favoritos WHERE id_producto IN (SELECT id_producto FROM productos WHERE precio > 200);
DELETE FROM cupones WHERE activo = 0 AND descuento_porcentaje < (SELECT avg_desc FROM (SELECT AVG(descuento_porcentaje) AS avg_desc FROM cupones) AS temp);
DELETE FROM direcciones WHERE id_usuario IN (SELECT id_usuario FROM users WHERE correo = 'invitado@mail.com');
DELETE FROM detalles_pedido WHERE id_producto IN (SELECT id_producto FROM productos WHERE precio < 3);
DELETE FROM historial_pagos WHERE id_metodo IN (SELECT id_metodo FROM metodos_pago WHERE nombre_metodo = 'Cheque');


-- Módulo de Comparación de Productos

-- Comparar el precio y stock de un producto específico (ej: ID 1) en todas las bodegas disponibles
SELECT p.nombre_producto, p.precio, i.stock, i.ubicacion_bodega 
FROM productos p
INNER JOIN inventario i ON p.id_producto = i.id_producto
WHERE p.id_producto = 1;

-- Comparar qué productos tienen el precio más bajo en todo el mercado para ayudar al comprador
SELECT p.nombre_producto, p.precio, c.nombre_categoria 
FROM productos p
INNER JOIN categoria c ON p.id_categoria = c.id_categoria
ORDER BY p.precio ASC;

-- Encontrar productos similares o de la misma categoría que superen una calificación de 4 estrellas para comparar opciones
SELECT p.nombre_producto, p.precio, v.calificacion, v.comentario 
FROM productos p
INNER JOIN valoracion v ON p.id_producto = v.id_producto
WHERE v.calificacion >= 4;


-- Módulo de Rastreo de Lugares Físicos y Envíos

-- Rastrear la ubicación exacta del inventario (bodegas físicas de los vendedores) para un producto
SELECT p.nombre_producto, i.stock, i.ubicacion_bodega 
FROM inventario i
INNER JOIN productos p ON i.id_producto = p.id_producto
WHERE i.ubicacion_bodega = 'Bodega Norte - Pasillo A1';

-- Consultar la dirección física completa del comprador asociada a un pedido específico
SELECT p.id_pedido, u.nombre, c.apellido, d.calle, d.ciudad, d.pais, d.codigo_postal 
FROM pedidos p
INNER JOIN compradores c ON p.id_comprador = c.id_comprador
INNER JOIN users u ON c.id_usuario = u.id_usuario
INNER JOIN direcciones d ON p.id_direccion = d.id_direccion;

-- Rastrear el estado actual del envío y la empresa transportadora de un pedido
SELECT pe.id_pedido, u.nombre AS cliente, e.empresa_envio, e.numero_guia, e.estado_envio 
FROM envios e
INNER JOIN pedidos pe ON e.id_pedido = pe.id_pedido
INNER JOIN compradores c ON pe.id_comprador = c.id_comprador
INNER JOIN users u ON c.id_usuario = u.id_usuario;


-- Funcionalidades Clave de Marketplace para PyMEs

-- Ver los productos que un usuario tiene guardados en su carrito de compras con sus respectivos precios
SELECT c.id_carrito, u.nombre AS cliente, p.nombre_producto, cd.cantidad, p.precio 
FROM carrito c
INNER JOIN compradores comp ON c.id_comprador = comp.id_comprador
INNER JOIN users u ON comp.id_usuario = u.id_usuario
INNER JOIN carrito_detalles cd ON c.id_carrito = cd.id_carrito
INNER JOIN productos p ON cd.id_producto = p.id_producto;

-- Consultar el historial de pagos y el método utilizado en cada venta realizada
SELECT hp.id_historial, pe.id_pedido, mp.nombre_metodo, hp.monto_pagado, hp.estado_pago 
FROM historial_pagos hp
INNER JOIN pedidos pe ON hp.id_pedido = pe.id_pedido
INNER JOIN metodos_pago mp ON hp.id_metodo = mp.id_metodo;

-- Filtrar cupones de descuento activos para aplicarlos en las compras de la plataforma
SELECT codigo, descuento_porcentaje 
FROM cupones 
WHERE activo = 1;

-- Listar los productos que los usuarios han marcado como favoritos para impulsar recomendaciones de compra
SELECT u.nombre AS usuario, p.nombre_producto, p.precio 
FROM favoritos f
INNER JOIN compradores c ON f.id_comprador = c.id_comprador
INNER JOIN users u ON c.id_usuario = u.id_usuario
INNER JOIN productos p ON f.id_producto = p.id_producto;

SET SQL_SAFE_UPDATES = 1;