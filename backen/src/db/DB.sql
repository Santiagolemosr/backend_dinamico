CREATE DATABASE control_usuarios;
use control_usuarios;

CREATE TABLE roles (
    id_rol INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR (50)
);

CREATE TABLE permisos (
    id_permiso INT  AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50),
    descripcion TEXT

);

CREATE TABLE rol_permiso (
    id_rol_permiso INT AUTO_INCREMENT PRIMARY KEY,
    id_rol INT,
    permiso_id INT,
    FOREIGN KEY (id_rol) REFERENCES roles(id_rol),
    FOREIGN KEY (permiso_id) REFERENCES permisos(id_permiso)
);

CREATE TABLE usuarios (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    email VARCHAR(300),
    clave VARCHAR(500),
    id_rol INT;
    FOREIGN KEY(id_rol) REFERENCES roles(id_rol)
);

--insertar roles
INSERT INTO roles (nombre) VALUES
('Administrador'),
('Empleado');

--insertar permisos

INSERT INTO permisos (nombre, descripcion) VALUES
('crear', 'permite crear nuevos registros'),
('leer', 'permite visualizar registros'),
('Actualizar', 'permite modificar registros existentes'),
('Eliminar', 'permite eliminar registros');


--asignar permisos al rol administrador 

INSERT INTO rol_permiso ( id_rol, permiso_id) VALUES
(1,1),
(1,2),
(1,3),
(1,4);

--asignar permisos rol empleado
INSERT INTO rol_permiso (id_rol, permiso_id) VALUES
(2,2);

--INSERT USUARIO ADMIN(CONTRASEÑA:!2345)
INSERT INTO usuarios ( nombre, email,clave,id_rol)
VALUES
('Admin', 'admin@gamil.com', '$2b$10$wLyuMd5mP.D5YeKcUa2uSOQIRXvXFyKmpz3go/ryHgHU1ihTtioa6', 1);
--la contraseña es: 1

--insert usaurios empleados
INSERT INTO usuarios(nombre,email,clave,id_rol)
VALUES
('Empleado', 'empleado@gmial.com', '$2b$10$wLyuMd5mP.D5YeKcUa2uSOQIRXvXFyKmpz3go/ryHgHU1ihTtioa6', 2);
