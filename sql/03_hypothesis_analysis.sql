-- ============================================================
-- QT-EXP-001 — Flight 19
-- Hypothesis Analysis
-- PostgreSQL
-- ============================================================


-- ------------------------------------------------------------
-- 1. EVIDENCE SUMMARY BY HYPOTHESIS
-- ------------------------------------------------------------

SELECT
    h.titulo AS hipotesis,
    h.tipo_hipotesis,
    h.estado,
    h.nivel_confianza,
    COUNT(*) FILTER (
        WHERE he.relacion = 'A favor'
    ) AS evidencia_a_favor,
    COUNT(*) FILTER (
        WHERE he.relacion = 'En contra'
    ) AS evidencia_en_contra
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
    h.tipo_hipotesis,
    h.estado,
    h.nivel_confianza
ORDER BY h.nivel_confianza DESC;


-- ------------------------------------------------------------
-- 2. EVIDENCE BALANCE BY HYPOTHESIS
-- ------------------------------------------------------------

SELECT
    h.titulo AS hipotesis,
    h.nivel_confianza,
    COUNT(*) FILTER (
        WHERE he.relacion = 'A favor'
    ) AS evidencia_a_favor,
    COUNT(*) FILTER (
        WHERE he.relacion = 'En contra'
    ) AS evidencia_en_contra,
    COUNT(*) FILTER (
        WHERE he.relacion = 'A favor'
    )
    -
    COUNT(*) FILTER (
        WHERE he.relacion = 'En contra'
    ) AS balance_evidencia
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
    h.nivel_confianza
ORDER BY balance_evidencia DESC;
