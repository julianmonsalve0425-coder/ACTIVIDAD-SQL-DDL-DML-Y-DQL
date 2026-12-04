use Tienda_TecnologiaBD;

-- 10. Consultar todos los registros de la tabla categoria
select * from categoria;

-- 11. Consultar todos los productos registrados de la tabla producto
select * from producto;

-- 12. Mostrar unicamente nombre, marca y precio
select nombreProducto, marca, precio from producto;

-- 13. Consultar productos cuyo precio sea superior a $200.000
select * from producto where precio > 200000;

-- 14. COnsultar productos cuyo stock sea menor o igual a 10
select * from producto where stock <= 10;

-- 15. Mostrar los productos cuya marca sea Logitech
select * from producto where marca = 'Logitech';

-- 16. Consultar productos cuyo precio este entre $100.000 y 1.000.000
select * from producto where precio >= 100000 and precio <= 1000000;
select * from producto where precio between 100000 and 1000000;

-- 17. Mostrar los productos cuyo nombre empiecen con la letra C
select * from producto where left(nombreProducto, 1) = 'C';
select * from producto where nombreProducto like 'C%';

-- 18. Mostrar los productos ordenados por precio de menor a mayor
select * from producto order by precio asc; 

-- 19. Mostrar los productos por stock de mayor a menor 
select * from producto order by stock desc;

-- 20. Mostrar los productos que pertenezcan a las categorias con categoriaID 1 o 2
select * from producto where categoriaID = 1 or categoriaID = 2;
select * from producto where categoriaID in (1, 2);
