import os
from contextlib import asynccontextmanager
from decimal import Decimal
from typing import AsyncIterator, Literal

import asyncpg
from dotenv import load_dotenv
from fastapi import FastAPI, HTTPException, Query
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel


BACKEND_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
load_dotenv(os.path.join(BACKEND_DIR, ".env", "url_bd"))


class Article(BaseModel):
    id: int
    name: str
    type: Literal["alimento", "bebida"]
    description: str | None = None
    kcal: float
    protein: float
    carbs: float = 0
    fat: float = 0
    price: float
    image: str | None = None


def database_url() -> str:
    url = os.getenv("DATABASE_URL")
    if not url:
        raise RuntimeError("DATABASE_URL no esta definida")
    if url.startswith("postgres://"):
        return url.replace("postgres://", "postgresql://", 1)
    return url


async def create_pool() -> asyncpg.Pool:
    return await asyncpg.create_pool(database_url(), min_size=1, max_size=10)


@asynccontextmanager
async def lifespan(app: FastAPI) -> AsyncIterator[None]:
    app.state.db_pool = await create_pool()
    yield
    await app.state.db_pool.close()


app = FastAPI(title="NutriApp Articles API", version="1.0.0", lifespan=lifespan)

app.add_middleware(
    CORSMiddleware,
    allow_origins=[
        "http://localhost:5173",
        "http://127.0.0.1:5173",
    ],
    allow_credentials=True,
    allow_methods=["GET"],
    allow_headers=["*"],
)


def decimal_to_float(value: Decimal | int | float | None) -> float:
    return float(value or 0)


def map_article(row: asyncpg.Record) -> Article:
    return Article(
        id=row["id"],
        name=row["nombre"],
        type=row["tipo"],
        description=row["descripcion"],
        kcal=decimal_to_float(row["kcal"]),
        protein=decimal_to_float(row["proteina_g"]),
        carbs=decimal_to_float(row["carbohidratos_g"]),
        fat=decimal_to_float(row["grasas_g"]),
        price=decimal_to_float(row["precio"]),
        image=row["imagen_url"],
    )


@app.get("/api/health")
async def health():
    try:
        await app.state.db_pool.fetchval("SELECT 1")
        return {"status": "ok", "database": "connected"}
    except Exception as exc:
        raise HTTPException(status_code=503, detail="Base de datos no disponible") from exc


@app.get("/api/articles", response_model=list[Article])
async def list_articles(
    tipo: Literal["alimento", "bebida"] | None = None,
    search: str | None = Query(default=None, min_length=1, max_length=100),
    limit: int = Query(default=100, ge=1, le=100),
    offset: int = Query(default=0, ge=0),
):
    conditions = ["activo = true"]
    parameters: list[object] = []

    if tipo:
        parameters.append(tipo)
        conditions.append(f"tipo = ${len(parameters)}")

    if search:
        parameters.append(f"%{search.strip()}%")
        conditions.append(f"nombre ILIKE ${len(parameters)}")

    parameters.extend([limit, offset])
    limit_placeholder = len(parameters) - 1
    offset_placeholder = len(parameters)

    query = f"""
        SELECT id, nombre, tipo, descripcion, kcal, proteina_g,
               carbohidratos_g, grasas_g, precio, imagen_url
        FROM articles
        WHERE {' AND '.join(conditions)}
        ORDER BY id
        LIMIT ${limit_placeholder} OFFSET ${offset_placeholder}
    """
    rows = await app.state.db_pool.fetch(query, *parameters)
    return [map_article(row) for row in rows]


@app.get("/api/articles/{article_id}", response_model=Article)
async def get_article(article_id: int):
    row = await app.state.db_pool.fetchrow(
        """
        SELECT id, nombre, tipo, descripcion, kcal, proteina_g,
               carbohidratos_g, grasas_g, precio, imagen_url
        FROM articles
        WHERE id = $1 AND activo = true
        """,
        article_id,
    )
    if not row:
        raise HTTPException(status_code=404, detail="Articulo no encontrado")
    return map_article(row)
