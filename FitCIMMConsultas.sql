--1 Listar cada socio con la fecha de fin de su membresía más reciente y los días que le restan. 
use FitCIMM;
go
SELECT
    s.id_socio,
    s.nombres + ' ' + s.apellidos AS socio,
    MAX(m.fecha_fin) AS ultima_fecha_fin,
    DATEDIFF(DAY, GETDATE(), MAX(m.fecha_fin)) AS dias_restantes
FROM socio s
INNER JOIN membresia m
    ON s.id_socio = m.id_socio
GROUP BY
    s.id_socio,
    s.nombres,
    s.apellidos;



--2 total recaudado por plan ordenado de mayor a menor
USE FitCIMM;
GO

SELECT
    p.nombre,
    SUM(m.valor_pagado) AS total_recaudado
FROM membresia AS m
INNER JOIN dbo.[plan] AS p
    ON m.id_plan = p.id_plan
WHERE m.fecha_inicio BETWEEN '2026-01-01' AND '2026-12-31'
GROUP BY p.nombre
ORDER BY total_recaudado DESC;


    --3 SOCIOS CUYA MEMBRESIA VENCE EN LOS PROXIMOS 5 DIAS 
    
    SELECT
    s.id_socio,
    s.nombres,
    s.apellidos,
    m.fecha_fin,
    DATEDIFF(DAY, CAST(GETDATE() AS DATE), m.fecha_fin) AS dias_para_vencer
FROM socio s
INNER JOIN membresia m
    ON s.id_socio = m.id_socio
WHERE
    m.fecha_fin BETWEEN CAST(GETDATE() AS DATE)
                    AND DATEADD(DAY,5,CAST(GETDATE() AS DATE))
ORDER BY
    m.fecha_fin;


    --4 ingresos registrados durante el dia durante la ultima semana 
    SELECT
    Fecha_Ingreso,
    COUNT(*) AS total_ingresos
FROM Ingreso
WHERE Fecha_Ingreso >= DATEADD(DAY,-7,CAST(GETDATE() AS DATE))
GROUP BY Fecha_Ingreso
ORDER BY Fecha_Ingreso;

-- 5 socios activos que no han registrado ningun ingreso
SELECT
    s.id_socio,
    s.nombres,
    s.apellidos
FROM socio s
LEFT JOIN Ingreso i
    ON s.id_socio = i.Id_Socio
WHERE
    s.activo = 1
    AND i.Id_ingreso IS NULL
ORDER BY
    s.nombres;