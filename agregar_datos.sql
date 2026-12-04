-- usar la base de datos para agregarle los datos
use Tienda_TecnologiaBD;

-- 5. Insertar las categorias con su debida descripcion
insert into categoria (nombreCategoria, descripcion) values
('Computadores', 'Laptops y equipos de escritorio'),
('Perifericos', 'Teclados, mouses y demas accesorios de entrada'),
('Almacenamiento', 'Memorias USB, discos SSD, HDD y unidades de almacenamiento externas'),
('Telefonia', 'Telefonos android, iphone y accesorios móviles'),
('Redes', 'Routers, switches, puntos de acceso y cables de red');

-- 6. Insertar 8 productos
insert into producto (nombreProducto, marca, precio, stock, categoriaID) values
('Laptop IdeaPad Slim 3', 'Lenovo', 1850000.00, 8, 1),
('PC Escritorio ProDesk 400', 'HP', 2400000.00, 5, 1),
('Mouse inalambrico M170', 'Logitech', 65000.00, 25, 2),
('Teclado mecanico K120', 'Logitech', 120000.00, 15, 2),
('Memoria USB 64GB', 'Kingston', 45000.00, 30, 3),
('SSD NVMe 1TB', 'Samsung', 320000.00, 9, 3),
('Galaxy A55 5G', 'Samsung', 1450000.00, 6, 4),
('Router Archer C6', 'TP-Link', 180000.00, 4, 5);

set sql_safe_updates = 0;

-- 7. Modificar el precio del mouse a 70000
update producto set precio = 70000.00 where nombreProducto = 'Mouse inalambrico M170';

-- 8. Actualizar el stock del Router a 10 unidades
update producto set stock = 10 where nombreProducto = 'Router Archer C6';

-- 9. Eliminar producto memoria de la tabla producto
delete from producto where nombreProducto = 'Memoria USB 64GB';