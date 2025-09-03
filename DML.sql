USE feria;

INSERT INTO feria (id_feria, nombre, ciudad, fecha_inicio, fecha_fin) VALUES
(1, 'ExpoTecnología', 'Bogotá', '2025-01-10', '2025-01-15'),
(2, 'Feria Salud', 'Medellín', '2025-02-05', '2025-02-10'),
(3, 'ExpoEducación', 'Cali', '2025-03-01', '2025-03-06'),
(4, 'AgroFeria', 'Bucaramanga', '2025-04-12', '2025-04-18'),
(5, 'Feria Automotriz', 'Barranquilla', '2025-05-20', '2025-05-25'),
(6, 'ExpoConstrucción', 'Bogotá', '2025-06-15', '2025-06-20'),
(7, 'Feria Moda', 'Cartagena', '2025-07-01', '2025-07-05'),
(8, 'Feria Turismo', 'Pereira', '2025-08-10', '2025-08-15'),
(9, 'ExpoCiencia', 'Manizales', '2025-09-01', '2025-09-06'),
(10, 'Feria Innovación', 'Bogotá', '2025-10-10', '2025-10-15');

INSERT INTO pabellon (id_pabellon, nombre, tematica, capacidad_stands) VALUES
(1, 'Pabellón A', 'Tecnología', 50),
(2, 'Pabellón B', 'Salud', 40),
(3, 'Pabellón C', 'Educación', 30),
(4, 'Pabellón D', 'Agricultura', 20),
(5, 'Pabellón E', 'Automotriz', 25),
(6, 'Pabellón F', 'Construcción', 35),
(7, 'Pabellón G', 'Moda', 30),
(8, 'Pabellón H', 'Turismo', 20),
(9, 'Pabellón I', 'Ciencia', 40),
(10, 'Pabellón J', 'Innovación', 45);

INSERT INTO empresa (id_empresa, nombre) VALUES
(1, 'TechCorp'),
(2, 'HealthPlus'),
(3, 'EduGlobal'),
(4, 'AgroLife'),
(5, 'AutoWorld'),
(6, 'BuildCon'),
(7, 'ModaStyle'),
(8, 'TravelNow'),
(9, 'CienciaLab'),
(10, 'InnovaTech');

INSERT INTO stand (id_stand, numero_stand, id_empresa, id_pabellon) VALUES
(1, 'A1', 1, 1),
(2, 'B1', 2, 2),
(3, 'C1', 3, 3),
(4, 'D1', 4, 4),
(5, 'E1', 5, 5),
(6, 'F1', 6, 6),
(7, 'G1', 7, 7),
(8, 'H1', 8, 8),
(9, 'I1', 9, 9),
(10, 'J1', 10, 10);

INSERT INTO producto (id_producto, nombre, descripcion, id_stand) VALUES
(1, 'Laptop X', 'Portátil de alto rendimiento', 1),
(2, 'Suplemento Y', 'Vitaminas energéticas', 2),
(3, 'Libro Z', 'Manual educativo', 3),
(4, 'Tractor A', 'Máquina agrícola moderna', 4),
(5, 'Carro B', 'Vehículo eléctrico', 5),
(6, 'Cemento C', 'Material de construcción', 6),
(7, 'Vestido D', 'Moda de verano', 7),
(8, 'Paquete E', 'Viaje turístico todo incluido', 8),
(9, 'Microscopio F', 'Equipo científico avanzado', 9),
(10, 'Software G', 'Aplicación innovadora', 10);


INSERT INTO responsable (id_responsable, nombre, apellido, contacto, id_producto) VALUES
(1, 'Carlos', 'Gómez', 'carlos@mail.com', 1),
(2, 'María', 'López', 'maria@mail.com', 2),
(3, 'Andrés', 'Pérez', 'andres@mail.com', 3),
(4, 'Lucía', 'Martínez', 'lucia@mail.com', 4),
(5, 'Juan', 'Torres', 'juan@mail.com', 5),
(6, 'Paola', 'Ramírez', 'paola@mail.com', 6),
(7, 'Felipe', 'Suárez', 'felipe@mail.com', 7),
(8, 'Natalia', 'Vargas', 'natalia@mail.com', 8),
(9, 'Sofía', 'Hernández', 'sofia@mail.com', 9),
(10, 'Miguel', 'Castro', 'miguel@mail.com', 10);

INSERT INTO visitante (id_visitante, nombre, apellido, fecha_nacimiento, tipo_entrada) VALUES
(1, 'Ana', 'Morales', '1990-05-12', 'general'),
(2, 'Pedro', 'Jiménez', '1985-03-08', 'VIP'),
(3, 'Laura', 'García', '1998-07-20', 'estudiante'),
(4, 'Luis', 'Cárdenas', '2000-10-11', 'general'),
(5, 'Elena', 'Patiño', '1995-02-25', 'VIP'),
(6, 'Camilo', 'Sánchez', '1987-06-30', 'general'),
(7, 'Verónica', 'Mendoza', '1993-12-17', 'estudiante'),
(8, 'Andrés', 'Moreno', '1999-08-23', 'VIP'),
(9, 'Juliana', 'Ruiz', '2001-09-14', 'general'),
(10, 'David', 'Castillo', '1992-04-05', 'estudiante');

INSERT INTO ponente (id_ponente, nombre, apellido, especialidad) VALUES
(1, 'Fernando', 'Rojas', 'Ingeniería'),
(2, 'Claudia', 'Mejía', 'Medicina'),
(3, 'Ricardo', 'Fernández', 'Educación'),
(4, 'Sandra', 'Cortés', 'Agronomía'),
(5, 'Héctor', 'Martínez', 'Automotriz'),
(6, 'Paula', 'Gómez', 'Arquitectura'),
(7, 'Daniela', 'Jiménez', 'Diseño de moda'),
(8, 'Oscar', 'Salazar', 'Turismo'),
(9, 'Luisa', 'Gutiérrez', 'Biología'),
(10, 'Jorge', 'Ramírez', 'Innovación');

INSERT INTO charla (id_charla, titulo, descripcion, id_ponente, id_empresa_patrocinadora) VALUES
(1, 'Futuro de la IA', 'Avances en inteligencia artificial', 1, 1),
(2, 'Salud Digital', 'Tecnología en medicina', 2, 2),
(3, 'Educación Virtual', 'Nuevas herramientas educativas', 3, 3),
(4, 'AgroTech', 'Innovación agrícola', 4, 4),
(5, 'Movilidad Eléctrica', 'Carros eléctricos', 5, 5),
(6, 'Construcción Sostenible', 'Edificios verdes', 6, 6),
(7, 'Moda y Sostenibilidad', 'Ropa eco-friendly', 7, 7),
(8, 'Turismo Digital', 'Viajes con tecnología', 8, 8),
(9, 'Ciencia en el Futuro', 'Investigación avanzada', 9, 9),
(10, 'Innovación Empresarial', 'Estrategias disruptivas', 10, 10);

INSERT INTO asistencia_charla (id_charla, id_visitante) VALUES
(1, 1),
(1, 2),
(2, 3),
(2, 4),
(3, 5),
(3, 6),
(4, 7),
(4, 8),
(5, 9),
(5, 10);