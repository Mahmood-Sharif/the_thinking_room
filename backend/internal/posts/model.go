package posts

import "time"

type Post struct {
	ID              int64    `json:"id"`
	Title           string   `json:"title"`
	Slug            string   `json:"slug"`
	Subtitle        string   `json:"subtitle"`
	Excerpt         string   `json:"excerpt"`
	Category        string   `json:"category"`
	Mood            string   `json:"mood"`
	Stage           string   `json:"stage"`
	ReadTimeMinutes int      `json:"readTimeMinutes"`
	PublishedAt     string   `json:"publishedAt"`
	Content         string   `json:"content"`
	Takeaway        string   `json:"takeaway"`
	Tags            []string `json:"tags"`
	Featured        bool     `json:"featured"`
}

var fallbackPosts = []Post{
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
		Takeaway:        "Early demand is useful, but trust is the real metric. The next version of the product message has to make belief easier, not just attention louder.",
		Tags:            []string{"Trust", "Marketing", "Jareb"},
		Featured:        true,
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
		Takeaway:        "A product pitch should reduce translation work. If the customer has to decode the value, the message is still founder-centered.",
		Tags:            []string{"Positioning", "Product", "Customers"},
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
		Takeaway:        "Attention starts the conversation, but trust carries the customer across the threshold. Optimize for the second moment.",
		Tags:            []string{"Founder Mindset", "Sales", "Trust"},
	},
}

func FallbackPosts() []Post {
	return append([]Post(nil), fallbackPosts...)
}

func FallbackPostBySlug(slug string) (Post, bool) {
	for _, post := range fallbackPosts {
		if post.Slug == slug {
			return post, true
		}
	}

	return Post{}, false
}
