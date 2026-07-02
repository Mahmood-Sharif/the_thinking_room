package posts

import (
	"encoding/json"
	"errors"
	"log"
	"net/http"

	"github.com/go-chi/chi/v5"
)

type Handler struct {
	repo *Repository
}

func NewHandler(repo *Repository) *Handler {
	return &Handler{repo: repo}
}

func (h *Handler) List(w http.ResponseWriter, r *http.Request) {
	results, err := h.repo.All(r.Context())
	if err != nil {
		log.Printf("posts: database query failed, using fallback posts: %v", err)
		writeJSON(w, http.StatusOK, FallbackPosts())
		return
	}

	writeJSON(w, http.StatusOK, results)
}

func (h *Handler) GetBySlug(w http.ResponseWriter, r *http.Request) {
	slug := chi.URLParam(r, "slug")

	post, err := h.repo.BySlug(r.Context(), slug)
	if errors.Is(err, ErrNotFound) {
		writeJSON(w, http.StatusNotFound, map[string]string{"error": "post not found"})
		return
	}
	if err != nil {
		log.Printf("posts: database query failed for slug %q, using fallback posts: %v", slug, err)
		if fallback, ok := FallbackPostBySlug(slug); ok {
			writeJSON(w, http.StatusOK, fallback)
			return
		}
		writeJSON(w, http.StatusNotFound, map[string]string{"error": "post not found"})
		return
	}

	writeJSON(w, http.StatusOK, post)
}

func writeJSON(w http.ResponseWriter, status int, data any) {
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(status)

	if err := json.NewEncoder(w).Encode(data); err != nil {
		log.Printf("write json response: %v", err)
	}
}
