
-- ============================
-- INSERTS (15 por tabla)
 
/* si se le muestra un error Query 50: ERROR: insert or update on table "ai_recommendations violates foreign key constraint "ai_recommendations_session_id_fkey" DETAIL: Key (session_id)=(1) is not present in table "chat_sessions". hay que eliminar el user que esta creado o que se aya creado por defecto que tenga el id 1 de la db o de datos-artficiales-db-test-api.sql por que choca con el user con el id de 1 este: (1,'jhoan@test.com','hash',75.5,178,'volumen',now(),'Jhoan','1995-06-12','moderado'),
 */
-- ============================

-- USERS
INSERT INTO public.users (id, email, password_hash, peso_kg, altura_cm, objetivo, created_at, nombre, fecha_nacimiento, nivel_actividad) VALUES
(1,'jhoan@test.com','hash',75.5,178,'volumen',now(),'Jhoan','1995-06-12','moderado'),
(2,'ana@test.com','hash',62.3,165,'definición',now(),'Ana','1992-03-21','alto'),
(3,'carlos@test.com','hash',80.1,180,'volumen',now(),'Carlos','1988-11-02','bajo'),
(4,'maria@test.com','hash',55,160,'salud',now(),'María','1999-01-15','moderado'),
(5,'luis@test.com','hash',90,175,'volumen',now(),'Luis','1985-07-30','alto'),
(6,'sofia@test.com','hash',48,158,'definición',now(),'Sofía','2000-09-10','bajo'),
(7,'pedro@test.com','hash',70,172,'salud',now(),'Pedro','1993-04-18','moderado'),
(8,'laura@test.com','hash',65,168,'definición',now(),'Laura','1997-12-25','alto'),
(9,'diego@test.com','hash',85,182,'volumen',now(),'Diego','1989-05-05','bajo'),
(10,'valentina@test.com','hash',52,162,'salud',now(),'Valentina','1996-08-14','moderado'),
(11,'andres@test.com','hash',78,177,'definición',now(),'Andrés','1994-02-02','alto'),
(12,'camila@test.com','hash',60,164,'salud',now(),'Camila','1998-10-09','bajo'),
(13,'jorge@test.com','hash',82,181,'volumen',now(),'Jorge','1987-03-03','moderado'),
(14,'paula@test.com','hash',58,159,'definición',now(),'Paula','1991-06-06','alto'),
(15,'ricardo@test.com','hash',92,185,'volumen',now(),'Ricardo','1984-09-19','bajo');

-- COLLECTIONS
INSERT INTO public.collections (id,user_id,nombre,descripcion,created_at,imagen_url,updated_at) VALUES
(1,1,'Colección 1','Desc 1',now(),NULL,now()),
(2,2,'Colección 2','Desc 2',now(),NULL,now()),
(3,3,'Colección 3','Desc 3',now(),NULL,now()),
(4,4,'Colección 4','Desc 4',now(),NULL,now()),
(5,5,'Colección 5','Desc 5',now(),NULL,now()),
(6,6,'Colección 6','Desc 6',now(),NULL,now()),
(7,7,'Colección 7','Desc 7',now(),NULL,now()),
(8,8,'Colección 8','Desc 8',now(),NULL,now()),
(9,9,'Colección 9','Desc 9',now(),NULL,now()),
(10,10,'Colección 10','Desc 10',now(),NULL,now()),
(11,11,'Colección 11','Desc 11',now(),NULL,now()),
(12,12,'Colección 12','Desc 12',now(),NULL,now()),
(13,13,'Colección 13','Desc 13',now(),NULL,now()),
(14,14,'Colección 14','Desc 14',now(),NULL,now()),
(15,15,'Colección 15','Desc 15',now(),NULL,now());

-- ARTICLES
INSERT INTO public.articles (id,nombre,tipo,kcal,proteina_g,precio,created_at,descripcion,imagen_url,activo) VALUES
(1,'Manzana','alimento',95,0.3,0.5,now(),'Fruta',NULL,true),
(2,'Banana','alimento',110,1.2,0.4,now(),'Fruta',NULL,true),
(3,'Agua','bebida',0,0,0.3,now(),'Botella',NULL,true),
(4,'Café','bebida',5,0.2,1,now(),'Café negro',NULL,true),
(5,'Pollo','alimento',220,40,3.5,now(),'Pechuga',NULL,true),
(6,'Arroz','alimento',180,3.5,0.8,now(),'Arroz blanco',NULL,true),
(7,'Pasta','alimento',210,7,1.2,now(),'Pasta integral',NULL,true),
(8,'Jugo','bebida',120,2,1.5,now(),'Jugo naranja',NULL,true),
(9,'Yogur','alimento',140,6,1,now(),'Yogur natural',NULL,true),
(10,'Té verde','bebida',2,0,1.1,now(),'Té',NULL,true),
(11,'Pan','alimento',90,4,0.6,now(),'Pan integral',NULL,true),
(12,'Galletas','alimento',160,3,1.2,now(),'Avena',NULL,true),
(13,'Leche','bebida',80,8,1.3,now(),'Leche descremada',NULL,true),
(14,'Queso','alimento',85,6,1.5,now(),'Mozzarella',NULL,true),
(15,'Batido','bebida',250,25,3,now(),'Proteína',NULL,true);

-- COLLECTION ITEMS
INSERT INTO public.collection_items (id,collection_id,article_id,tipo,cantidad,notas) VALUES
(1,1,1,'alimento',1,'Item'),
(2,2,2,'alimento',1,'Item'),
(3,3,3,'bebida',1,'Item'),
(4,4,4,'bebida',1,'Item'),
(5,5,5,'alimento',1,'Item'),
(6,6,6,'alimento',1,'Item'),
(7,7,7,'alimento',1,'Item'),
(8,8,8,'bebida',1,'Item'),
(9,9,9,'alimento',1,'Item'),
(10,10,10,'bebida',1,'Item'),
(11,11,11,'alimento',1,'Item'),
(12,12,12,'alimento',1,'Item'),
(13,13,13,'bebida',1,'Item'),
(14,14,14,'alimento',1,'Item'),
(15,15,15,'bebida',1,'Item');

-- CHAT SESSIONS
INSERT INTO public.chat_sessions (id,user_id,titulo,created_at,updated_at) VALUES
(1,1,'Sesión 1',now(),now()),
(2,2,'Sesión 2',now(),now()),
(3,3,'Sesión 3',now(),now()),
(4,4,'Sesión 4',now(),now()),
(5,5,'Sesión 5',now(),now()),
(6,6,'Sesión 6',now(),now()),
(7,7,'Sesión 7',now(),now()),
(8,8,'Sesión 8',now(),now()),
(9,9,'Sesión 9',now(),now()),
(10,10,'Sesión 10',now(),now()),
(11,11,'Sesión 11',now(),now()),
(12,12,'Sesión 12',now(),now()),
(13,13,'Sesión 13',now(),now()),
(14,14,'Sesión 14',now(),now()),
(15,15,'Sesión 15',now(),now());

-- CHAT MESSAGES
INSERT INTO public.chat_messages (id,session_id,role,content,created_at) VALUES
(1,1,'user','Hola',now()),
(2,2,'assistant','¿En qué puedo ayudarte?',now()),
(3,3,'user','Necesito info',now()),
(4,4,'assistant','Claro',now()),
(5,5,'system','Sistema',now()),
(6,6,'user','Hola',now()),
(7,7,'assistant','Aquí estoy',now()),
(8,8,'user','Consulta',now()),
(9,9,'assistant','Perfecto',now()),
(10,10,'system','Inicio',now()),
(11,11,'user','Probando',now()),
(12,12,'assistant','Recibido',now()),
(13,13,'user','Mensaje',now()),
(14,14,'assistant','Respuesta',now()),
(15,15,'system','Fin',now());

-- AI RECOMMENDATIONS
INSERT INTO public.ai_recommendations (id,user_id,session_id,peso_kg,kcal_articulos,proteina_articulos_g,recomendacion,created_at) VALUES
(1,1,1,75.5,500,40,'Recomendación 1',now()),
(2,2,2,62.3,450,35,'Recomendación 2',now()),
(3,3,3,80.1,600,50,'Recomendación 3',now()),
(4,4,4,55,300,20,'Recomendación 4',now()),
(5,5,5,90,700,60,'Recomendación 5',now()),
(6,6,6,48,250,15,'Recomendación 6',now()),
(7,7,7,70,400,30,'Recomendación 7',now()),
(8,8,8,65,350,25,'Recomendación 8',now()),
(9,9,9,85,650,55,'Recomendación 9',now()),
(10,10,10,52,280,18,'Recomendación 10',now()),
(11,11,11,78,500,40,'Recomendación 11',now()),
(12,12,12,60,320,22,'Recomendación 12',now()),
(13,13,13,82,580,48,'Recomendación 13',now()),
(14,14,14,58,290,19,'Recomendación 14',now()),
(15,15,15,92,720,65,'Recomendación 15',now());  