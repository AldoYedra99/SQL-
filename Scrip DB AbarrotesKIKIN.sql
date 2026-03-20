
CREATE DATABASE AbarrotesKIKIN;

USE AbarrotesKIKIN;


CREATE TABLE Departamento (
    DepID INT PRIMARY KEY,
    nombreDep VARCHAR(100) NOT NULL
);

CREATE TABLE Producto (
    ProdID INT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL,
    DepID INT NOT NULL,
    CONSTRAINT fk_producto_departamento FOREIGN KEY (DepID) REFERENCES Departamento(DepID)
);

CREATE TABLE Area_Servicio (
    AreaID INT PRIMARY KEY,
    NombreArea VARCHAR(100) NOT NULL
);

CREATE TABLE Cliente (
    Id INT PRIMARY KEY,
    Nombre VARCHAR(100) NOT NULL,
    Telefono VARCHAR(20)
);

CREATE TABLE Empleado (
    Id INT PRIMARY KEY,
    Nombre VARCHAR(100) NOT NULL,
    Apellidos VARCHAR(100) NOT NULL,
    Edad INT,
    Salario DECIMAL(10,2),
    DepID INT NOT NULL,
    AreaID INT NOT NULL,
    CONSTRAINT fk_empleado_departamento FOREIGN KEY (DepID) REFERENCES Departamento(DepID),
    CONSTRAINT fk_empleado_area FOREIGN KEY (AreaID) REFERENCES Area_Servicio(AreaID)
);

CREATE TABLE Venta (
    VentaID INT PRIMARY KEY,
    Fecha DATE NOT NULL,
    Total DECIMAL(10,2) NOT NULL,
    ClienteID INT NOT NULL,
    EmpleadoID INT NOT NULL,
    CONSTRAINT fk_venta_cliente FOREIGN KEY (ClienteID) REFERENCES Cliente(Id),
    CONSTRAINT fk_venta_empleado FOREIGN KEY (EmpleadoID) REFERENCES Empleado(Id)
);

CREATE TABLE DetalleVenta (
    DetalleID INT PRIMARY KEY,
    VentaID INT NOT NULL,
    ProdID INT NOT NULL,
    Cantidad INT NOT NULL,
    CONSTRAINT fk_detalle_venta FOREIGN KEY (VentaID) REFERENCES Venta(VentaID),
    CONSTRAINT fk_detalle_producto FOREIGN KEY (ProdID) REFERENCES Producto(ProdID)
);

-- Índices para mejorar el rendimiento
CREATE INDEX idx_producto_dep ON Producto(DepID);
CREATE INDEX idx_empleado_dep ON Empleado(DepID);
CREATE INDEX idx_empleado_area ON Empleado(AreaID);
CREATE INDEX idx_venta_cliente ON Venta(ClienteID);
CREATE INDEX idx_venta_empleado ON Venta(EmpleadoID);
CREATE INDEX idx_detalle_venta ON DetalleVenta(VentaID);
CREATE INDEX idx_detalle_producto ON DetalleVenta(ProdID);
