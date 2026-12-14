DROP TABLE IF EXISTS "public"."chat_messages";
DROP TABLE IF EXISTS "public"."collection_items";
DROP TABLE IF EXISTS "public"."chat_sessions";
DROP TABLE IF EXISTS "public"."users";
DROP TABLE IF EXISTS "public"."collections";
DROP TABLE IF EXISTS "public"."articles";
DROP TABLE IF EXISTS "public"."ai_recommendations";
-- Sequence and defined type
CREATE SEQUENCE IF NOT EXISTS chat_messages_id_seq;
CREATE SEQUENCE IF NOT EXISTS collection_items_id_seq;
CREATE SEQUENCE IF NOT EXISTS chat_sessions_id_seq;
CREATE SEQUENCE IF NOT EXISTS users_id_seq;
CREATE SEQUENCE IF NOT EXISTS collections_id_seq;
CREATE SEQUENCE IF NOT EXISTS articles_id_seq;
CREATE SEQUENCE IF NOT EXISTS ai_recommendations_id_seq;
DROP TYPE IF EXISTS "public"."chat_role";
CREATE TYPE "public"."chat_role" AS ENUM ('user', 'assistant', 'system');
DROP TYPE IF EXISTS "public"."article_tipo";
CREATE TYPE "public"."article_tipo" AS ENUM ('alimento', 'bebida');

-- Table Definition
CREATE TABLE "public"."chat_messages" (
    "id" int8 NOT NULL DEFAULT nextval('chat_messages_id_seq'::regclass),
    "session_id" int8 NOT NULL,
    "role" "public"."chat_role" NOT NULL,
    "content" text NOT NULL,
    "created_at" timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY ("id")
);

-- Table Definition
CREATE TABLE "public"."collection_items" (
    "id" int8 NOT NULL DEFAULT nextval('collection_items_id_seq'::regclass),
    "collection_id" int8 NOT NULL,
    "article_id" int8 NOT NULL,
    "tipo" "public"."article_tipo",
    "created_at" timestamptz NOT NULL DEFAULT now(),
    "cantidad" numeric(7,2) NOT NULL DEFAULT 1,
    "notas" text,
    PRIMARY KEY ("id")
);

-- Table Definition
CREATE TABLE "public"."chat_sessions" (
    "id" int8 NOT NULL DEFAULT nextval('chat_sessions_id_seq'::regclass),
    "user_id" int8 NOT NULL,
    "created_at" timestamptz NOT NULL DEFAULT now(),
    "titulo" text NOT NULL DEFAULT 'Nueva conversación'::text,
    "updated_at" timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY ("id")
);

-- Table Definition
CREATE TABLE "public"."users" (
    "id" int8 NOT NULL DEFAULT nextval('users_id_seq'::regclass),
    "email" citext NOT NULL,
    "password_hash" text NOT NULL,
    "peso_kg" numeric(5,2),
    "altura_cm" numeric(5,2),
    "objetivo" text,
    "created_at" timestamptz NOT NULL DEFAULT now(),
    "nombre" text,
    "fecha_nacimiento" date,
    "nivel_actividad" text,
    PRIMARY KEY ("id")
);

-- Table Definition
CREATE TABLE "public"."collections" (
    "id" int8 NOT NULL DEFAULT nextval('collections_id_seq'::regclass),
    "user_id" int8 NOT NULL,
    "nombre" text NOT NULL,
    "descripcion" text,
    "created_at" timestamptz NOT NULL DEFAULT now(),
    "imagen_url" text,
    "updated_at" timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY ("id")
);

-- Table Definition
CREATE TABLE "public"."articles" (
    "id" int8 NOT NULL DEFAULT nextval('articles_id_seq'::regclass),
    "nombre" text NOT NULL,
    "tipo" "public"."article_tipo" NOT NULL,
    "kcal" numeric(7,2) NOT NULL DEFAULT 0,
    "proteina_g" numeric(7,2) NOT NULL DEFAULT 0,
    "precio" numeric(8,2) NOT NULL DEFAULT 0,
    "created_at" timestamptz NOT NULL DEFAULT now(),
    "descripcion" text,
    "imagen_url" text,
    "activo" bool NOT NULL DEFAULT true,
    "unidad_porcion" text,
    "carbohidratos_g" numeric(7,2),
    "grasas_g" numeric(7,2),
    "fibra_g" numeric(7,2),
    "azucares_g" numeric(7,2),
    "sodio_mg" numeric(9,2),
    "cantidad_porcion" numeric(7,2),
    "unidad_medida" text,
    "marca" text,
    "ingredientes" text,
    "alergenos" text,
    PRIMARY KEY ("id")
);

-- Table Definition
CREATE TABLE "public"."ai_recommendations" (
    "id" int8 NOT NULL DEFAULT nextval('ai_recommendations_id_seq'::regclass),
    "user_id" int8 NOT NULL,
    "session_id" int8,
    "peso_kg" numeric(5,2) NOT NULL,
    "kcal_articulos" numeric(9,2) NOT NULL DEFAULT 0,
    "proteina_articulos_g" numeric(9,2) NOT NULL DEFAULT 0,
    "recomendacion" text NOT NULL,
    "created_at" timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY ("id")
);




INSERT INTO "public"."users" ("id", "email", "password_hash", "peso_kg", "altura_cm", "objetivo", "created_at", "nombre", "fecha_nacimiento", "nivel_actividad") VALUES
(1, 'jhoan@test.com', 'hash_de_prueba_no_real', 75.50, 178.00, 'volumen', '2026-12-05 20:38:14.823011+00', NULL, NULL, NULL);
INSERT INTO "public"."collections" ("id", "user_id", "nombre", "descripcion", "created_at", "imagen_url", "updated_at") VALUES
(2, 1, 'Prueba', NULL, '2026-12-05 20:54:27.752337+00', NULL, '2026-12-10 19:55:13.786385+00'),
(3, 1, 'Prueba', NULL, '2026-12-05 20:54:38.428968+00', NULL, '2026-12-10 19:55:13.786385+00');
INSERT INTO "public"."articles" ("id", "nombre", "tipo", "kcal", "proteina_g", "precio", "created_at", "descripcion", "imagen_url", "activo", "unidad_porcion", "carbohidratos_g", "grasas_g", "fibra_g", "azucares_g", "sodio_mg", "cantidad_porcion", "unidad_medida", "marca", "ingredientes", "alergenos") VALUES
(2, 'Bebida de avena con proteína', 'bebida', 210.00, 8.00, 2.20, '2026-12-05 20:38:14.818744+00', NULL, NULL, 't', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(3, 'Yogur griego bebible', 'bebida', 150.00, 15.00, 1.80, '2026-12-05 20:38:14.818744+00', NULL, NULL, 't', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(4, 'Agua de coco natural', 'bebida', 60.00, 0.50, 1.50, '2026-12-05 20:38:14.818744+00', NULL, NULL, 't', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(5, 'Barra de proteína (40 g)', 'alimento', 180.00, 20.00, 2.00, '2026-12-05 20:38:14.818744+00', NULL, NULL, 't', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(6, 'Pechuga de pollo (150 g)', 'alimento', 248.00, 46.00, 3.20, '2026-12-05 20:38:14.818744+00', NULL, NULL, 't', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(7, 'Atún en lata (agua)', 'alimento', 120.00, 26.00, 1.90, '2026-12-05 20:38:14.818744+00', NULL, NULL, 't', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(8, 'Huevos (2 unidades)', 'alimento', 140.00, 12.00, 0.80, '2026-12-05 20:38:14.818744+00', NULL, NULL, 't', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(9, 'Queso fresco (80 g)', 'alimento', 200.00, 14.00, 1.60, '2026-12-05 20:38:14.818744+00', NULL, NULL, 't', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);



-- Indices
CREATE INDEX idx_chat_messages_session ON public.chat_messages USING btree (session_id, id);

ALTER TABLE "public"."chat_messages" ADD FOREIGN KEY ("session_id") REFERENCES "public"."chat_sessions"("id") ON DELETE CASCADE;

-- Indices
CREATE UNIQUE INDEX collection_items_collection_id_article_id_key ON public.collection_items USING btree (collection_id, article_id);
CREATE INDEX idx_citems_collection ON public.collection_items USING btree (collection_id);
CREATE INDEX idx_citems_article ON public.collection_items USING btree (article_id);

ALTER TABLE "public"."collection_items" ADD FOREIGN KEY ("article_id") REFERENCES "public"."articles"("id") ON DELETE RESTRICT;

ALTER TABLE "public"."collection_items" ADD FOREIGN KEY ("collection_id") REFERENCES "public"."collections"("id") ON DELETE CASCADE;

-- Indices
CREATE INDEX idx_chat_sessions_user ON public.chat_sessions USING btree (user_id);
CREATE INDEX idx_chat_sessions_updated ON public.chat_sessions USING btree (user_id, updated_at DESC);

ALTER TABLE "public"."chat_sessions" ADD FOREIGN KEY ("user_id") REFERENCES "public"."users"("id") ON DELETE CASCADE;

-- Indices
CREATE UNIQUE INDEX users_email_key ON public.users USING btree (email);

ALTER TABLE "public"."users" ADD CONSTRAINT "users_altura_cm_check" CHECK (((altura_cm IS NULL) OR (altura_cm > (0)::numeric)));

ALTER TABLE "public"."users" ADD CONSTRAINT "users_peso_kg_check" CHECK (((peso_kg IS NULL) OR (peso_kg > (0)::numeric)));

-- Indices
CREATE INDEX idx_collections_user ON public.collections USING btree (user_id);

ALTER TABLE "public"."collections" ADD FOREIGN KEY ("user_id") REFERENCES "public"."users"("id") ON DELETE CASCADE;

-- Indices
CREATE INDEX idx_articles_tipo ON public.articles USING btree (tipo);
CREATE INDEX idx_articles_activo ON public.articles USING btree (activo);

ALTER TABLE "public"."articles" ADD CONSTRAINT "articles_kcal_check" CHECK ((kcal >= (0)::numeric));

ALTER TABLE "public"."articles" ADD CONSTRAINT "articles_precio_check" CHECK ((precio >= (0)::numeric));

ALTER TABLE "public"."articles" ADD CONSTRAINT "articles_proteina_g_check" CHECK ((proteina_g >= (0)::numeric));

ALTER TABLE "public"."articles" ADD CONSTRAINT "chk_articles_azucares" CHECK (((azucares_g IS NULL) OR (azucares_g >= (0)::numeric)));

ALTER TABLE "public"."articles" ADD CONSTRAINT "chk_articles_fibra" CHECK (((fibra_g IS NULL) OR (fibra_g >= (0)::numeric)));

ALTER TABLE "public"."articles" ADD CONSTRAINT "chk_articles_porcion" CHECK (((cantidad_porcion IS NULL) OR (cantidad_porcion > (0)::numeric)));

ALTER TABLE "public"."articles" ADD CONSTRAINT "chk_articles_porcion_unidad" CHECK ((((cantidad_porcion IS NULL) AND (unidad_medida IS NULL)) OR ((cantidad_porcion IS NOT NULL) AND (unidad_medida IS NOT NULL))));

ALTER TABLE "public"."articles" ADD CONSTRAINT "chk_articles_sodio" CHECK (((sodio_mg IS NULL) OR (sodio_mg >= (0)::numeric)));

-- Indices
CREATE INDEX idx_ai_recommendations_user ON public.ai_recommendations USING btree (user_id, created_at DESC);

ALTER TABLE "public"."ai_recommendations" ADD FOREIGN KEY ("session_id") REFERENCES "public"."chat_sessions"("id") ON DELETE SET NULL;

ALTER TABLE "public"."ai_recommendations" ADD FOREIGN KEY ("user_id") REFERENCES "public"."users"("id") ON DELETE CASCADE;

ALTER TABLE "public"."ai_recommendations" ADD CONSTRAINT "ai_recommendations_kcal_articulos_check" CHECK ((kcal_articulos >= (0)::numeric));

ALTER TABLE "public"."ai_recommendations" ADD CONSTRAINT "ai_recommendations_peso_kg_check" CHECK ((peso_kg > (0)::numeric));

ALTER TABLE "public"."ai_recommendations" ADD CONSTRAINT "ai_recommendations_proteina_articulos_g_check" CHECK ((proteina_articulos_g >= (0)::numeric));

