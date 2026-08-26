-- ============================================================
-- QT-EXP-001 — Flight 19
-- Window Functions
-- PostgreSQL
-- ============================================================


-- ------------------------------------------------------------
-- 1. ROW_NUMBER()
-- Assigns a unique sequential number to each event
-- based on the chronological order defined in the data model.
-- ------------------------------------------------------------

SELECT
    c.nombre AS caso,
    ev.titulo,
    ev.fecha_inicio,
    ev.orden_cronologico,
    ROW_NUMBER() OVER (
        ORDER BY ev.orden_cronologico
    ) AS numero_evento
FROM expediente e
JOIN caso c
    ON e.expediente_id = c.expediente_id
JOIN evento ev
    ON c.caso_id = ev.caso_id
WHERE e.codigo = 'QT-EXP-001'
ORDER BY numero_evento;


-- ------------------------------------------------------------
-- 2. RANK()
-- Ranks events by importance.
-- Ties receive the same rank and create gaps in subsequent ranks.
-- ------------------------------------------------------------

SELECT
    ev.titulo,
    ev.importancia,
    RANK() OVER (
        ORDER BY ev.importancia DESC
    ) AS ranking_importancia
FROM expediente e
JOIN caso c
    ON e.expediente_id = c.expediente_id
JOIN evento ev
    ON c.caso_id = ev.caso_id
WHERE e.codigo = 'QT-EXP-001'
ORDER BY ranking_importancia, ev.evento_id;


-- ------------------------------------------------------------
-- 3. DENSE_RANK()
-- Ranks events by importance.
-- Ties receive the same rank without creating gaps.
-- ------------------------------------------------------------

SELECT
    ev.titulo,
    ev.importancia,
    DENSE_RANK() OVER (
        ORDER BY ev.importancia DESC
    ) AS ranking_importancia
FROM expediente e
JOIN caso c
    ON e.expediente_id = c.expediente_id
JOIN evento ev
    ON c.caso_id = ev.caso_id
WHERE e.codigo = 'QT-EXP-001'
ORDER BY ranking_importancia, ev.evento_id;
