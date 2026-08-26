-- ============================================
-- QT-EXP-001 — Flight 19: The Lost Squadron
-- PostgreSQL Database Schema
-- ============================================

-- ============================================
-- TABLES
-- ============================================

CREATE TABLE public.expediente (
    expediente_id int4 GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    codigo varchar(20) NOT NULL UNIQUE,
    titulo varchar(200) NOT NULL,
    pregunta text NOT NULL,
    resumen text,
    conclusion text,
    fecha_inicio date,
    fecha_publicacion date,
    estado varchar(30) NOT NULL
);

CREATE TABLE public.fuente (
    fuente_id int4 GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre varchar(200) NOT NULL,
    autor varchar(200),
    url text,
    anio int4,
    credibilidad int4,
    tipo varchar(50)
);

CREATE TABLE public.tipo_evento (
    tipo_evento_id int4 GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre varchar(50) NOT NULL UNIQUE,
    descripcion text
);

CREATE TABLE public.caso (
    caso_id int4 GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    expediente_id int4 NOT NULL,
    nombre varchar(200) NOT NULL,
    fecha date,
    tipo varchar(50) NOT NULL,
    descripcion text,
    estado varchar(30) NOT NULL,
    CONSTRAINT caso_expediente_id_fkey
        FOREIGN KEY (expediente_id)
        REFERENCES public.expediente(expediente_id)
);

CREATE TABLE public.evento (
    evento_id int4 GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    caso_id int4 NOT NULL,
    tipo_evento_id int4 NOT NULL,
    fecha_inicio date,
    fecha_fin date,
    titulo varchar(200) NOT NULL,
    descripcion text,
    orden_cronologico int4,
    fallecidos int4 DEFAULT 0,
    heridos int4 DEFAULT 0,
    desaparecidos int4 DEFAULT 0,
    supervivientes int4 DEFAULT 0,
    importancia int4 DEFAULT 1,
    CONSTRAINT evento_importancia_check
        CHECK (importancia >= 1 AND importancia <= 4),
    CONSTRAINT evento_caso_fk
        FOREIGN KEY (caso_id)
        REFERENCES public.caso(caso_id),
    CONSTRAINT evento_tipo_evento_fk
        FOREIGN KEY (tipo_evento_id)
        REFERENCES public.tipo_evento(tipo_evento_id)
);

CREATE TABLE public.evidencia (
    evidencia_id int4 GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    caso_id int4 NOT NULL,
    fuente_id int4 NOT NULL,
    tipo varchar(50) NOT NULL,
    descripcion text NOT NULL,
    fecha date,
    nivel int4,
    CONSTRAINT evidencia_caso_id_fkey
        FOREIGN KEY (caso_id)
        REFERENCES public.caso(caso_id),
    CONSTRAINT evidencia_fuente_id_fkey
        FOREIGN KEY (fuente_id)
        REFERENCES public.fuente(fuente_id)
);

CREATE TABLE public.hipotesis (
    hipotesis_id int4 GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    caso_id int4 NOT NULL,
    titulo varchar(200) NOT NULL,
    descripcion text NOT NULL,
    tipo_hipotesis varchar(50) NOT NULL,
    estado varchar(50) NOT NULL,
    nivel_confianza int4 NOT NULL,
    conclusion_investigador text,
    fecha_creacion date DEFAULT CURRENT_DATE,
    CONSTRAINT hipotesis_confianza_check
        CHECK (nivel_confianza >= 1 AND nivel_confianza <= 10),
    CONSTRAINT hipotesis_caso_fk
        FOREIGN KEY (caso_id)
        REFERENCES public.caso(caso_id)
);

CREATE TABLE public.hipotesis_evidencia (
    hipotesis_evidencia_id int4 GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    hipotesis_id int4 NOT NULL,
    evidencia_id int4 NOT NULL,
    relacion varchar(30) NOT NULL,
    analisis text,
    CONSTRAINT hipotesis_evidencia_relacion_check
        CHECK (relacion IN ('A favor', 'En contra')),
    CONSTRAINT hipotesis_evidencia_evidencia_fk
        FOREIGN KEY (evidencia_id)
        REFERENCES public.evidencia(evidencia_id),
    CONSTRAINT hipotesis_evidencia_hipotesis_fk
        FOREIGN KEY (hipotesis_id)
        REFERENCES public.hipotesis(hipotesis_id)
);

CREATE TABLE public.multimedia (
    multimedia_id int4 GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    caso_id int4 NOT NULL,
    evidencia_id int4,
    tipo varchar(50) NOT NULL,
    titulo varchar(200) NOT NULL,
    descripcion text,
    url text,
    fuente varchar(200),
    fecha date,
    CONSTRAINT multimedia_caso_fk
        FOREIGN KEY (caso_id)
        REFERENCES public.caso(caso_id),
    CONSTRAINT multimedia_evidencia_fk
        FOREIGN KEY (evidencia_id)
        REFERENCES public.evidencia(evidencia_id)
);

CREATE TABLE public.ubicacion (
    ubicacion_id int4 GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    caso_id int4 NOT NULL,
    nombre varchar(200) NOT NULL,
    tipo_ubicacion varchar(50) NOT NULL,
    pais varchar(100),
    estado_region varchar(100),
    latitud numeric(10, 7),
    longitud numeric(10, 7),
    descripcion text,
    CONSTRAINT ubicacion_caso_fk
        FOREIGN KEY (caso_id)
        REFERENCES public.caso(caso_id)
);

-- ============================================
-- VIEWS
-- ============================================

CREATE OR REPLACE VIEW public.vw_episodio_multimedia AS
SELECT
    ex.codigo AS expediente_codigo,
    ex.titulo AS expediente,
    c.nombre AS caso,
    e.descripcion AS evidencia,
    m.tipo,
    m.titulo AS multimedia,
    m.descripcion,
    m.fuente
FROM public.expediente ex
JOIN public.caso c
    ON ex.expediente_id = c.expediente_id
JOIN public.multimedia m
    ON c.caso_id = m.caso_id
LEFT JOIN public.evidencia e
    ON m.evidencia_id = e.evidencia_id;

CREATE OR REPLACE VIEW public.vw_episodio_quantomali AS
SELECT
    codigo AS expediente_codigo,
    titulo AS titulo_episodio,
    pregunta AS pregunta_investigacion,
    resumen,
    conclusion,
    estado,
    fecha_inicio,
    fecha_publicacion
FROM public.expediente;

CREATE OR REPLACE VIEW public.vw_expediente_evidencias AS
SELECT
    ex.codigo AS expediente_codigo,
    ex.titulo AS expediente,
    c.nombre AS caso,
    ev.tipo AS tipo_evidencia,
    ev.descripcion AS evidencia,
    f.nombre AS fuente,
    f.autor,
    ev.nivel AS nivel_credibilidad
FROM public.expediente ex
JOIN public.caso c
    ON ex.expediente_id = c.expediente_id
JOIN public.evidencia ev
    ON c.caso_id = ev.caso_id
JOIN public.fuente f
    ON ev.fuente_id = f.fuente_id;

CREATE OR REPLACE VIEW public.vw_expediente_hipotesis AS
SELECT
    ex.codigo AS expediente_codigo,
    ex.titulo AS expediente,
    c.nombre AS caso,
    h.titulo AS hipotesis,
    h.tipo_hipotesis,
    h.estado,
    h.nivel_confianza,
    e.descripcion AS evidencia,
    he.relacion,
    he.analisis
FROM public.expediente ex
JOIN public.caso c
    ON ex.expediente_id = c.expediente_id
JOIN public.hipotesis h
    ON c.caso_id = h.caso_id
LEFT JOIN public.hipotesis_evidencia he
    ON h.hipotesis_id = he.hipotesis_id
LEFT JOIN public.evidencia e
    ON he.evidencia_id = e.evidencia_id;

CREATE OR REPLACE VIEW public.vw_expediente_timeline AS
SELECT
    ex.codigo AS expediente_codigo,
    ex.titulo AS expediente,
    c.nombre AS caso,
    ev.orden_cronologico,
    ev.fecha_inicio,
    ev.titulo AS evento,
    te.nombre AS tipo_evento,
    ev.importancia
FROM public.expediente ex
JOIN public.caso c
    ON ex.expediente_id = c.expediente_id
JOIN public.evento ev
    ON c.caso_id = ev.caso_id
JOIN public.tipo_evento te
    ON ev.tipo_evento_id = te.tipo_evento_id;

CREATE OR REPLACE VIEW public.vw_expediente_ubicaciones AS
SELECT
    ex.codigo AS expediente_codigo,
    ex.titulo AS expediente,
    c.nombre AS caso,
    u.nombre AS ubicacion,
    u.tipo_ubicacion,
    u.pais,
    u.estado_region,
    u.latitud,
    u.longitud,
    u.descripcion
FROM public.expediente ex
JOIN public.caso c
    ON ex.expediente_id = c.expediente_id
JOIN public.ubicacion u
    ON c.caso_id = u.caso_id;
