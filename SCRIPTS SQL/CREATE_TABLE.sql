-- 1
CREATE TABLE Usuario (
    Id_Usuario INT PRIMARY KEY,
    Nombre VARCHAR2(100) NOT NULL,
    Apellido VARCHAR2(100) NOT NULL,
    Correo VARCHAR2(100) NOT NULL UNIQUE,
    Contrasenia VARCHAR2(20) NOT NULL
);

-- 2
CREATE TABLE Cliente (
    Id_Cliente INT PRIMARY KEY,
    Historial_Envios VARCHAR(100),
    Id_Usuario INT NOT NULL,
    CONSTRAINT fk_Cliente_Usuario FOREIGN KEY (Id_Usuario) REFERENCES Usuario(Id_Usuario)
);

-- 3
CREATE TABLE Conductor (
    Id_Conductor INT PRIMARY KEY,
    Historial_Entregas VARCHAR(100),
    Id_Usuario INT NOT NULL,
    CONSTRAINT fk_Conductor_Usuario FOREIGN KEY (Id_Usuario) REFERENCES Usuario(Id_Usuario)
);

-- 4
CREATE TABLE Calificacion (
    Id_Calificacion INT PRIMARY KEY,
    Calificacion INT NOT NULL,
    CHECK (Calificacion >= 1 AND Calificacion <= 5),
    Id_Cliente INT NOT NULL,
    Id_Conductor INT NOT NULL,
    CONSTRAINT fk_Calificacion_Cliente FOREIGN KEY (Id_Cliente) REFERENCES Cliente(Id_Cliente),
    CONSTRAINT fk_Calificacion_Conductor FOREIGN KEY (Id_Conductor) REFERENCES Conductor(Id_Conductor)
);

-- 5
CREATE TABLE Camion (
    Id_Camion INT PRIMARY KEY,
    N_Placa VARCHAR(8) NOT NULL UNIQUE,
    Modelo VARCHAR2(100) NOT NULL,
    Id_Conductor INT NOT NULL,
    CONSTRAINT fk_Camion_Conductor FOREIGN KEY (Id_Conductor) REFERENCES Conductor(Id_Conductor)
);

-- 6
CREATE TABLE Estado (
    Id_Estado INT PRIMARY KEY,
    Estado VARCHAR2(100) NOT NULL
);

INSERT INTO Estado (Id_Estado, Estado) VALUES (1, 'Completado');
INSERT INTO Estado (Id_Estado, Estado) VALUES (2, 'Pendiente');
INSERT INTO Estado (Id_Estado, Estado) VALUES (3, 'Cancelado');

-- 7
CREATE TABLE Remitente (
    Id_Remitente INT PRIMARY KEY,
    Cedula VARCHAR2(10) NOT NULL,
    Nombre VARCHAR2(100) NOT NULL,
    Apellido VARCHAR2(100) NOT NULL,
    Correo VARCHAR2(100) NOT NULL,
    Direccion_P VARCHAR2(100) NOT NULL,
    Direccion_S VARCHAR2(100),
    Descripcion VARCHAR2(255) NOT NULL
);

-- 8
CREATE TABLE Destinatario (
    Id_Destinatario INT PRIMARY KEY,
    Nombre VARCHAR2(100) NOT NULL,
    Apellido VARCHAR2(100) NOT NULL,
    Correo VARCHAR2(100) NOT NULL,
    Direccion_P VARCHAR2(100) NOT NULL,
    Direccion_S VARCHAR2(100),
    Descripcion VARCHAR2(255) NOT NULL
);

-- 9
CREATE TABLE Metodo_Pago (
    Id_Metodo_Pago INT PRIMARY KEY,
    Monto_Total NUMBER(6,2)
);

-- 10
CREATE TABLE Pago_Tarjeta (
    Id_Pago_Tarjeta INT PRIMARY KEY,
    Codigo_Seguridad INT NOT NULL,
    Nombre_propietario VARCHAR2(100) NOT NULL,
    N_Tarjeta INT NOT NULL,
    Fecha_Vencimiento VARCHAR2(10) NOT NULL,
    Id_Metodo_Pago INT NOT NULL,
    CONSTRAINT fk_Pago_Tarjeta_Metodo_Pago FOREIGN KEY (Id_Metodo_Pago) REFERENCES Metodo_Pago(Id_Metodo_Pago)
);

-- 11
CREATE TABLE Pago_Efectivo (
    Id_Pago_Efectivo INT PRIMARY KEY,
    Cobrado CHAR(1) DEFAULT '0',
    Id_Metodo_Pago INT NOT NULL,
    CONSTRAINT fk_Pago_Efectivo_Metodo_Pago FOREIGN KEY (Id_Metodo_Pago) REFERENCES Metodo_Pago(Id_Metodo_Pago)
);

-- 12
CREATE TABLE Envio (
    Id_Envio INT PRIMARY KEY,
    Codigo INT NOT NULL UNIQUE,
    Fecha_Hora_Envio DATE,
    Fecha_Hora_Entrega DATE,
    Id_Cliente INT NOT NULL,
    Id_Camion INT NOT NULL,
    Id_Estado INT NOT NULL,
    Id_Remitente INT NOT NULL,
    Id_Destinatario INT NOT NULL,
    Id_Metodo_Pago INT NOT NULL,
    CONSTRAINT fk_Envio_Cliente FOREIGN KEY (Id_Cliente) REFERENCES Cliente(Id_Cliente),
    CONSTRAINT fk_Envio_Camion FOREIGN KEY (Id_Camion) REFERENCES Camion(Id_Camion),
    CONSTRAINT Id_Envio_Estado FOREIGN KEY (Id_Estado) REFERENCES Estado(Id_Estado),
    CONSTRAINT Id_Envio_Remitente FOREIGN KEY (Id_Remitente) REFERENCES Remitente(Id_Remitente),
    CONSTRAINT Id_Envio_Destinatario FOREIGN KEY (Id_Destinatario) REFERENCES Destinatario(Id_Destinatario),
    CONSTRAINT fk_Factura_Metodo_Pago FOREIGN KEY (Id_Metodo_Pago) REFERENCES Metodo_Pago(Id_Metodo_Pago)
);

-- 13
CREATE TABLE Factura (
    Id_Factura INT PRIMARY KEY,
    Codigo INT NOT NULL UNIQUE,
    Fecha DATE NOT NULL,
    Id_Cliente INT NOT NULL,
    Id_Envio INT NOT NULL,
    CONSTRAINT fk_Factura_Cliente FOREIGN KEY (Id_Cliente) REFERENCES Cliente(Id_Cliente),
    CONSTRAINT fk_Factura_Envio FOREIGN KEY (Id_Envio) REFERENCES Envio(Id_Envio)
)







