
https://github.com/user-attachments/assets/3d6afbb4-3e0b-47fe-ba28-a94857fa5e08

https://github.com/user-attachments/assets/62e09d93-fff4-4641-b143-3eebed986cef

App articulo_proteinicos_agentes IA

En un app tienda Digital de articulos alimentarios y bebidas proteinicas la personas pueden iniciar sesion y pueden ver una galeria de articulos selecionar  articulo  el alimento + bebida y  agregarla al chat de IA para que le recomienda el consumo de calorias y proteina dependiendo el peso de la persona y la caloria o proteina q contiene dicho articulo que esta consultado al modelo IA por ejemplo para un control de fitnes los articulos agregados pueden ser guardados en un colección de usuario que contendra nombre y descripcion el chat de dara la opcion que si lo quere agregar a la coleccion la idea es que el chat pueda ser de guia para la nutricion. Usaré lenguajes de programación como Golang + Gin + FastAPI + React.js; usaremos PostgreSQL para guardar los datos locales y Ollama como modelo de IA. Por último, mejoras: crear un carro de compras en la colección pero es una mejora para finalizar el app 


https://github.com/user-attachments/assets/98d00f23-8c00-4115-81e0-3ce0fab50512



1. Arquitectura de Componentes (tu stack)
   
 <img width="8243" height="1516" alt="1  Arquitectura de Componentes (tu stack)" src="https://github.com/user-attachments/assets/36506fda-2ca1-4c53-b469-b18625ee9573" />


 3. Flujo Principal de Usuario
    
    <img width="2412" height="10646" alt="2  Flujo Principal de Usuario" src="https://github.com/user-attachments/assets/5d22c32c-6cff-4b3b-af13-21f73fbdce8a" />

4. Subflujo del Agente (detalle del chat)

   <img width="1933" height="4870" alt="3  Subflujo del Agente (detalle del chat)" src="https://github.com/user-attachments/assets/110f3888-57e7-48d4-8b5a-3dd4fa37d414" />

4. Mejora Futura Carrito de Compras sobre la Colección

    <img width="5714" height="523" alt="4  Mejora Futura Carrito de Compras sobre la Colección" src="https://github.com/user-attachments/assets/2c54b411-c507-4d10-9eb2-164805725ac3" />

5. Modelo de Datos Sugerido (SQLite3)

<img width="2644" height="3832" alt="mermaid-diagram" src="https://github.com/user-attachments/assets/6bcb6099-70d8-4ab4-9edc-e826fabddd78" />


6. Versión en Texto Plano (fallback)
   
 [Versión en Texto Plano (fallback).txt]

<img width="724" height="622" alt="Versión en Texto Plano (fallback) 1" src="https://github.com/user-attachments/assets/1b079341-d80d-4ade-8990-d30ee5917221" />

<img width="913" height="630" alt="Versión en Texto Plano (fallback) 2" src="https://github.com/user-attachments/assets/46bd1842-0ab4-4ae0-af0c-eac539c7db6d" />

------------------------------------------------------DIA 1--------------------------------------------

CREACION DE FRONTED 

https://github.com/user-attachments/assets/ec61123e-206c-4880-9922-d121d4f7dfc0


SERVER BACKEND PRELIMINAR

https://github.com/user-attachments/assets/73fd9e1d-339a-4782-b625-b2b6417f91b3

TEST SERVER BACKEND

https://github.com/user-attachments/assets/d2e4a2ef-03c5-4af2-b310-60f1a3f56a01


-----------------------------------------------DIA 2 ------------------------------------------------------

CREACION DE DB  + script de inicialización VERSION 1

https://github.com/user-attachments/assets/8a058381-83f0-4858-bdca-b9dee9dc913a


CONEXION Y TEST BD +SERVER 

https://github.com/user-attachments/assets/46666e2b-39ac-42e0-995b-a0c89c4c2b8c


https://github.com/user-attachments/assets/ffb5838d-e465-4af7-af65-59db5cde9016


---------------------------------------------------DIA 3--------------------------------------------------------



IMPORTANDO BOOSTRAP CREANDO APP Y AGREGANDO DISEÑO

https://github.com/user-attachments/assets/e311b34d-583f-4f4b-bc85-7d46216653b8

TEST SERVER REACT FRONTEND

https://github.com/user-attachments/assets/f4defadf-e2d7-4799-a4f3-c10dd565f002


CREANDO ProductCard Y AGREGANDO ESTILOS 

https://github.com/user-attachments/assets/9b846458-b1cc-499f-ae70-b45677239133

CREANDO ProductGallery  Y AGREGANDO ESTILOS 

https://github.com/user-attachments/assets/259e4e0b-92ca-4d92-b77f-e8a58de1023f

CREANDO HOME Y DATOS DE PRUEBA + AGREGANDO ESTILOS

https://github.com/user-attachments/assets/3d96ee1d-bf0c-4d63-89aa-4acb20db5694

TEST ProductCard + ProductGallery + DATOS 

https://github.com/user-attachments/assets/b5752ead-3699-4772-928e-559e7b917d18

/*Este script es para ejecutar después del script de inicialización VERSION 1. 
Utilizo ALTER TABLE para agregar los campos que faltan.*/

https://github.com/user-attachments/assets/ebd86d31-52a0-4b6e-824d-fd98be9df8c6


   /*Este script es para ejecutar después deL script de UPDATE 2 . 
   Utilizo ALTER TABLE para agregar los campos que faltan.*/
-- ============================================================
/* 7. AI_RECOMMENDATIONS: historial nutricional de IA La idea es guardar información como:
- Usuario que realizó la consulta.
- Sesión de chat asociada.
- Peso utilizado para el cálculo.
- Calorías y proteínas de los artículos consultados.
- Recomendación generada por Ollama.
- Fecha de la consulta.*/
-- ============================================================
  
https://github.com/user-attachments/assets/0276c22a-1da0-4a30-8218-dd5a3d0d2901
      
----------------------------------------DIA 4----------------------------------------------------


CREACION DE MODELO DE DETALLE DEL PRODUCTO

https://github.com/user-attachments/assets/8f5f3739-b9bc-498e-a669-86f2a6100b0d

MODIFICACION DE LOS DATOS DE PRUEBA Y AGREGANDO MODEL A HOME PAGINA PRINCIPAL 

https://github.com/user-attachments/assets/69a4b8c2-48bc-4110-bd37-2c629cd33010

AGREGANDO CAMPOS DE ARTICULOS UPDATE 4 

https://github.com/user-attachments/assets/b842ac78-63c2-4f38-bb55-a1d29c17cfc5

----------------------------DIA 5 -------------------------------------------------------------------



 ## 1.Arquitectura  2. Crear el entorno virtua

 
https://github.com/user-attachments/assets/9277a65a-305c-4d13-870f-ef0017b64680

## 3.Instalar FastAPI y sus dependencias

https://github.com/user-attachments/assets/43c79ca0-ed5f-41f6-8106-f490f7880c53

## 4. Archivo de API


https://github.com/user-attachments/assets/bf1ca152-947f-417c-a702-f5379bf81a04

## 4. Archivo de API 2 PARTE 

https://github.com/user-attachments/assets/7228d38f-d052-46f0-b26f-a1fb9f4df09d

## 5. Consulta a PostgreSQL

https://github.com/user-attachments/assets/a1f9774b-fc35-4ae3-abb7-85248b371c2c

## 6. Ejecutar FastAPI


https://github.com/user-attachments/assets/82441c15-9c9a-4532-a929-ea81f7e706fa


## 7. Conectar React


https://github.com/user-attachments/assets/e12dbb8e-7517-4fd5-a8bb-ca42c0c18198

## 7. Conectar React 2

https://github.com/user-attachments/assets/e3f5ca5c-d2e3-4fb0-97ae-baa79400371f

## 8. Configurar el proxy de Vite         

https://github.com/user-attachments/assets/d83e45d4-8dea-4352-9e30-a20d8e4a29e0

## 10. Imagenes y valores faltantes

https://github.com/user-attachments/assets/41df33c0-d364-459e-9291-dbddb8ae1f91


## 10. Imagenes y valores faltantes parte 2


https://github.com/user-attachments/assets/a8a4a4e5-15f2-458d-b40c-75195b5a8d17


## 11. Verificacion rapida


https://github.com/user-attachments/assets/4039dd94-24cc-4290-9186-a1312f8dee55

## 11. Verificación rápida parte 2 


https://github.com/user-attachments/assets/f5faf081-81c3-4ce8-8da0-b8c08b6ce831


## 11. Verificacion rapida parte 3


https://github.com/user-attachments/assets/f89b3204-9073-4136-a89d-198cc1b683a1


SQL INYECCION DE DATOS TEST BACKEND+ API+ FRONTEND


https://github.com/user-attachments/assets/24c5effb-d07e-4762-96fc-d255c9b84034


## inyeccion datos artificiles  para test de consulta de articulos  blackend +api+ frontend

[datos-artificiles-db-test-api.sql](https://github.com/user-attachments/files/36348906/datos-artificiles-db-test-api.sql)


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




























































































