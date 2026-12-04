CREATE DATABASE IF NOT EXISTS conciertos_entradas_3fn;
USE conciertos_entradas_3fn;

CREATE TABLE Recintos (
    id_codigo_recinto VARCHAR(30) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    direccion VARCHAR(150) NOT NULL,
    ciudad VARCHAR(80) NOT NULL,
    capacidad_maxima INT NOT NULL
);

CREATE TABLE Sectores (
    id_sector VARCHAR(30) PRIMARY KEY,
    id_codigo_recinto VARCHAR(30) NOT NULL,
    nombre VARCHAR(80) NOT NULL,
    capacidad_maxima INT NOT NULL,
    precio_base DECIMAL(10, 2) NOT NULL,
    CONSTRAINT fk_sector_recinto
        FOREIGN KEY (id_codigo_recinto) REFERENCES Recintos(id_codigo_recinto)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Conciertos (
    id_concierto VARCHAR(30) PRIMARY KEY,
    id_codigo_recinto VARCHAR(30) NOT NULL,
    titulo_gira VARCHAR(120) NOT NULL,
    fecha DATE NOT NULL,
    hora TIME NOT NULL,
    CONSTRAINT fk_concierto_recinto
        FOREIGN KEY (id_codigo_recinto) REFERENCES Recintos(id_codigo_recinto)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Clientes (
    id_dni VARCHAR(20) PRIMARY KEY,
    nombre VARCHAR(80) NOT NULL,
    apellido VARCHAR(80) NOT NULL,
    correo_electronico VARCHAR(120) NOT NULL UNIQUE,
    contrasena VARCHAR(100) NOT NULL
);

CREATE TABLE Compras (
    id_compra VARCHAR(30) PRIMARY KEY,
    id_dni VARCHAR(20) NOT NULL,
    fecha DATE NOT NULL,
    hora TIME NOT NULL,
    monto_total DECIMAL(12, 2) NOT NULL,
    CONSTRAINT fk_compra_cliente
        FOREIGN KEY (id_dni) REFERENCES Clientes(id_dni)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Tickets (
    id_ticket VARCHAR(30) PRIMARY KEY,
    id_concierto VARCHAR(30) NOT NULL,
    id_sector VARCHAR(30) NOT NULL,
    id_compra VARCHAR(30) NOT NULL,
    CONSTRAINT fk_ticket_concierto
        FOREIGN KEY (id_concierto) REFERENCES Conciertos(id_concierto)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_ticket_sector
        FOREIGN KEY (id_sector) REFERENCES Sectores(id_sector)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_ticket_compra
        FOREIGN KEY (id_compra) REFERENCES Compras(id_compra)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

INSERT INTO Recintos (id_codigo_recinto, nombre, direccion, ciudad, capacidad_maxima) VALUES
    ('REC-01', 'Arena Maipu', 'Emilio Civit 791', 'Mendoza', 12000),
    ('REC-02', 'Teatro Plaza', 'Colon 27', 'Godoy Cruz', 1100);

INSERT INTO Sectores (id_sector, id_codigo_recinto, nombre, capacidad_maxima, precio_base) VALUES
    ('SEC-1', 'REC-01', 'Campo VIP', 1500, 95000.00),
    ('SEC-2', 'REC-01', 'Platea Baja', 3000, 65000.00),
    ('SEC-5', 'REC-02', 'Pullman', 400, 35000.00);

INSERT INTO Conciertos (id_concierto, id_codigo_recinto, titulo_gira, fecha, hora) VALUES
    ('CON-10', 'REC-01', 'Tour Sudamerica', '2026-12-15', '21:30:00'),
    ('CON-11', 'REC-01', 'Noche Acustica', '2026-12-20', '22:00:00'),
    ('CON-20', 'REC-02', 'Sinfonico Rock', '2026-12-18', '21:00:00');

INSERT INTO Clientes (id_dni, nombre, apellido, correo_electronico, contrasena) VALUES
    ('38111222', 'Camila', 'Torres', 'camila@mail.com', 'pass123'),
    ('40222333', 'Mateo', 'Rossi', 'mateo@mail.com', 'clave456');

INSERT INTO Compras (id_compra, id_dni, fecha, hora, monto_total) VALUES
    ('CMP-500', '38111222', '2026-12-01', '14:20:00', 190000.00),
    ('CMP-501', '38111222', '2026-12-02', '18:05:00', 65000.00),
    ('CMP-502', '40222333', '2026-12-02', '19:40:00', 35000.00);

INSERT INTO Tickets (id_ticket, id_concierto, id_sector, id_compra) VALUES
    ('TK-901', 'CON-10', 'SEC-1', 'CMP-500'),
    ('TK-902', 'CON-10', 'SEC-1', 'CMP-500'),
    ('TK-903', 'CON-11', 'SEC-2', 'CMP-501'),
    ('TK-904', 'CON-20', 'SEC-5', 'CMP-502');

SELECT * FROM Conciertos;

SELECT
    id_compra AS compra,
    fecha AS fecha_operacion,
    hora AS hora_operacion,
    monto_total
FROM Compras;

SELECT DISTINCT ciudad
FROM Recintos;

SELECT id_sector, id_codigo_recinto, nombre, precio_base
FROM Sectores
WHERE precio_base >= 65000.00 AND id_codigo_recinto = 'REC-01';

SELECT id_dni, nombre, apellido, correo_electronico
FROM Clientes
WHERE correo_electronico LIKE '%@mail.com';

SELECT id_concierto, titulo_gira, fecha, hora
FROM Conciertos
WHERE titulo_gira IS NOT NULL;

SELECT id_sector, nombre, capacidad_maxima, precio_base
FROM Sectores
ORDER BY precio_base DESC, id_sector ASC;

SELECT id_compra, id_dni, fecha, monto_total
FROM Compras
ORDER BY monto_total DESC;

UPDATE Sectores
SET precio_base = 100000.00
WHERE id_sector = 'SEC-1';

UPDATE Compras
SET monto_total = 200000.00
WHERE id_compra = 'CMP-500';

DELETE FROM Tickets
WHERE id_ticket = 'TK-904';