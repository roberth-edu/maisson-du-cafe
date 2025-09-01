create database maisoon_du_cafe
go
use maisoon_du_cafe
go

--------------------------------------------definimos roles y sus campos------------------------------------
create table roles
(
idRol INT PRIMARY KEY identity(1,1),
nombreRol varchar(100) not null
)

create table usuarios
(
idUsuario INT PRIMARY KEY identity(1,1),
nombreUsuario varchar(100) not null,
telefono int,
email varchar(100),
salario decimal(7,2),
contraseña varchar(100),
fechaInicioContrato date,
idRol int,
constraint fkRol foreign key (idRol) references roles(idRol) on delete cascade,
)
-------------------------------------el almacen (ayuda me costo mucho)----------------------------------------------------
create table categoria_productos (
idCategoria int identity(1,1) primary key,
nombreCategoria varchar(100) not null,
descripcionCategotria varchar(255)
);

create table productos (
idProducto int identity(1,1) primary key,
nombreProducto varchar(100) not null,
descripcionProducto varchar(255),
idCategoria int,
precioUnitario decimal(10,2) check (PrecioUnitario<0),
CostoUnitario decimal(10,2) check (CostoUnitario<0),
constraint fkcategoria FOREIGN KEY (idCategoria) REFERENCES categoria_productos(idCategoria)on delete cascade,
);

create table inventarios (
idInventario int identity(1,1) primary key,
cantidadInventario int not null default 0 check (cantidadInventario >= 0),
puntoReorden int,
ultimaActualizacion date,
idProducto int,
constraint fkProducto foreign key (idProducto) references productos(idProducto) on delete cascade
);

-------------------------ventas------------------------------------------------------------------------
create table ventas
(
idVenta int identity(1,1) primary key,
totalVenta float not null check(totalVenta>0),
fechaVenta date not null,
estadoVenta varchar(100),
idUsuario int,
idProducto int,
constraint fkProductos foreign key (idProducto) references productos(idProducto) on delete cascade,
constraint fkUsuarios foreign key (idUsuario) references usuarios(idUsuario) on delete cascade
)

create table detalleVentas
(
idDetalleVenta int identity(1,1) primary key,
productoVenta varchar(100),
cantidadVenta int not null check (cantidadVenta > 0),
subtotal float not null,
id_venta int,
constraint fkVenta foreign key (id_venta) references Ventas(idVenta) on delete cascade,
)

create view calcularGanancia as
select sum(cantidadInventario * precioUnitario) as total 
from inventarios
inner join
productos on productos.idProducto = inventarios.idProducto

