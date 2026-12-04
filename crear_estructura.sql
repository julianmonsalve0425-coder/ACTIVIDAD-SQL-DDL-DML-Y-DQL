-- 1. Crear la base de datos, si no existe genera error
create database if not exists Tienda_TecnologiaBD;

-- 2. Usar la base de datos creada
use Tienda_TecnologiaBD;

-- 3. Crear la tabla categoria con sus respectivos atributos
create table categoria (
categoriaID int auto_increment primary key,
nombreCategoria varchar(60) not null,
descripcion varchar(150)
);

-- 4. Crear la tabla producto con sus respectivos atributos
create table producto (
productoID int auto_increment primary key,
nombreProducto varchar(100) not null,
marca varchar(50),
precio decimal(10, 2) not null,
stock int not null default 0,
categoriaID int not null,
constraint fk_productoCategoria
foreign key (categoriaID) references categoria(categoriaID)
);