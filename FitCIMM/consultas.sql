-- 1. Listar cada socio con la fecha de fin de su membresía más reciente y los días que le restan.
-- Usamos DATEDIFF para SQL Server. (Si fuera MySQL sería DATEDIFF(fecha_fin, CURDATE())).
SELECT 
    s.documento, 
    s.nombres, 
    s.apellidos, 
    m.fecha_fin,
    DATEDIFF(day, GETDATE(), m.fecha_fin) AS dias_restantes
FROM socio s
JOIN membresia m ON s.id_socio = m.id_socio
WHERE m.id_membresia = (
    SELECT TOP 1 id_membresia 
    FROM membresia m2 
    WHERE m2.id_socio = s.id_socio 
    ORDER BY m2.fecha_fin DESC
);

-- 2. Obtener el total recaudado por plan en un rango de fechas, ordenado de mayor a menor.
-- Parámetros de ejemplo: '2023-01-01' y '2023-12-31'
SELECT 
    p.nombre AS plan_nombre, 
    SUM(m.valor_pagado) AS total_recaudado
FROM membresia m
JOIN plan p ON m.id_plan = p.id_plan
WHERE m.fecha_inicio >= '2023-01-01' AND m.fecha_inicio <= '2023-12-31'
GROUP BY p.nombre
ORDER BY total_recaudado DESC;

-- 3. Identificar los socios cuya membresía vence dentro de los próximos 5 días.
SELECT 
    s.documento, 
    s.nombres, 
    s.apellidos, 
    m.fecha_fin
FROM socio s
JOIN membresia m ON s.id_socio = m.id_socio
WHERE m.id_membresia = (
    SELECT TOP 1 id_membresia 
    FROM membresia m2 
    WHERE m2.id_socio = s.id_socio 
    ORDER BY m2.fecha_fin DESC
)
AND DATEDIFF(day, GETDATE(), m.fecha_fin) BETWEEN 0 AND 5;

-- 4. Contar cuántos ingresos se registraron por día durante la última semana.
SELECT 
    fecha_ingreso, 
    COUNT(*) AS cantidad_ingresos
FROM ingreso
WHERE fecha_ingreso >= DATEADD(day, -7, GETDATE())
GROUP BY fecha_ingreso
ORDER BY fecha_ingreso DESC;

-- 5. Encontrar los socios activos que nunca han registrado un ingreso.
SELECT 
    s.documento, 
    s.nombres, 
    s.apellidos
FROM socio s
LEFT JOIN ingreso i ON s.id_socio = i.id_socio
WHERE s.activo = 1 AND i.id_ingreso IS NULL;
