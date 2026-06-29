import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

const apiBaseUrl = 'http://localhost:8080';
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
        setState(() {
          post = loadedPost;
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
            : 'Could not reach the writing room API. Make sure the Go backend is running on port 8080.';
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
    if (isPostRoute) return PostDetail(post: post!);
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
    final featured = posts.first;

    return main_([
      section(classes: 'hero band', [
        div(classes: 'hero-copy', [
          p(classes: 'eyebrow', [.text('Founder journal / public brain')]),
          h1([.text('The Thinking Room')]),
          p(classes: 'hero-text', [
            .text(
              'A premium archive for founder notes, hard-earned lessons, product thinking, and the private logic behind building in public.',
            ),
          ]),
          div(classes: 'hero-actions', [
            Link(to: '/notes', child: span(classes: 'button primary', [.text('Read the notes')])),
            a(href: '$apiBaseUrl/health', [span(classes: 'button secondary', [.text('Check API')])]),
          ]),
        ]),
        FeaturedNote(post: featured),
      ]),
      section(classes: 'band latest-section', [
        div(classes: 'section-heading', [
          p(classes: 'eyebrow', [.text('Latest notes')]),
          h2([.text('Signals worth preserving')]),
        ]),
        div(classes: 'notes-grid', [
          for (final post in posts) PostCard(post: post),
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
    return main_(classes: 'page', [
      PageHeader(
        eyebrow: 'Archive',
        title: 'Founder notes',
        text:
            'Raw thoughts, lessons, mistakes, marketing notes, and practical observations fetched from the Go API.',
      ),
      section(classes: 'archive-list', [
        for (final post in posts) PostPreview(post: post),
      ]),
    ]);
  }
}

class PostDetail extends StatelessComponent {
  const PostDetail({required this.post, super.key});

  final Post post;

  @override
  Component build(BuildContext context) {
    final paragraphs = post.content.split('\n\n');

    return main_(classes: 'article-page', [
      article([
        div(classes: 'article-meta', [
          span([.text(post.category)]),
          span([.text('${post.readTimeMinutes} min read')]),
          span([.text(post.publishedAt)]),
        ]),
        h1([.text(post.title)]),
        p(classes: 'subtitle', [.text(post.subtitle)]),
        div(classes: 'article-chips', [
          Chip(label: post.mood),
          Chip(label: post.stage),
        ]),
        for (final paragraph in paragraphs) p([.text(paragraph)]),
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
          span([.text('${post.readTimeMinutes} min read')]),
        ]),
        Link(to: '/notes/${post.slug}', child: span([.text('Open note')])),
      ]),
    ]);
  }
}

class TimelinePreview extends StatelessComponent {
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
        span([.text(post.publishedAt)]),
      ]),
      h3([
        Link(to: '/notes/${post.slug}', child: span([.text(post.title)])),
      ]),
      p([.text(post.excerpt)]),
      div(classes: 'article-chips', [
        Chip(label: post.mood),
        Chip(label: post.stage),
      ]),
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
    return span(classes: 'chip', [.text(label)]);
  }
}
