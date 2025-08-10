CREATE DATABASE entre_vecinos_bd;
USE entre_vecinos_bd;
DROP DATABASE entre_vecinos_bd;

SELECT * FROM rol;
SELECT * FROM usuario;
SELECT * FROM funcion;
SELECT * FROM modulo;
SELECT * FROM accesos;




-- Tabla: rol
CREATE TABLE rol (
    codigo_rol INT AUTO_INCREMENT PRIMARY KEY,
    nombre_rol VARCHAR(50) NOT NULL UNIQUE
);

-- Tabla: usuario
CREATE TABLE usuario (
    codigo_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    clave VARCHAR(255) NOT NULL,
    estado CHAR(1) NOT NULL DEFAULT 'A',
    codigo_rol INT NOT NULL,
    FOREIGN KEY(codigo_rol) REFERENCES rol(codigo_rol)
);

CREATE TABLE funcion (
    codigo_funcion INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(200) NOT NULL
);

CREATE TABLE modulo (
    codigo_modulo INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(200) NOT NULL
);

-- Tabla intermedia: usuario_rol (relación muchos a muchos)
CREATE TABLE accesos (
	 codigo_accesos INT NOT NULL,
    codigo_rol INT NOT NULL,
    codigo_modulo INT NOT NULL,
    codigo_funcion INT NOT NULL,
    PRIMARY KEY (codigo_accesos),
    FOREIGN KEY (codigo_rol) REFERENCES rol(codigo_rol),
    FOREIGN KEY (codigo_modulo) REFERENCES modulo(codigo_modulo),
    FOREIGN KEY (codigo_funcion) REFERENCES funcion(codigo_funcion)
); 


INSERT INTO rol (nombre_rol) VALUES ('administrador'), ('vecino');

INSERT INTO modulo (nombre)
VALUES ('Mis datos');

INSERT INTO modulo (nombre)
VALUES ('Mis pedidos');

INSERT INTO modulo (nombre)
VALUES ('Mis ventas');

INSERT INTO funcion (nombre)
VALUES ('Registrar');

INSERT INTO funcion (nombre)
VALUES ('Leer datos');

INSERT INTO funcion (nombre)
VALUES ('Editar');

INSERT INTO funcion (nombre)
VALUES ('Anular');

INSERT INTO funcion (nombre)
VALUES ('Listar');

INSERT INTO funcion (nombre)
VALUES ('Buscar');

-- Ejemplo: insertar un usuario nuevo
INSERT INTO usuario (nombre, email, clave, codigo_rol)
VALUES ('Juan Pérez', 'juan@example.com', '$2y$10$/B9/83Ch5OG0/wGK/y3iYenuEjIHmUJbSAwj9UZtJwNX8E2ZgfoKm', 1); -- 123456

-- Suponiendo que se le asigna ID 1, se le asigna el rol 'comun'
INSERT INTO accesos (codigo_usuario, codigo_rol)
VALUES (1, 1);

-- Si luego elige ser 'comprador', se le asigna rol adicional
INSERT INTO usuario_rol (codigo_usuario, codigo_rol)
VALUES (1, 2); -- 2 = 'comprador'


INSERT INTO accesos (codigo_accesos, codigo_rol, codigo_modulo, codigo_funcion)
VALUES (1, 1, 1, 1);

INSERT INTO accesos (codigo_accesos, codigo_rol, codigo_modulo, codigo_funcion)
VALUES (2, 1, 1, 2);

INSERT INTO accesos (codigo_accesos, codigo_rol, codigo_modulo, codigo_funcion)
VALUES (3, 1, 1, 3);

INSERT INTO accesos (codigo_accesos, codigo_rol, codigo_modulo, codigo_funcion)
VALUES (4, 1, 1, 4);

INSERT INTO accesos (codigo_accesos, codigo_rol, codigo_modulo, codigo_funcion)
VALUES (5, 1, 1, 5);

INSERT INTO accesos (codigo_accesos, codigo_rol, codigo_modulo, codigo_funcion)
VALUES (6, 1, 1, 6);

SELECT 
	r.nombre_rol
FROM usuario u  INNER JOIN rol r
ON
	u.codigo_rol = r.codigo_rol
WHERE
	u.codigo_usuario = 1

SELECT r.nombre_rol
                FROM accesos a
                JOIN rol r ON a.codigo_rol = r.codigo_rol
                WHERE a.codigo_usuario = 1
