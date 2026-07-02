import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

const apiBaseUrl = 'http://localhost:8081';
const phaseOneSlugs = [
  'what-45-signups-taught-us-about-trust',
  'we-explained-the-product-wrong',
  'the-difference-between-attention-and-trust',
];

class Post {
  const Post({
    required this.id,
    required this.title,
    required this.slug,
    required this.subtitle,
    required this.excerpt,
    required this.category,
    required this.mood,
    required this.stage,
    required this.readTimeMinutes,
    required this.publishedAt,
    required this.content,
    required this.takeaway,
    required this.tags,
    required this.featured,
  });

  final int id;
  final String title;
  final String slug;
  final String subtitle;
  final String excerpt;
  final String category;
  final String mood;
  final String stage;
  final int readTimeMinutes;
  final String publishedAt;
  final String content;
  final String takeaway;
  final List<String> tags;
  final bool featured;

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'] as int,
      title: json['title'] as String,
      slug: json['slug'] as String,
      subtitle: json['subtitle'] as String,
      excerpt: json['excerpt'] as String,
      category: json['category'] as String,
      mood: json['mood'] as String,
      stage: json['stage'] as String,
      readTimeMinutes: json['readTimeMinutes'] as int,
      publishedAt: _formatDate(json['publishedAt'] as String),
      content: json['content'] as String,
      takeaway: json['takeaway'] as String? ?? '',
      tags: [
        for (final tag in json['tags'] as List<dynamic>? ?? const []) tag as String,
      ],
      featured: json['featured'] as bool? ?? false,
    );
  }
}

class Home extends StatelessComponent {
  const Home({super.key});

  @override
  Component build(BuildContext context) => const PostsExperience();
}

class NotesPage extends StatelessComponent {
  const NotesPage({super.key});

  @override
  Component build(BuildContext context) => const PostsExperience();
}

class PostPage extends StatelessComponent {
  const PostPage({super.key});

  @override
  Component build(BuildContext context) => const PostsExperience();
}

@client
class PostsExperience extends StatefulComponent {
  const PostsExperience({super.key});

  @override
  State<PostsExperience> createState() => PostsExperienceState();
}

class PostsExperienceState extends State<PostsExperience> {
  List<Post> posts = const [];
  Post? post;
  String? error;
  bool isLoading = true;

  bool get isArchiveRoute => context.url == '/notes';
  bool get isPostRoute => context.url.startsWith('/notes/') && context.url.length > '/notes/'.length;

  @override
  void initState() {
    super.initState();
    if (kIsWeb) {
      _load();
    }
  }

  Future<void> _load() async {
    try {
      if (isPostRoute) {
        final slug = context.url.split('/').where((part) => part.isNotEmpty).last;
        final loadedPost = await fetchPost(slug);
        final loadedPosts = await fetchPosts();
        setState(() {
          post = loadedPost;
          posts = loadedPosts;
          isLoading = false;
        });
        return;
      }

      final loadedPosts = await fetchPosts();
      setState(() {
        posts = loadedPosts;
        isLoading = false;
      });
    } catch (_) {
      setState(() {
        error = isPostRoute
            ? 'This note could not be loaded from the backend API.'
            : 'Could not reach the writing room API. Make sure the Go backend is running on port 8081.';
        isLoading = false;
      });
    }
  }

  @override
  Component build(BuildContext context) {
    if (isLoading) {
      return LoadingPage(
        message: isPostRoute
            ? 'Loading the note...'
            : isArchiveRoute
                ? 'Loading the note archive...'
                : 'Opening the thinking room...',
      );
    }
    if (error != null) return ErrorPage(message: error!);
    if (isPostRoute) {
      return PostDetail(
        post: post!,
        relatedPosts: posts.where((item) => item.slug != post!.slug).toList(),
      );
    }
    if (isArchiveRoute) return NotesArchive(posts: posts);
    return HomeView(posts: posts);
  }
}

Future<List<Post>> fetchPosts() async {
  final response = await http.get(Uri.parse('$apiBaseUrl/api/posts'));
  if (response.statusCode != 200) {
    throw Exception('The notes could not be loaded.');
  }

  final data = jsonDecode(response.body) as List<dynamic>;
  return [
    for (final item in data) Post.fromJson(item as Map<String, dynamic>),
  ];
}

Future<Post> fetchPost(String slug) async {
  final response = await http.get(Uri.parse('$apiBaseUrl/api/posts/$slug'));
  if (response.statusCode != 200) {
    throw Exception('The note could not be loaded.');
  }

  return Post.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
}

String _formatDate(String value) {
  final date = DateTime.tryParse(value);
  if (date == null) return value;

  const months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  return '${months[date.month - 1]} ${date.day}, ${date.year}';
}

class HomeView extends StatelessComponent {
  const HomeView({required this.posts, super.key});

  final List<Post> posts;

  @override
  Component build(BuildContext context) {
    if (posts.isEmpty) {
      return const EmptyState(
        title: 'No founder notes yet',
        message: 'Once the API returns posts, the homepage will turn them into the public thinking archive.',
      );
    }

    final featured = posts.firstWhere((post) => post.featured, orElse: () => posts.first);
    final latest = posts.where((post) => post.slug != featured.slug).toList();

    return main_([
      section(classes: 'hero band', [
        div(classes: 'hero-copy', [
          p(classes: 'eyebrow', [.text('Founder journal from Bahrain')]),
          h1([.text('The Thinking Room')]),
          p(classes: 'hero-text', [
            .text(
              'A serious public archive for the lessons, mistakes, and market notes behind building Jareb and learning what trust really asks from a founder.',
            ),
          ]),
          div(classes: 'hero-actions', [
            Link(to: '/notes', child: span(classes: 'button primary', [.text('Read the notes')])),
            Link(to: '/notes/${featured.slug}', child: span(classes: 'button secondary', [.text('Start with trust')])),
          ]),
        ]),
        FeaturedNote(post: featured),
      ]),
      section(classes: 'band insight-strip', [
        Stat(label: 'Public notes', value: '${posts.length}'),
        const Stat(label: 'Current focus', value: 'Trust'),
        const Stat(label: 'Builder context', value: 'Bahrain'),
      ]),
      section(classes: 'band latest-section', [
        div(classes: 'section-heading', [
          p(classes: 'eyebrow', [.text('Latest notes')]),
          h2([.text('Signals worth preserving before they get polished away')]),
        ]),
        div(classes: 'notes-grid', [
          for (final post in [featured, ...latest]) PostCard(post: post),
        ]),
      ]),
      TimelinePreview(),
    ]);
  }
}

class NotesArchive extends StatelessComponent {
  const NotesArchive({required this.posts, super.key});

  final List<Post> posts;

  @override
  Component build(BuildContext context) {
    if (posts.isEmpty) {
      return const EmptyState(
        title: 'The archive is still empty',
        message: 'The Go API responded, but it did not return any notes yet.',
      );
    }

    return main_(classes: 'page', [
      PageHeader(
        eyebrow: 'Archive',
        title: 'Founder notes from the workbench',
        text:
            'Raw thoughts, lessons, mistakes, marketing notes, and practical observations from building, selling, and learning in public.',
      ),
      section(classes: 'archive-grid', [
        for (final post in posts) PostCard(post: post),
      ]),
    ]);
  }
}

class PostDetail extends StatelessComponent {
  const PostDetail({required this.post, required this.relatedPosts, super.key});

  final Post post;
  final List<Post> relatedPosts;

  @override
  Component build(BuildContext context) {
    final paragraphs = post.content.split('\n\n');

    return main_(classes: 'article-page', [
      Link(to: '/notes', child: span(classes: 'back-link', [.text('Back to notes')])),
      article(classes: 'article-shell', [
        span(classes: 'badge category-badge', [.text(post.category)]),
        div(classes: 'article-meta', [
          span([.text(post.mood)]),
          span([.text(post.stage)]),
          span([.text('${post.readTimeMinutes} min read')]),
          span([.text(post.publishedAt)]),
        ]),
        h1([.text(post.title)]),
        p(classes: 'subtitle', [.text(post.subtitle)]),
        TagRow(tags: post.tags),
        for (final paragraph in paragraphs) p([.text(paragraph)]),
        section(classes: 'takeaway-box', [
          p(classes: 'eyebrow', [.text('Key takeaway')]),
          h2([.text(post.takeaway)]),
        ]),
      ]),
      if (relatedPosts.isNotEmpty)
        section(classes: 'related-section', [
          div(classes: 'section-heading', [
            p(classes: 'eyebrow', [.text('Related notes')]),
            h2([.text('Keep following the thread')]),
          ]),
          div(classes: 'notes-grid compact', [
            for (final item in relatedPosts) PostCard(post: item),
          ]),
        ]),
    ]);
  }
}

class FeaturedNote extends StatelessComponent {
  const FeaturedNote({required this.post, super.key});

  final Post post;

  @override
  Component build(BuildContext context) {
    return div(classes: 'editorial-panel', [
      div(classes: 'paper', [
        span(classes: 'paper-kicker', [.text('Featured note')]),
        h2([.text(post.title)]),
        p([.text(post.excerpt)]),
        div(classes: 'paper-meta', [
          span([.text(post.category)]),
          span([.text(post.mood)]),
          span([.text('${post.readTimeMinutes} min read')]),
        ]),
        TagRow(tags: post.tags),
        Link(to: '/notes/${post.slug}', child: span([.text('Open note')])),
      ]),
    ]);
  }
}

class TimelinePreview extends StatelessComponent {
  const TimelinePreview({super.key});

  @override
  Component build(BuildContext context) {
    final events = [
      ('2024', 'Started exploring software and business ideas'),
      ('2025', 'Built early full-stack projects'),
      ('June 2026', 'Reached the first 45 early signups'),
    ];

    return section(classes: 'band timeline-preview', [
      div(classes: 'section-heading', [
        p(classes: 'eyebrow', [.text('Timeline')]),
        h2([.text('The journey has receipts')]),
      ]),
      div(classes: 'timeline', [
        for (final event in events)
          div(classes: 'timeline-item', [
            span(classes: 'date', [.text(event.$1)]),
            p([.text(event.$2)]),
          ]),
      ]),
    ]);
  }
}

class PageHeader extends StatelessComponent {
  const PageHeader({
    required this.eyebrow,
    required this.title,
    required this.text,
    super.key,
  });

  final String eyebrow;
  final String title;
  final String text;

  @override
  Component build(BuildContext context) {
    return section(classes: 'page-header', [
      p(classes: 'eyebrow', [.text(eyebrow)]),
      h1([.text(title)]),
      p([.text(text)]),
    ]);
  }
}

class PostCard extends StatelessComponent {
  const PostCard({required this.post, super.key});

  final Post post;

  @override
  Component build(BuildContext context) {
    return article(classes: 'note-card', [
      div(classes: 'post-meta', [
        span([.text(post.category)]),
        span([.text(post.mood)]),
        span([.text(post.stage)]),
        span([.text(post.publishedAt)]),
      ]),
      h3([
        Link(to: '/notes/${post.slug}', child: span([.text(post.title)])),
      ]),
      p([.text(post.excerpt)]),
      TagRow(tags: post.tags),
    ]);
  }
}

class PostPreview extends StatelessComponent {
  const PostPreview({required this.post, super.key});

  final Post post;

  @override
  Component build(BuildContext context) {
    return article(classes: 'post-preview', [
      div(classes: 'post-meta', [
        span([.text(post.category)]),
        span([.text('${post.readTimeMinutes} min')]),
        span([.text(post.publishedAt)]),
      ]),
      h2([
        Link(to: '/notes/${post.slug}', child: span([.text(post.title)])),
      ]),
      p([.text(post.excerpt)]),
    ]);
  }
}

class LoadingPage extends StatelessComponent {
  const LoadingPage({required this.message, super.key});

  final String message;

  @override
  Component build(BuildContext context) {
    return main_(classes: 'state-page', [
      div(classes: 'state-card', [
        p(classes: 'eyebrow', [.text('Loading')]),
        h1([.text(message)]),
        p([.text('The page is connecting to the local Go API.')]),
      ]),
    ]);
  }
}

class ErrorPage extends StatelessComponent {
  const ErrorPage({required this.message, super.key});

  final String message;

  @override
  Component build(BuildContext context) {
    return main_(classes: 'state-page', [
      div(classes: 'state-card', [
        p(classes: 'eyebrow', [.text('Connection issue')]),
        h1([.text('The notes are not available yet')]),
        p([.text(message)]),
      ]),
    ]);
  }
}

class Chip extends StatelessComponent {
  const Chip({required this.label, super.key});

  final String label;

  @override
  Component build(BuildContext context) {
    return span(classes: 'badge', [.text(label)]);
  }
}

class TagRow extends StatelessComponent {
  const TagRow({required this.tags, super.key});

  final List<String> tags;

  @override
  Component build(BuildContext context) {
    return div(classes: 'tag-row', [
      for (final tag in tags) Chip(label: tag),
    ]);
  }
}

class Stat extends StatelessComponent {
  const Stat({required this.label, required this.value, super.key});

  final String label;
  final String value;

  @override
  Component build(BuildContext context) {
    return div(classes: 'stat', [
      strong([.text(value)]),
      span([.text(label)]),
    ]);
  }
}

class EmptyState extends StatelessComponent {
  const EmptyState({required this.title, required this.message, super.key});

  final String title;
  final String message;

  @override
  Component build(BuildContext context) {
    return main_(classes: 'state-page', [
      div(classes: 'state-card', [
        p(classes: 'eyebrow', [.text('Empty')]),
        h1([.text(title)]),
        p([.text(message)]),
      ]),
    ]);
  }
}
