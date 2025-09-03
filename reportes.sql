use feria;

CREATE OR ALTER PROCEDURE pr_reportes
AS
BEGIN
 -- 1) Tipo de entrada y cuántos visitantes entraron por cada tipo
    SELECT tipo_entrada, COUNT(*) AS total_visitantes
    FROM visitante
    GROUP BY tipo_entrada;

    -- 2) Productos por empresa (usando join con stand)
    SELECT e.nombre AS empresa, p.nombre AS producto, p.descripcion
    FROM empresa e
    INNER JOIN stand s ON e.id_empresa = s.id_empresa
    INNER JOIN producto p ON s.id_stand = p.id_stand
    ORDER BY e.nombre;

    -- 3) Asistencia a charlas (visitantes y las charlas a las que asistieron)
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