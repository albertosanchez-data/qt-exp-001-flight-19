-- ============================================================
-- QT-EXP-001 — Flight 19
-- Database Schema
-- PostgreSQL
-- ============================================================

-- ------------------------------------------------------------
-- 1. EXPEDIENTE
-- ------------------------------------------------------------

CREATE TABLE public.expediente (
    expediente_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    codigo VARCHAR(20) NOT NULL UNIQUE,
    titulo VARCHAR(200) NOT NULL,
    pregunta TEXT NOT NULL,
    resumen TEXT,
    conclusion TEXT,
    fecha_inicio DATE,
    fecha_publicacion DATE,
    estado VARCHAR(30) NOT NULL
);

-- ------------------------------------------------------------
-- 2. FUENTE
-- ------------------------------------------------------------

CREATE TABLE public.fuente (
    fuente_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(200) NOT NULL,
    autor VARCHAR(200),
    url TEXT,
    anio INT,
    credibilidad INT,
    tipo VARCHAR(50)
);

-- ------------------------------------------------------------
-- 3. TIPO DE EVENTO
-- ------------------------------------------------------------

CREATE TABLE public.tipo_evento (
    tipo_evento_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE,
    descripcion TEXT
);

-- ------------------------------------------------------------
-- 4. CASO
-- ------------------------------------------------------------

CREATE TABLE public.caso (
    caso_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    expediente_id INT NOT NULL,
    nombre VARCHAR(200) NOT NULL,
    fecha DATE,
    tipo VARCHAR(50) NOT NULL,
    descripcion TEXT,
    estado VARCHAR(30) NOT NULL,

    CONSTRAINT caso_expediente_id_fkey
        FOREIGN KEY (expediente_id)
        REFERENCES public.expediente(expediente_id)
);

-- ------------------------------------------------------------
-- 5. EVENTO
-- ------------------------------------------------------------

CREATE TABLE public.evento (
    evento_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    caso_id INT NOT NULL,
    tipo_evento_id INT NOT NULL,
    fecha_inicio DATE,
    fecha_fin DATE,
    titulo VARCHAR(200) NOT NULL,
    descripcion TEXT,
    orden_cronologico INT,
    fallecidos INT DEFAULT 0,
    heridos INT DEFAULT 0,
    desaparecidos INT DEFAULT 0,
    supervivientes INT DEFAULT 0,
    importancia INT DEFAULT 1,

    CONSTRAINT evento_importancia_check
        CHECK (importancia >= 1 AND importancia <= 4),

    CONSTRAINT evento_caso_fk
        FOREIGN KEY (caso_id)
        REFERENCES public.caso(caso_id),

    CONSTRAINT evento_tipo_evento_fk
        FOREIGN KEY (tipo_evento_id)
        REFERENCES public.tipo_evento(tipo_evento_id)
);

-- ------------------------------------------------------------
-- 6. EVIDENCIA
-- ------------------------------------------------------------

CREATE TABLE public.evidencia (
    evidencia_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    caso_id INT NOT NULL,
    fuente_id INT NOT NULL,
    tipo VARCHAR(50) NOT NULL,
    descripcion TEXT NOT NULL,
    fecha DATE,
    nivel INT,

    CONSTRAINT evidencia_caso_id_fkey
        FOREIGN KEY (caso_id)
        REFERENCES public.caso(caso_id),

    CONSTRAINT evidencia_fuente_id_fkey
        FOREIGN KEY (fuente_id)
        REFERENCES public.fuente(fuente_id)
);

-- ------------------------------------------------------------
-- 7. HIPÓTESIS
-- ------------------------------------------------------------

CREATE TABLE public.hipotesis (
    hipotesis_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    caso_id INT NOT NULL,
    titulo VARCHAR(200) NOT NULL,
    descripcion TEXT NOT NULL,
    tipo_hipotesis VARCHAR(50) NOT NULL,
    estado VARCHAR(50) NOT NULL,
    nivel_confianza INT NOT NULL,
    conclusion_investigador TEXT,
    fecha_creacion DATE DEFAULT CURRENT_DATE,

    CONSTRAINT hipotesis_confianza_check
        CHECK (nivel_confianza >= 1 AND nivel_confianza <= 10),

    CONSTRAINT hipotesis_caso_fk
        FOREIGN KEY (caso_id)
        REFERENCES public.caso(caso_id)
);

-- ------------------------------------------------------------
-- 8. RELACIÓN HIPÓTESIS - EVIDENCIA
-- ------------------------------------------------------------

CREATE TABLE public.hipotesis_evidencia (
    hipotesis_evidencia_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    hipotesis_id INT NOT NULL,
    evidencia_id INT NOT NULL,
    relacion VARCHAR(30) NOT NULL,
    analisis TEXT,

    CONSTRAINT hipotesis_evidencia_relacion_check
        CHECK (relacion IN ('A favor', 'En contra')),

    CONSTRAINT hipotesis_evidencia_hipotesis_fk
        FOREIGN KEY (hipotesis_id)
        REFERENCES public.hipotesis(hipotesis_id),

    CONSTRAINT hipotesis_evidencia_evidencia_fk
        FOREIGN KEY (evidencia_id)
        REFERENCES public.evidencia(evidencia_id)
);

-- ------------------------------------------------------------
-- 9. MULTIMEDIA
-- ------------------------------------------------------------

CREATE TABLE public.multimedia (
    multimedia_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    caso_id INT NOT NULL,
    evidencia_id INT,
    tipo VARCHAR(50) NOT NULL,
    titulo VARCHAR(200) NOT NULL,
    descripcion TEXT,
    url TEXT,
    fuente VARCHAR(200),
    fecha DATE,

    CONSTRAINT multimedia_caso_fk
        FOREIGN KEY (caso_id)
        REFERENCES public.caso(caso_id),

    CONSTRAINT multimedia_evidencia_fk
        FOREIGN KEY (evidencia_id)
        REFERENCES public.evidencia(evidencia_id)
);

-- ------------------------------------------------------------
-- 10. UBICACIÓN
-- ------------------------------------------------------------

CREATE TABLE public.ubicacion (
    ubicacion_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    caso_id INT NOT NULL,
    nombre VARCHAR(200) NOT NULL,
    tipo_ubicacion VARCHAR(50) NOT NULL,
    pais VARCHAR(100),
    estado_region VARCHAR(100),
    latitud NUMERIC(10,7),
    longitud NUMERIC(10,7),
    descripcion TEXT,

    CONSTRAINT ubicacion_caso_fk
        FOREIGN KEY (caso_id)
        REFERENCES public.caso(caso_id)
);
