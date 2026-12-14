
-- ===========================UPDATE 1 =================================
--  NUTRIAPP — SCRIPT COMPLETO DE INICIALIZACIÓN
--  PostgreSQL 16+
--  Ejecuta todo de una vez. Idempotente: puede correrse varias veces.
-- ============================================================

-- ============================================================
--  1) EXTENSIONES Y TIPOS
-- ============================================================
CREATE EXTENSION IF NOT EXISTS citext;

DO $$ BEGIN
    CREATE TYPE article_tipo AS ENUM ('alimento', 'bebida');
EXCEPTION WHEN duplicate_object THEN NULL; END $$;

DO $$ BEGIN
    CREATE TYPE chat_role AS ENUM ('user', 'assistant', 'system');
EXCEPTION WHEN duplicate_object THEN NULL; END $$;

-- ============================================================
--  2) TABLAS
-- ============================================================

-- USERS
CREATE TABLE IF NOT EXISTS users (
    id            BIGSERIAL PRIMARY KEY,
    email         CITEXT      NOT NULL UNIQUE,
    password_hash TEXT        NOT NULL,
    peso_kg       NUMERIC(5,2) CHECK (peso_kg   IS NULL OR peso_kg   > 0),
    altura_cm     NUMERIC(5,2) CHECK (altura_cm IS NULL OR altura_cm > 0),
    objetivo      TEXT,       -- 'volumen' | 'deficit' | 'mantenimiento'
    created_at    TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- ARTICLES
CREATE TABLE IF NOT EXISTS articles (
    id          BIGSERIAL    PRIMARY KEY,
    nombre      TEXT         NOT NULL,
    tipo        article_tipo NOT NULL,
    kcal        NUMERIC(7,2) NOT NULL DEFAULT 0 CHECK (kcal       >= 0),
    proteina_g  NUMERIC(7,2) NOT NULL DEFAULT 0 CHECK (proteina_g >= 0),
    precio      NUMERIC(8,2) NOT NULL DEFAULT 0 CHECK (precio     >= 0),
    created_at  TIMESTAMPTZ  NOT NULL DEFAULT now()
);

-- COLLECTIONS
CREATE TABLE IF NOT EXISTS collections (
    id          BIGSERIAL   PRIMARY KEY,
    user_id     BIGINT      NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    nombre      TEXT        NOT NULL,
    descripcion TEXT,
    created_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- COLLECTION_ITEMS
CREATE TABLE IF NOT EXISTS collection_items (
    id            BIGSERIAL    PRIMARY KEY,
    collection_id BIGINT       NOT NULL REFERENCES collections(id) ON DELETE CASCADE,
    article_id    BIGINT       NOT NULL REFERENCES articles(id)    ON DELETE RESTRICT,
    tipo          article_tipo,
    created_at    TIMESTAMPTZ  NOT NULL DEFAULT now(),
    UNIQUE (collection_id, article_id)
);

-- CHAT_SESSIONS
CREATE TABLE IF NOT EXISTS chat_sessions (
    id         BIGSERIAL   PRIMARY KEY,
    user_id    BIGINT      NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- CHAT_MESSAGES
CREATE TABLE IF NOT EXISTS chat_messages (
    id         BIGSERIAL   PRIMARY KEY,
    session_id BIGINT      NOT NULL REFERENCES chat_sessions(id) ON DELETE CASCADE,
    role       chat_role   NOT NULL,
    content    TEXT        NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- ============================================================
--  3) ÍNDICES
-- ============================================================
CREATE INDEX IF NOT EXISTS idx_collections_user      ON collections(user_id);
CREATE INDEX IF NOT EXISTS idx_citems_collection     ON collection_items(collection_id);
CREATE INDEX IF NOT EXISTS idx_citems_article        ON collection_items(article_id);
CREATE INDEX IF NOT EXISTS idx_chat_sessions_user    ON chat_sessions(user_id);
CREATE INDEX IF NOT EXISTS idx_chat_messages_session ON chat_messages(session_id, id);
CREATE INDEX IF NOT EXISTS idx_articles_tipo         ON articles(tipo);

-- ============================================================
--  4) DATOS DE PRUEBA
-- ============================================================

-- 4.1 Artículos (9)
INSERT INTO articles (nombre, tipo, kcal, proteina_g, precio) VALUES
('Batido de proteína Whey (30 g)', 'bebida',   160, 24.0, 2.50),
('Bebida de avena con proteína',   'bebida',   210,  8.0, 2.20),
('Yogur griego bebible',           'bebida',   150, 15.0, 1.80),
('Agua de coco natural',           'bebida',    60,  0.5, 1.50),
('Barra de proteína (40 g)',       'alimento', 180, 20.0, 2.00),
('Pechuga de pollo (150 g)',       'alimento', 248, 46.0, 3.20),
('Atún en lata (agua)',            'alimento', 120, 26.0, 1.90),
('Huevos (2 unidades)',            'alimento', 140, 12.0, 0.80),
('Queso fresco (80 g)',            'alimento', 200, 14.0, 1.60)
ON CONFLICT DO NOTHING;

-- 4.2 Usuario de prueba
INSERT INTO users (email, password_hash, peso_kg, altura_cm, objetivo) VALUES
('jhoan@test.com', 'hash_de_prueba_no_real', 75.5, 178.0, 'volumen')
ON CONFLICT (email) DO NOTHING;

-- ============================================================
--  5) VERIFICACIÓN — las 4 queries devuelven lo esperado
-- ============================================================

-- 5.1 Tablas creadas (esperado: 6 filas)
SELECT 'TABLAS' AS check_name, COUNT(*) AS total
FROM pg_tables
WHERE schemaname = 'public'
  AND tablename IN ('users','articles','collections','collection_items','chat_sessions','chat_messages');

-- 5.2 Enums creados (esperado: 2 filas)
SELECT typname AS enum_name
FROM pg_type
WHERE typtype = 'e'
ORDER BY typname;

-- 5.3 Foreign keys con su regla ON DELETE (esperado: 5 filas)
SELECT
    tc.table_name,
    kcu.column_name,
    ccu.table_name AS foreign_table,
    rc.delete_rule
FROM information_schema.table_constraints AS tc
JOIN information_schema.key_column_usage AS kcu
    ON tc.constraint_name = kcu.constraint_name
JOIN information_schema.constraint_column_usage AS ccu
    ON ccu.constraint_name = tc.constraint_name
JOIN information_schema.referential_constraints AS rc
    ON rc.constraint_name = tc.constraint_name
WHERE tc.constraint_type = 'FOREIGN KEY'
ORDER BY tc.table_name;

-- 5.4 Conteo de datos (esperado: articles=9, users=1)
SELECT 'articles' AS tabla, COUNT(*) AS filas FROM articles
UNION ALL
SELECT 'users', COUNT(*) FROM users;

 
/*Este script es para ejecutar después del script de inicialización UPDATE 1. 
Utilizo ALTER TABLE para agregar los campos que faltan.*/
    -- ======================= 2 UPDATE =====================================
    -- NUTRIAPP - MIGRACION DE MEJORAS
    -- PostgreSQL 16+
    -- Compatible con tablas ya creadas
    -- ============================================================

    -- ============================================================
    -- 1. USERS: perfil del usuario
    -- ============================================================

    ALTER TABLE users
    ADD COLUMN IF NOT EXISTS nombre TEXT;

    ALTER TABLE users
    ADD COLUMN IF NOT EXISTS fecha_nacimiento DATE;

    ALTER TABLE users
    ADD COLUMN IF NOT EXISTS nivel_actividad TEXT;

    -- ============================================================
    -- 2. ARTICLES: galería de alimentos y bebidas
    -- ============================================================

    ALTER TABLE articles
    ADD COLUMN IF NOT EXISTS descripcion TEXT;

    ALTER TABLE articles
    ADD COLUMN IF NOT EXISTS imagen_url TEXT;

ALTER TABLE articles
ADD COLUMN IF NOT EXISTS activo BOOLEAN NOT NULL DEFAULT TRUE;

ALTER TABLE articles
ADD COLUMN IF NOT EXISTS unidad_porcion TEXT;

ALTER TABLE articles
ADD COLUMN IF NOT EXISTS carbohidratos_g NUMERIC(7,2);

ALTER TABLE articles
ADD COLUMN IF NOT EXISTS grasas_g NUMERIC(7,2);

-- ============================================================
-- 3. COLLECTIONS: colecciones del usuario
-- ============================================================

ALTER TABLE collections
ADD COLUMN IF NOT EXISTS imagen_url TEXT;

ALTER TABLE collections
ADD COLUMN IF NOT EXISTS updated_at TIMESTAMPTZ NOT NULL DEFAULT now();

-- ============================================================
-- 4. COLLECTION_ITEMS: artículos guardados
-- ============================================================

ALTER TABLE collection_items
ADD COLUMN IF NOT EXISTS cantidad NUMERIC(7,2) NOT NULL DEFAULT 1;

ALTER TABLE collection_items
ADD COLUMN IF NOT EXISTS notas TEXT;

-- ============================================================
-- 5. CHAT_SESSIONS: conversaciones
-- ============================================================

ALTER TABLE chat_sessions
ADD COLUMN IF NOT EXISTS titulo TEXT NOT NULL DEFAULT 'Nueva conversación';

ALTER TABLE chat_sessions
ADD COLUMN IF NOT EXISTS updated_at TIMESTAMPTZ NOT NULL DEFAULT now();

-- ============================================================
-- 6. INDICES ADICIONALES
-- ============================================================

CREATE INDEX IF NOT EXISTS idx_articles_activo
ON articles(activo);

CREATE INDEX IF NOT EXISTS idx_chat_sessions_updated
ON chat_sessions(user_id, updated_at DESC);

-- ============================================================
-- FIN DE MIGRACION
-- ============================================================


/*Este script es para ejecutar después del script de UPDATE 2 . 
Utilizo ALTER TABLE para agregar los campos que faltan.*/
-- =============================UPDATE 3 ===============================
/* 7. AI_RECOMMENDATIONS: historial nutricional de IA La idea es guardar información como:
- Usuario que realizó la consulta.
- Sesión de chat asociada.
- Peso utilizado para el cálculo.
- Calorías y proteínas de los artículos consultados.
- Recomendación generada por Ollama.
- Fecha de la consulta.*/
-- ============================================================

CREATE TABLE IF NOT EXISTS ai_recommendations (
    id BIGSERIAL PRIMARY KEY,

    user_id BIGINT NOT NULL
        REFERENCES users(id) ON DELETE CASCADE,

    session_id BIGINT
        REFERENCES chat_sessions(id) ON DELETE SET NULL,

    peso_kg NUMERIC(5,2) NOT NULL
        CHECK (peso_kg > 0),

    kcal_articulos NUMERIC(9,2) NOT NULL DEFAULT 0
        CHECK (kcal_articulos >= 0),

    proteina_articulos_g NUMERIC(9,2) NOT NULL DEFAULT 0
        CHECK (proteina_articulos_g >= 0),

    recomendacion TEXT NOT NULL,

    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_ai_recommendations_user
ON ai_recommendations(user_id, created_at DESC);




/*Este script es para ejecutar después del script de UPDATE 3 . 
Utilizo ALTER TABLE para agregar los campos que faltan.*/
-- =======================UPDATE 4=====================================
-- AMPLIACION DE INFORMACION NUTRICIONAL
-- PostgreSQL 16+
-- ============================================================

-- 1. INFORMACION NUTRICIONAL ADICIONAL

ALTER TABLE articles
ADD COLUMN IF NOT EXISTS fibra_g NUMERIC(7,2);

ALTER TABLE articles
ADD COLUMN IF NOT EXISTS azucares_g NUMERIC(7,2);

ALTER TABLE articles
ADD COLUMN IF NOT EXISTS sodio_mg NUMERIC(9,2);

-- 2. INFORMACION DE PORCIONES

ALTER TABLE articles
ADD COLUMN IF NOT EXISTS cantidad_porcion NUMERIC(7,2);

ALTER TABLE articles
ADD COLUMN IF NOT EXISTS unidad_medida TEXT;

-- 3. INFORMACION COMERCIAL

ALTER TABLE articles
ADD COLUMN IF NOT EXISTS marca TEXT;

ALTER TABLE articles
ADD COLUMN IF NOT EXISTS ingredientes TEXT;

ALTER TABLE articles
ADD COLUMN IF NOT EXISTS alergenos TEXT;

-- 4. RESTRICCIONES NUTRICIONALES
-- ============================================================
-- NUTRIAPP - VALIDACIONES NUTRICIONALES
-- Ejecutar después de UPDATE 4
-- Compatible con ejecuciones repetidas
--Con esto PostgreSQL comprueba si la restricción ya existe en la tabla articles antes de crearla.
-- ============================================================

DO $$
BEGIN

    IF NOT EXISTS (
        SELECT 1 FROM pg_constraint
        WHERE conname = 'chk_articles_fibra'
          AND conrelid = 'articles'::regclass
    ) THEN
        ALTER TABLE articles
        ADD CONSTRAINT chk_articles_fibra
        CHECK (fibra_g IS NULL OR fibra_g >= 0);
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM pg_constraint
        WHERE conname = 'chk_articles_azucares'
          AND conrelid = 'articles'::regclass
    ) THEN
        ALTER TABLE articles
        ADD CONSTRAINT chk_articles_azucares
        CHECK (azucares_g IS NULL OR azucares_g >= 0);
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM pg_constraint
        WHERE conname = 'chk_articles_sodio'
          AND conrelid = 'articles'::regclass
    ) THEN
        ALTER TABLE articles
        ADD CONSTRAINT chk_articles_sodio
        CHECK (sodio_mg IS NULL OR sodio_mg >= 0);
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM pg_constraint
        WHERE conname = 'chk_articles_porcion'
          AND conrelid = 'articles'::regclass
    ) THEN
        ALTER TABLE articles
        ADD CONSTRAINT chk_articles_porcion
        CHECK (cantidad_porcion IS NULL OR cantidad_porcion > 0);
    END IF;

END $$;

-- ============================================================
-- FIN UPDATE 4
-- ============================================================

-- 4. RESTRICCIONES NUTRICIONALES
-- =============================UPDATE 5===============================
-- NUTRIAPP - VALIDACIONES NUTRICIONALES
-- Ejecutar después de UPDATE 4
-- Compatible con ejecuciones repetidas
--Podría agregar una restricción que obligue a que ambos campos estén informados juntos:
--Recomendación
--Esta restricción es útil para asegurar que el frontend pueda interpretar la porción correctamente.
--Eso sí: no obliga a que todos los artículos tengan una porción definida.
-- Si ambos campos están en NULL, la fila sigue siendo válida.
-- ============================================================

DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM pg_constraint
        WHERE conname = 'chk_articles_porcion_unidad'
          AND conrelid = 'articles'::regclass
    ) THEN
        ALTER TABLE articles
        ADD CONSTRAINT chk_articles_porcion_unidad
        CHECK (
            (cantidad_porcion IS NULL AND unidad_medida IS NULL)
            OR
            (cantidad_porcion IS NOT NULL AND unidad_medida IS NOT NULL)
        );
    END IF;
END $$;

-- ============================================================
-- FIN UPDATE 5
-- ============================================================
