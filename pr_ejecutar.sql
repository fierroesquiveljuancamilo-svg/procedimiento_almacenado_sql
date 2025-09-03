use feria;

GO

-- Procedimiento 1: Visitantes por tipo de entrada
CREATE OR ALTER PROCEDURE pr_visitantes_por_tipo
AS
BEGIN
    SELECT tipo_entrada, COUNT(*) AS total_visitantes
    FROM visitante
    GROUP BY tipo_entrada;
END;
GO

-- Procedimiento 2: Productos por empresa
CREATE OR ALTER PROCEDURE pr_productos_por_empresa
AS
BEGIN
    SELECT e.nombre AS empresa, p.nombre AS producto, p.descripcion
    FROM empresa e
    INNER JOIN stand s ON e.id_empresa = s.id_empresa
    INNER JOIN producto p ON s.id_stand = p.id_stand
    ORDER BY e.nombre;
END;
GO

-- Procedimiento 3: Asistencia a charlas
CREATE OR ALTER PROCEDURE pr_asistencia_charlas
AS
BEGIN
    SELECT v.nombre + ' ' + v.apellido AS visitante,
           c.titulo AS charla,
           e.nombre AS empresa_patrocinadora
    FROM asistencia_charla ac
    INNER JOIN visitante v ON ac.id_visitante = v.id_visitante
    INNER JOIN charla c ON ac.id_charla = c.id_charla
    INNER JOIN empresa e ON c.id_empresa_patrocinadora = e.id_empresa
    ORDER BY v.nombre;
END;
GO


-- Procedimiento maestro que ejecuta todos los anteriores
CREATE OR ALTER PROCEDURE pr_ejecutar_todo
AS
BEGIN
    PRINT '--- Reporte: Visitantes por tipo de entrada ---';
    EXEC pr_visitantes_por_tipo;

    PRINT '--- Reporte: Productos por empresa ---';
    EXEC pr_productos_por_empresa;

    PRINT '--- Reporte: Asistencia a charlas ---';
    EXEC pr_asistencia_charlas;
END;
GO


EXEC pr_ejecutar_todo;
