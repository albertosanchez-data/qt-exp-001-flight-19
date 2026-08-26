-- ============================================================
-- QT-EXP-001 — Flight 19
-- Data Analysis Queries
-- PostgreSQL
-- ============================================================


-- ------------------------------------------------------------
-- 1. EXPEDIENTE Y CASO
-- ------------------------------------------------------------

SELECT
    e.expediente_id,
    e.codigo,
    e.titulo,
    c.caso_id,
    c.nombre AS caso,
    c.fecha,
    c.tipo,
    c.estado
FROM expediente e
JOIN caso c
    ON e.expediente_id = c.expediente_id
WHERE e.codigo = 'QT-EXP-001'
ORDER BY c.fecha;


-- ------------------------------------------------------------
-- 2. CRONOLOGÍA DE EVENTOS
-- ------------------------------------------------------------

SELECT
    e.codigo AS expediente,
    c.nombre AS caso,
    ev.orden_cronologico,
    ev.fecha_inicio,
    ev.fecha_fin,
    ev.titulo,
    te.nombre AS tipo_evento,
    ev.importancia
FROM expediente e
JOIN caso c
    ON e.expediente_id = c.expediente_id
JOIN evento ev
    ON c.caso_id = ev.caso_id
JOIN tipo_evento te
    ON ev.tipo_evento_id = te.tipo_evento_id
WHERE e.codigo = 'QT-EXP-001'
ORDER BY ev.orden_cronologico;


-- ------------------------------------------------------------
-- 3. EVIDENCIA Y FUENTES
-- ------------------------------------------------------------

SELECT
    e.codigo AS expediente,
    c.nombre AS caso,
    ev.evidencia_id,
    ev.tipo AS tipo_evidencia,
    ev.descripcion AS evidencia,
    f.nombre AS fuente,
    f.autor,
    f.anio,
    f.credibilidad
FROM expediente e
JOIN caso c
    ON e.expediente_id = c.expediente_id
JOIN evidencia ev
    ON c.caso_id = ev.caso_id
JOIN fuente f
    ON ev.fuente_id = f.fuente_id
WHERE e.codigo = 'QT-EXP-001'
ORDER BY f.credibilidad DESC, ev.evidencia_id;


-- ------------------------------------------------------------
-- 4. HIPÓTESIS Y EVIDENCIA
-- ------------------------------------------------------------

SELECT
    e.codigo AS expediente,
    c.nombre AS caso,
    h.hipotesis_id,
    h.titulo AS hipotesis,
    h.tipo_hipotesis,
    h.estado,
    h.nivel_confianza,
    ev.evidencia_id,
    ev.tipo AS tipo_evidencia,
    he.relacion,
    he.analisis
FROM expediente e
JOIN caso c
    ON e.expediente_id = c.expediente_id
JOIN hipotesis h
    ON c.caso_id = h.caso_id
JOIN hipotesis_evidencia he
    ON h.hipotesis_id = he.hipotesis_id
JOIN evidencia ev
    ON he.evidencia_id = ev.evidencia_id
WHERE e.codigo = 'QT-EXP-001'
ORDER BY h.hipotesis_id, he.relacion;


-- ------------------------------------------------------------
-- 5. RESUMEN DE EVIDENCIA POR HIPÓTESIS
-- ------------------------------------------------------------

SELECT
    h.titulo AS hipotesis,
    he.relacion,
    COUNT(*) AS cantidad_evidencias
FROM expediente e
JOIN caso c
    ON e.expediente_id = c.expediente_id
JOIN hipotesis h
    ON c.caso_id = h.caso_id
JOIN hipotesis_evidencia he
    ON h.hipotesis_id = he.hipotesis_id
WHERE e.codigo = 'QT-EXP-001'
GROUP BY
    h.titulo,
    he.relacion
ORDER BY
    h.titulo,
    he.relacion;
