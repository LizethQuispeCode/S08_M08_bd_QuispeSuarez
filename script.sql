-- CREAR BASE DE DATOS PARA SISTEMA DE VIAJES
DROP DATABASE IF EXISTS EduSmartDB;
GO

CREATE DATABASE EduSmartDB;
GO

USE EduSmartDB;
GO

-- TABLA DE DESTINOS
CREATE TABLE Destinos (
    id INT PRIMARY KEY IDENTITY(1,1),
    nombre VARCHAR(100) NOT NULL,
    pais VARCHAR(100) NOT NULL,
    descripcion VARCHAR(500),
    costo DECIMAL(10,2) NOT NULL,
    dias INT NOT NULL,
    imagen VARCHAR(255),
    disponible BIT DEFAULT 1,
    [fechaCreacion] DATETIME DEFAULT GETDATE()
);

-- TABLA DE RESERVAS
CREATE TABLE Reservas (
    id INT PRIMARY KEY IDENTITY(1,1),
    [nombreCliente] VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    [telefonoContacto] VARCHAR(15),
    [destinoId] INT NOT NULL,
    [fechaSalida] DATE NOT NULL,
    [cantidadPersonas] INT NOT NULL,
    [montoPago] DECIMAL(10,2) NOT NULL,
    estado VARCHAR(50) DEFAULT 'Pendiente',
    comentarios VARCHAR(500),
    [fechaReserva] DATETIME DEFAULT GETDATE(),
    CONSTRAINT FK_Reservas_Destinos FOREIGN KEY ([destinoId]) REFERENCES Destinos(id)
);

-- INSERTAR DATOS DE PRUEBA - DESTINOS
INSERT INTO Destinos (nombre, pais, descripcion, costo, dias, imagen)
VALUES 
('Machu Picchu', 'Perú', 'La ciudadela inca más icónica del mundo. Declarada Maravilla de la Humanidad.', 1200.00, 4, 'machu-picchu.jpg'),
('Torre Eiffel', 'Francia', 'París es la ciudad del amor. Recorre sus avenidas y monumentos históricos.', 1500.00, 5, 'paris.jpg'),
('Playas de Bali', 'Indonesia', 'Disfruta de playas paradisiacas, templos milenarios y naturaleza exótica.', 900.00, 6, 'bali.jpg'),
('Muralla China', 'China', 'Explora la Gran Muralla, uno de los monumentos más imponentes del mundo.', 1100.00, 4, 'muralla-china.jpg'),
('Santorini', 'Grecia', 'Islas griegas con vistas al mar Egeo y atardeceres espectaculares.', 1300.00, 5, 'santorini.jpg');

-- INSERTAR DATOS DE PRUEBA - RESERVAS
INSERT INTO Reservas ([nombreCliente], email, [telefonoContacto], [destinoId], [fechaSalida], [cantidadPersonas], [montoPago], estado)
VALUES 
('Juan García', 'juan.garcia@email.com', '987654321', 1, '2026-05-15', 2, 2400.00, 'Confirmada'),
('María López', 'maria.lopez@email.com', '987123456', 2, '2026-06-01', 4, 6000.00, 'Pendiente'),
('Carlos Rodríguez', 'carlos.r@email.com', '987654789', 3, '2026-05-20', 3, 2700.00, 'Confirmada');

-- CONSULTAR LOS DATOS
SELECT * FROM Destinos;
GO
SELECT * FROM Reservas;
GO