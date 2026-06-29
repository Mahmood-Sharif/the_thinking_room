package main

import (
	"encoding/json"
	"log"
	"net/http"
	"os"
	"time"

	"github.com/go-chi/chi/v5"
	"github.com/go-chi/cors"
	"github.com/joho/godotenv"
)

type Post struct {
	ID              int    `json:"id"`
	Title           string `json:"title"`
	Slug            string `json:"slug"`
	Subtitle        string `json:"subtitle"`
	Excerpt         string `json:"excerpt"`
	Category        string `json:"category"`
	Mood            string `json:"mood"`
	Stage           string `json:"stage"`
	ReadTimeMinutes int    `json:"readTimeMinutes"`
	PublishedAt     string `json:"publishedAt"`
	Content         string `json:"content"`
}

func main() {
	_ = godotenv.Load()

	port := os.Getenv("PORT")
	if port == "" {
		port = "8080"
	}

	r := chi.NewRouter()
	r.Use(cors.Handler(cors.Options{
		AllowedOrigins: []string{
			"http://localhost:3000",
			"http://localhost:5173",
			"http://localhost:8081",
			"http://127.0.0.1:3000",
			"http://127.0.0.1:5173",
			"http://127.0.0.1:8081",
		},
		AllowedMethods: []string{"GET", "OPTIONS"},
		AllowedHeaders: []string{"Accept", "Content-Type"},
		MaxAge:         300,
	}))

	r.Get("/health", func(w http.ResponseWriter, r *http.Request) {
		writeJSON(w, http.StatusOK, map[string]string{"status": "ok"})
	})

	r.Get("/api/posts", func(w http.ResponseWriter, r *http.Request) {
		writeJSON(w, http.StatusOK, posts)
	})

	r.Get("/api/posts/{slug}", func(w http.ResponseWriter, r *http.Request) {
		slug := chi.URLParam(r, "slug")
		for _, post := range posts {
			if post.Slug == slug {
				writeJSON(w, http.StatusOK, post)
				return
			}
		}

		writeJSON(w, http.StatusNotFound, map[string]string{"error": "post not found"})
	})

	log.Println("API running on http://localhost:" + port)
	log.Fatal(http.ListenAndServe(":"+port, r))
}

func writeJSON(w http.ResponseWriter, status int, data any) {
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(status)

	if err := json.NewEncoder(w).Encode(data); err != nil {
		log.Printf("write json response: %v", err)
	}
}

var posts = []Post{
	{
		ID:              1,
		Title:           "What 45 Signups Taught Us About Trust",
		Slug:            "what-45-signups-taught-us-about-trust",
		Subtitle:        "Interest is easy to collect. Commitment has a different texture.",
		Excerpt:         "The first 45 signups were not proof that the product was right. They were proof that trust was the real problem to study.",
		Category:        "Marketing Notes",
		Mood:            "Reflective",
		Stage:           "Testing",
		ReadTimeMinutes: 5,
		PublishedAt:     time.Date(2026, time.June, 20, 9, 0, 0, 0, time.UTC).Format(time.RFC3339),
		Content:         "The number felt encouraging, but the lesson was not about volume. It was about the gap between curiosity and belief.\n\nPeople were willing to listen. They were willing to leave their name. But that did not mean they trusted the promise enough to change behavior.\n\nThat changed how I thought about marketing. The product does not only need to be explained. It needs to feel safe, specific, and grounded in a problem the customer already recognizes.\n\nThe next version of the message became less clever and more honest: fewer claims, more evidence, less excitement, more clarity.",
	},
	{
		ID:              2,
		Title:           "We Explained the Product Wrong",
		Slug:            "we-explained-the-product-wrong",
		Subtitle:        "A clearer product usually starts with a more honest sentence.",
		Excerpt:         "The early pitch sounded smart, but it asked customers to do too much translation before they understood the value.",
		Category:        "Product Notes",
		Mood:            "Clear-eyed",
		Stage:           "Learning",
		ReadTimeMinutes: 4,
		PublishedAt:     time.Date(2026, time.June, 12, 9, 0, 0, 0, time.UTC).Format(time.RFC3339),
		Content:         "When a product is young, every feature feels like evidence. It is tempting to explain the whole machine because the whole machine took effort.\n\nCustomers do not buy the machine first. They buy the sentence that helps them recognize their own problem.\n\nOur first sentence carried too much weight and not enough truth. It sounded polished, but it made the listener work too hard.\n\nThe fix was simple and uncomfortable: say the thing plainly, then let the product earn the next question.",
	},
	{
		ID:              3,
		Title:           "The Difference Between Attention and Trust",
		Slug:            "the-difference-between-attention-and-trust",
		Subtitle:        "Attention opens the door. Trust decides whether anyone walks through it.",
		Excerpt:         "A market can notice you without believing you. That difference changes how a founder should write, sell, and build.",
		Category:        "Founder Notes",
		Mood:            "Sharp",
		Stage:           "Building",
		ReadTimeMinutes: 3,
		PublishedAt:     time.Date(2026, time.May, 30, 9, 0, 0, 0, time.UTC).Format(time.RFC3339),
		Content:         "Attention is loud. Trust is quieter. Attention can be bought, borrowed, or sparked by a clever line. Trust has to be earned by making the next step feel reasonable.\n\nThat distinction matters because founders often optimize the wrong signal. More views can make the room feel warmer, but trust is what turns interest into action.\n\nThe work is to make the promise smaller, truer, and easier to verify. That is less glamorous than attention, but it is much closer to the real sale.",
	},
}
