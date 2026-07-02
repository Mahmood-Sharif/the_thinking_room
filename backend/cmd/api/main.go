package main

import (
	"context"
	"encoding/json"
	"errors"
	"log"
	"net/http"

	"the-thinking-room-api/internal/config"
	database "the-thinking-room-api/internal/db"
	"the-thinking-room-api/internal/posts"

	"github.com/go-chi/chi/v5"
	"github.com/go-chi/cors"
)

func main() {
	cfg := config.Load()

	ctx := context.Background()
	pool, err := database.Connect(ctx, cfg.DatabaseURL)
	if errors.Is(err, database.ErrMissingDatabaseURL) {
		log.Println("DATABASE_URL is missing; API will use clearly logged fallback posts")
	} else if err != nil {
		log.Printf("database connection failed; API will use clearly logged fallback posts: %v", err)
	}
	if pool != nil {
		defer pool.Close()
		log.Println("Database connection ready")
	}

	postRepo := posts.NewRepository(ctx, pool)
	postHandler := posts.NewHandler(postRepo)

	r := chi.NewRouter()
	r.Use(cors.Handler(cors.Options{
		AllowedOrigins: []string{
			"http://localhost:3000",
			"http://localhost:5173",
			"http://localhost:8080",
			"http://localhost:8081",
			"http://127.0.0.1:3000",
			"http://127.0.0.1:5173",
			"http://127.0.0.1:8080",
			"http://127.0.0.1:8081",
		},
		AllowedMethods: []string{"GET", "OPTIONS"},
		AllowedHeaders: []string{"Accept", "Content-Type"},
		MaxAge:         300,
	}))

	r.Get("/health", func(w http.ResponseWriter, r *http.Request) {
		writeJSON(w, http.StatusOK, map[string]string{"status": "ok"})
	})

	r.Get("/health/db", func(w http.ResponseWriter, r *http.Request) {
		if err := postRepo.Ping(r.Context()); err != nil {
			writeJSON(w, http.StatusServiceUnavailable, map[string]string{
				"status": "unavailable",
				"error":  "database connection is not available",
			})
			return
		}

		writeJSON(w, http.StatusOK, map[string]string{"status": "ok"})
	})

	r.Get("/api/posts", postHandler.List)
	r.Get("/api/posts/{slug}", postHandler.GetBySlug)

	log.Println("API running on http://localhost:" + cfg.Port)
	log.Fatal(http.ListenAndServe(":"+cfg.Port, r))
}

func writeJSON(w http.ResponseWriter, status int, data any) {
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(status)

	if err := json.NewEncoder(w).Encode(data); err != nil {
		log.Printf("write json response: %v", err)
	}
}
