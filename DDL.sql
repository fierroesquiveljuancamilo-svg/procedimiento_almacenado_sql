
use feria;

CREATE TABLE Feria (
    id_feria INT PRIMARY KEY,
    nombre VARCHAR(50),
    ciudad VARCHAR(50),
    fecha_inicio DATE,
    fecha_fin DATE
);
CREATE TABLE pabellon (
    id_pabellon INT PRIMARY KEY,
    nombre VARCHAR(50),
    tematica VARCHAR(50),
    capacidad_stands INT
);
CREATE TABLE empresa (
    id_empresa INT PRIMARY KEY,
    nombre VARCHAR(50)
);
CREATE TABLE stand (
    id_stand INT PRIMARY KEY,
    numero_stand VARCHAR(20),
    id_empresa INT,
    id_pabellon INT,
    FOREIGN KEY (id_empresa) REFERENCES empresa(id_empresa),
    FOREIGN KEY (id_pabellon) REFERENCES pabellon(id_pabellon)
);
CREATE TABLE producto (
    id_producto INT PRIMARY KEY,
    nombre VARCHAR(50),
    descripcion VARCHAR(100),
    id_stand INT,
    FOREIGN KEY (id_stand) REFERENCES stand(id_stand)
);
CREATE TABLE responsable (
    id_responsable INT PRIMARY KEY,
    nombre VARCHAR(50),
    apellido VARCHAR(50),
    contacto VARCHAR(50),
    id_producto INT,
    FOREIGN KEY (id_producto) REFERENCES producto(id_producto)
);
CREATE TABLE visitante (
    id_visitante INT PRIMARY KEY,
    nombre VARCHAR(50),
    apellido VARCHAR(50),
    fecha_nacimiento DATE,
    tipo_entrada VARCHAR(20)  -- general, estudiante, VIP, etc.
);
CREATE TABLE charla (
    id_charla INT PRIMARY KEY,
    titulo VARCHAR(50),
    descripcion VARCHAR(100),
    id_ponente INT,
    id_empresa_patrocinadora INT,
    FOREIGN KEY (id_empresa_patrocinadora) REFERENCES empresa(id_empresa)
    -- el ponente podría ser una persona externa o interna,
    -- puedes hacer tabla ponente o simplemente FK a responsable
);
CREATE TABLE ponente (
    id_ponente INT PRIMARY KEY,
    nombre VARCHAR(50),
    apellido VARCHAR(50),
    especialidad VARCHAR(50)
);
CREATE TABLE asistencia_charla (
    id_charla INT,
    id_visitante INT,
    PRIMARY KEY (id_charla, id_visitante),
    FOREIGN KEY (id_charla) REFERENCES charla(id_charla),
    FOREIGN KEY (id_visitante) REFERENCES visitante(id_visitante)
);