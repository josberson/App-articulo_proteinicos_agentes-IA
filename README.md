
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


<img width="427" height="271" alt="image" src="https://github.com/user-attachments/assets/0ae16c13-87f0-47d1-9e01-8d486a6f650c" />


## Paginación 8 productos por página

ProductGallery.jsx. Muestra 8 productos por página y usa botones nativos con clases de Bootstrap.

parte 1 paginación 

https://github.com/user-attachments/assets/22437173-a1ff-4057-940a-26bdf6b7964e

parte 2 paginación 

https://github.com/user-attachments/assets/1feaab64-34bd-4480-b967-0a7973ea23e6



































































































