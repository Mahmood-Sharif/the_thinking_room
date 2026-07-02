package posts

import (
	"context"
	"errors"
	"time"

	"github.com/jackc/pgx/v5"
	"github.com/jackc/pgx/v5/pgxpool"
)

var (
	ErrNoDatabase = errors.New("database connection is not available")
	ErrNotFound   = errors.New("post not found")
)

type Repository struct {
	pool        *pgxpool.Pool
	hasTakeaway bool
}

func NewRepository(ctx context.Context, pool *pgxpool.Pool) *Repository {
	repo := &Repository{pool: pool}
	if pool != nil {
		repo.hasTakeaway = repo.columnExists(ctx, "posts", "takeaway")
	}

	return repo
}

func (r *Repository) All(ctx context.Context) ([]Post, error) {
	if r.pool == nil {
		return nil, ErrNoDatabase
	}

	rows, err := r.pool.Query(ctx, r.postsQuery()+" ORDER BY p.published_at DESC")
	if err != nil {
		return nil, err
	}
	defer rows.Close()

	var results []Post
	for rows.Next() {
		post, err := scanPost(rows)
		if err != nil {
			return nil, err
		}
		results = append(results, post)
	}

	if err := rows.Err(); err != nil {
		return nil, err
	}

	return results, nil
}

func (r *Repository) BySlug(ctx context.Context, slug string) (Post, error) {
	if r.pool == nil {
		return Post{}, ErrNoDatabase
	}

	row := r.pool.QueryRow(ctx, r.postsQuery()+" AND p.slug = $1", slug)
	post, err := scanPost(row)
	if errors.Is(err, pgx.ErrNoRows) {
		return Post{}, ErrNotFound
	}
	if err != nil {
		return Post{}, err
	}

	return post, nil
}

func (r *Repository) Ping(ctx context.Context) error {
	if r.pool == nil {
		return ErrNoDatabase
	}

	return r.pool.Ping(ctx)
}

func (r *Repository) postsQuery() string {
	takeawayExpr := "''::text"
	if r.hasTakeaway {
		takeawayExpr = "COALESCE(p.takeaway, '')"
	}

	return `
SELECT
  (('x' || substr(md5(p.id::text), 1, 15))::bit(60)::bigint) AS id,
  p.title,
  p.slug,
  COALESCE(p.subtitle, '') AS subtitle,
  COALESCE(p.excerpt, '') AS excerpt,
  COALESCE(c.name, 'Uncategorized') AS category,
  COALESCE(p.mood, '') AS mood,
  COALESCE(p.stage, '') AS stage,
  COALESCE(p.read_time_minutes, 0) AS read_time_minutes,
  p.published_at,
  COALESCE(p.content, '') AS content,
  ` + takeawayExpr + ` AS takeaway,
  COALESCE(tag_data.tags, ARRAY[]::text[]) AS tags,
  COALESCE(p.is_featured, false) AS featured
FROM posts p
LEFT JOIN categories c ON c.id = p.category_id
LEFT JOIN LATERAL (
  SELECT COALESCE(array_agg(t.name ORDER BY t.name), ARRAY[]::text[]) AS tags
  FROM post_tags pt
  JOIN tags t ON t.id = pt.tag_id
  WHERE pt.post_id = p.id
) tag_data ON true
WHERE p.status = 'published'`
}

func (r *Repository) columnExists(ctx context.Context, tableName, columnName string) bool {
	var exists bool
	err := r.pool.QueryRow(ctx, `
SELECT EXISTS (
  SELECT 1
  FROM information_schema.columns
  WHERE table_schema = ANY (current_schemas(false))
    AND table_name = $1
    AND column_name = $2
)`, tableName, columnName).Scan(&exists)

	return err == nil && exists
}

type postScanner interface {
	Scan(dest ...any) error
}

func scanPost(row postScanner) (Post, error) {
	var post Post
	var publishedAt time.Time

	err := row.Scan(
		&post.ID,
		&post.Title,
		&post.Slug,
		&post.Subtitle,
		&post.Excerpt,
		&post.Category,
		&post.Mood,
		&post.Stage,
		&post.ReadTimeMinutes,
		&publishedAt,
		&post.Content,
		&post.Takeaway,
		&post.Tags,
		&post.Featured,
	)
	if err != nil {
		return Post{}, err
	}

	post.PublishedAt = publishedAt.Format(time.RFC3339)
	if post.Tags == nil {
		post.Tags = []string{}
	}

	return post, nil
}
