# Conexion completa: FastAPI + PostgreSQL + React

Esta fase reemplaza los datos ficticios de `Home.jsx` por los artículos reales almacenados en PostgreSQL.

## 1. Arquitectura

```text
React/Vite
    |
    | HTTP: GET /api/articles
    v
FastAPI (puerto 8000)
    |
    | asyncpg
    v
PostgreSQL
```

FastAPI usa la variable `DATABASE_URL` del archivo:

```text
App/backend/.env/.env
```

## 2. Crear el entorno virtual

Desde la carpeta `App/backend`, ejecutar en PowerShell:

```powershell
cd "C:\Users\jhoan\Desktop\Ap articulo_agentes IA\Ap articulo_proteinicos_agentes IA\App\backend"
python -m venv .venv
```

Si ya existe el entorno virtual creado por VS Code o Pylance, este paso no hace falta repetirlo.

## 3. Instalar FastAPI y sus dependencias

Activar el entorno virtual:

```powershell
.\.venv\Scripts\Activate.ps1
```

Instalar las dependencias declaradas en `requirements.txt`:

```powershell
pip install -r requirements.txt
```

Las dependencias principales son:

- `fastapi`: crea la API REST y valida las respuestas.
- `uvicorn`: ejecuta el servidor FastAPI.
- `asyncpg`: consulta PostgreSQL de forma asincrona.
- `python-dotenv`: carga `DATABASE_URL` desde el archivo `.env`.

También pueden instalarse manualmente:

```powershell
pip install "fastapi>=0.115,<1" "uvicorn[standard]>=0.34,<1" "asyncpg>=0.30,<1" "python-dotenv>=1.0,<2"
```

## 4. Archivo de API

La API se implementa en `api/main.py`.

Sus endpoints son:

| Metodo | Ruta | Funcion |
|---|---|---|
| `GET` | `/api/health` | Comprueba la API y PostgreSQL |
| `GET` | `/api/articles` | Obtiene artículos activos |
| `GET` | `/api/articles/{id}` | Obtiene un artículo por ID |
| `GET` | `/api/articles?tipo=alimento` | Filtra por tipo |
| `GET` | `/api/articles?search=pollo` | Busca por nombre |

Ejemplo directo en el navegador:

```text
  http://127.0.0.1:8000/api/articles
```

Documentacion interactiva:

```text
http://127.0.0.1:8000/docs
```

## 5. Consulta a PostgreSQL

FastAPI carga el archivo `.env/.env` y obtiene `DATABASE_URL`.

Ejemplo de valor usado:

```text
postgres://postgres:@localhost:5432/nutriapp?sslmode=disable
```

La API ejecuta una consulta sobre la tabla `articles` y devuelve solo registros con `activo = true`.

Los nombres de PostgreSQL se transforman al formato usado por React:

| Base de datos | React |
|---|---|
| `nombre` | `name` |
| `tipo` | `type` |
| `descripcion` | `description` |
| `kcal` | `kcal` |
| `proteina_g` | `protein` |
| `carbohidratos_g` | `carbs` |
| `grasas_g` | `fat` |
| `precio` | `price` |
| `imagen_url` | `image` |

## 6. Ejecutar FastAPI

Comando completo:

```powershell
cd "C:\Users\jhoan\Desktop\Ap articulo_agentes IA\Ap articulo_proteinicos_agentes IA\App\backend"
& ".\.venv\Scripts\python.exe" -m uvicorn api.main:app --reload --port 8000
```

Forma simplificada después de activar el entorno:

```powershell
.\.venv\Scripts\Activate.ps1
uvicorn api.main:app --reload --port 8000
```

El servidor queda disponible en:

```text
http://127.0.0.1:8000
```

## 7. Conectar React

El componente `Home.jsx` ya no usa datos ficticios. Al cargar la pagina ejecuta:

```javascript
fetch("/api/articles")
```

Después guarda la respuesta en el estado `products` y se la envia a `ProductGallery`.

Estados incluidos en `Home.jsx`:

- `loadingProducts`: muestra que se están cargando los datos.
- `productsError`: muestra un mensaje si la API falla.
- `products`: contiene los artículos reales recibidos.

## 8. Configurar el proxy de Vite

En `vite.config.js` se agregó:

```javascript
server: {
  proxy: {
    "/api": "http://127.0.0.1:8000",
  },
},
```

De esta forma, el navegador no necesita consultar directamente `8000`. React usa `/api/articles` y Vite reenvía la solicitud a FastAPI.

## 9. Ejecutar React

En otra terminal:

```powershell
cd "C:\Users\jhoan\Desktop\Ap articulo_agentes IA\Ap articulo_proteinicos_agentes IA\App\frontend\artuculo_proteinico"
npm install
npm run dev
```

Abrir la direccion que muestre Vite, normalmente:

```text
http://localhost:5173
```

  ## 10. Imagenes y valores faltantes

`ProductCard.jsx` y `ProductDetailModal.jsx` manejan:

- `product.image === null`: usan una imagen local de reemplazo.
- URL de imagen rota: reemplazan la imagen mediante `onError`.
- `product.price` como texto: lo convierten con `Number()` antes de usar `toFixed`.

Esto evita errores en la interfaz cuando la base de datos todavía no tiene `imagen_url`.

## 11. Verificacion rapida

Comprobar FastAPI:

```powershell
Invoke-RestMethod "http://127.0.0.1:8000/api/health"
Invoke-RestMethod "http://127.0.0.1:8000/api/articles"
```

Una respuesta valida debe indicar:

```text
status   : ok
database : connected
```

## 12. Compilacion del frontend

Para comprobar que React compila correctamente:

```powershell
npm run build

```
## 13. ejecucion del frontend 
Push-Location 'C:\Users\jhoan\Desktop\App-articulo_proteinicos_agentes-IA\App\frontend\artuculo_proteinico'; npm run dev -- --host 127.0.0.1


## 14. ejecucion del servidor api backend
Push-Location 'C:\Users\jhoan\Desktop\App-articulo_proteinicos_agentes-IA\App\backend'; .\.venv\Scripts\python.exe -m uvicorn api.main:app --host 127.0.0.1 --port 8000