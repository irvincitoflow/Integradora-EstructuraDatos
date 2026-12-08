CREATE DATABASE IF NOT EXISTS carwash CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE carwash;
CREATE TABLE usuarios (
 id BIGINT PRIMARY KEY AUTO_INCREMENT,
 nombre VARCHAR(100) NOT NULL,
 usuario VARCHAR(50) NOT NULL UNIQUE,
 password_cifrada VARCHAR(255) NOT NULL,
 rol ENUM('ADMINISTRADOR','VENDEDOR') NOT NULL DEFAULT 'VENDEDOR',
 activo BOOLEAN NOT NULL DEFAULT TRUE);
CREATE TABLE paquetes (
 id BIGINT PRIMARY KEY AUTO_INCREMENT,
 nombre VARCHAR(80) NOT NULL UNIQUE,
 descripcion VARCHAR(500) NOT NULL,
 precio DECIMAL(10,2) NOT NULL CHECK (precio > 0),
 duracion_minutos INT NOT NULL CHECK (duracion_minutos > 0),
 activo BOOLEAN NOT NULL DEFAULT TRUE);
CREATE TABLE tarjetas (
 numero_binario CHAR(8) PRIMARY KEY CHECK (numero_binario REGEXP '^[01]{8}$'),
 paquete VARCHAR(80),
 contador INT NOT NULL DEFAULT 0,
 creada_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP);
CREATE TABLE servicios (
 id BIGINT PRIMARY KEY AUTO_INCREMENT,
 numero_tarjeta CHAR(8),
 nombre_cliente VARCHAR(100) NOT NULL,
 nombre_empleado VARCHAR(50) NOT NULL,
 matriculas VARCHAR(15) NOT NULL,
 paquete VARCHAR(80) NOT NULL,
 precio DECIMAL(10,2) NOT NULL CHECK (precio >= 0),
 gratis BOOLEAN NOT NULL DEFAULT FALSE,
 fecha DATE NOT NULL,
 creado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY (numero_tarjeta) REFERENCES tarjetas(numero_binario));
INSERT INTO usuarios (nombre,usuario,password_cifrada,rol) VALUES
('Frank','Frank','sdfr456','ADMINISTRADOR'),
('Irvin','irvin','4567','VENDEDOR'),
('Manu','manu','4567','VENDEDOR'),
('Eder','eder','4567','VENDEDOR'),
('Andrew','andrew','4567','VENDEDOR');
INSERT INTO paquetes (nombre,descripcion,precio,duracion_minutos) VALUES
('Lavado expres','Lavado y aspirado',50,20),
('Lavado expres 2','Lo del expres, mas encerado de llantas y abrillantador de plasticos',80,30),
('Fullpack','Todo lo anterior, mas aromatizador y una cortesia (cafe, refresco o botella de agua)',250,45);
