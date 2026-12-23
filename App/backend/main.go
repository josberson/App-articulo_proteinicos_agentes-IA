package main

import (
	"context"
	"log"
	"time"

	"articulo_proteinicos/conexion_db"

	"github.com/joho/godotenv"
)

func main() {
	// 1) Cargar la configuración local de la base de datos.
	if err := godotenv.Load(".env/url_bd"); err != nil {
		log.Printf("aviso: no se cargó .env (%v). Usando variables del sistema.", err)
	}

	// 2) Contexto raíz con timeout global para el arranque
	ctx, cancel := context.WithTimeout(context.Background(), 10*time.Second)
	defer cancel()

	// 3) Crear pool
	pool, err := conexion_db.NewPool(ctx, conexion_db.DefaultConfig())
	if err != nil {
		log.Fatalf("❌ error conectando a la DB: %v", err)
	}
	defer pool.Close()

	log.Printf("✅ conectado a PostgreSQL — pool: %s", conexion_db.Info(pool))

	// 4) Prueba real: leer usuarios sin consultar sus hashes de contraseña.
	rows, err := pool.Query(ctx, `
		SELECT id, email
		FROM users
		ORDER BY id
		LIMIT 5
	`)
	if err != nil {
		log.Fatalf("❌ error consultando users: %v", err)
	}
	defer rows.Close()

	log.Println("👤 consulta a users correcta:")
	totalUsers := 0
	for rows.Next() {
		var id int64
		var email string
		if err := rows.Scan(&id, &email); err != nil {
			log.Fatalf("❌ error leyendo un usuario: %v", err)
		}
		log.Printf("   id=%d email=%s", id, email)
		totalUsers++
	}
	if err := rows.Err(); err != nil {
		log.Fatalf("❌ error iterando usuarios: %v", err)
	}
	if totalUsers == 0 {
		log.Println("   la tabla users no contiene filas")
	}

	log.Println("🎉 conexión DB verificada extremo a extremo")
}
