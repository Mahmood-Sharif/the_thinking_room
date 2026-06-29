import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

class Post {
  const Post({
    required this.title,
    required this.slug,
    required this.subtitle,
    required this.excerpt,
    required this.content,
    required this.category,
    required this.tags,
    required this.mood,
    required this.stage,
    required this.truthLevel,
    required this.readTimeMinutes,
    required this.publishedAt,
    this.isFeatured = false,
    this.isStartHere = false,
  });

  final String title;
  final String slug;
  final String subtitle;
  final String excerpt;
  final String content;
  final String category;
  final List<String> tags;
  final String mood;
  final String stage;
  final String truthLevel;
  final int readTimeMinutes;
  final String publishedAt;
  final bool isFeatured;
  final bool isStartHere;
}

class CollectionItem {
  const CollectionItem({
    required this.title,
    required this.description,
    required this.postCount,
  });

  final String title;
  final String description;
  final int postCount;
}

class TimelineEvent {
  const TimelineEvent({
    required this.date,
    required this.title,
    required this.description,
  });

  final String date;
  final String title;
  final String description;
}

const posts = [
  Post(
    title: 'What 45 Signups Taught Us About Trust',
    slug: 'what-45-signups-taught-us-about-trust',
    subtitle: 'Interest is easy to collect. Commitment has a different texture.',
    excerpt:
        'The first wave of signups did not prove the product was right. It proved the trust problem was real enough to study.',
    content:
        'The number felt encouraging, but the lesson was not about volume. It was about the gap between curiosity and belief. People were willing to listen, but they still needed a clearer reason to trust the promise.\n\nThat changed how I thought about marketing. The product does not only need to be explained. It needs to feel safe, specific, and grounded in a problem the customer already recognizes.\n\nThe next version of the message became less clever and more honest. Fewer claims, more evidence. Less excitement, more clarity.',
    category: 'Marketing Notes',
    tags: ['Marketing', 'Trust', 'Startups'],
    mood: 'Reflective',
    stage: 'Testing',
    truthLevel: 'Raw',
    readTimeMinutes: 5,
    publishedAt: 'June 20, 2026',
    isFeatured: true,
    isStartHere: true,
  ),
  Post(
    title: 'We Explained the Product Wrong',
    slug: 'we-explained-the-product-wrong',
    subtitle: 'A clearer product usually starts with a more honest sentence.',
    excerpt:
        'The early pitch sounded smart, but it asked customers to do too much translation before they understood the value.',
    content:
        'When a product is still young, it is tempting to describe the whole machine. Every feature feels like proof that the idea deserves attention.\n\nCustomers do not buy the machine first. They buy the sentence that helps them recognize their own problem. Our first sentence was carrying too much weight and not enough truth.\n\nThe fix was simple but uncomfortable: say the thing plainly, then let the product earn the next question.',
    category: 'Product Notes',
    tags: ['Positioning', 'Product', 'Customers'],
    mood: 'Clear-eyed',
    stage: 'Learning',
    truthLevel: 'Practical',
    readTimeMinutes: 4,
    publishedAt: 'June 12, 2026',
    isStartHere: true,
  ),
  Post(
    title: 'The Market Does Not Care How Clever You Are',
    slug: 'the-market-does-not-care-how-clever-you-are',
    subtitle: 'Useful beats impressive when real operators are deciding.',
    excerpt:
        'A clever idea can win attention for a moment. A useful one keeps earning its place after the meeting ends.',
    content:
        'The market has a way of stripping the romance out of an idea. It does not punish creativity, but it does punish cleverness that cannot become useful.\n\nThis is especially true with operators. They are not looking for novelty. They are looking for something that removes friction, increases certainty, or saves time.\n\nThat is a healthier standard. It forces the work to become less performative and more valuable.',
    category: 'Founder Notes',
    tags: ['Founder Mindset', 'Sales', 'Focus'],
    mood: 'Sharp',
    stage: 'Building',
    truthLevel: 'Hard-won',
    readTimeMinutes: 3,
    publishedAt: 'May 30, 2026',
  ),
];

const collections = [
  CollectionItem(
    title: 'Building Jareb',
    description:
        'Field notes from shaping the product, speaking with merchants, and learning what the market respects.',
    postCount: 8,
  ),
  CollectionItem(
    title: 'Marketing Lessons',
    description:
        'Positioning, trust, messaging, and the moments where cleverness gave way to clarity.',
    postCount: 6,
  ),
  CollectionItem(
    title: 'Mistakes Worth Sharing',
    description: 'A public record of the wrong turns that made the thinking sharper.',
    postCount: 4,
  ),
];

const timelineEvents = [
  TimelineEvent(
    date: '2024',
    title: 'Started exploring software and business ideas',
    description:
        'The first experiments were less about scale and more about learning how products take shape.',
  ),
  TimelineEvent(
    date: '2025',
    title: 'Built early software projects',
    description: 'Full-stack development became a practical tool for testing ideas faster.',
  ),
  TimelineEvent(
    date: 'June 2026',
    title: 'Reached first 45 early signups',
    description:
        'The early signal created a sharper question: what makes people move from interest to trust?',
  ),
  TimelineEvent(
    date: 'July 2026',
    title: 'Prepared first real merchant pilot',
    description:
        'The work shifted from explaining the idea to proving value in real operating conditions.',
  ),
];

class Home extends StatelessComponent {
  const Home({super.key});

  @override
  Component build(BuildContext context) {
    final featured = posts.firstWhere((post) => post.isFeatured);

    return main_([
      section(classes: 'hero band', [
        div(classes: 'hero-copy', [
          p(classes: 'eyebrow', [.text('Founder journal / public brain')]),
          h1([.text('The Thinking Room')]),
          p(classes: 'hero-text', [
            .text(
              'A premium archive for raw founder notes, sharper lessons, startup mistakes, and the thinking behind building real products.',
            ),
          ]),
          div(classes: 'hero-actions', [
            Link(to: '/notes', child: span(classes: 'button primary', [.text('Read the notes')])),
            Link(to: '/timeline', child: span(classes: 'button secondary', [.text('View the journey')])),
          ]),
        ]),
        div(classes: 'editorial-panel', [
          div(classes: 'paper', [
            span(classes: 'paper-kicker', [.text('Start here')]),
            h2([.text(featured.title)]),
            p([.text(featured.excerpt)]),
            Link(to: '/notes/${featured.slug}', child: span([.text('Open note')])),
          ]),
        ]),
      ]),
      section(classes: 'band feature-row', [
        _Stat(label: 'Published notes', value: '${posts.length}'),
        _Stat(label: 'Collections forming', value: '${collections.length}'),
        _Stat(label: 'Current stage', value: 'Pilot prep'),
      ]),
      section(classes: 'band split', [
        div(classes: 'section-intro', [
          p(classes: 'eyebrow', [.text('Recently preserved')]),
          h2([.text('Notes with enough truth to keep')]),
        ]),
        div(classes: 'post-list', [
          for (final post in posts) PostPreview(post: post),
        ]),
      ]),
    ]);
  }
}

class NotesPage extends StatelessComponent {
  const NotesPage({super.key});

  @override
  Component build(BuildContext context) {
    return main_(classes: 'page', [
      PageHeader(
        eyebrow: 'Archive',
        title: 'Founder notes',
        text:
            'Raw thoughts, lessons, mistakes, marketing notes, and practical observations from the work of building.',
      ),
      section(classes: 'archive-list', [
        for (final post in posts) PostPreview(post: post),
      ]),
    ]);
  }
}

class PostPage extends StatelessComponent {
  const PostPage({required this.post, super.key});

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
          _Chip(label: post.mood),
          _Chip(label: post.stage),
          _Chip(label: post.truthLevel),
        ]),
        for (final paragraph in paragraphs) p([.text(paragraph)]),
      ]),
    ]);
  }
}

class CollectionsPage extends StatelessComponent {
  const CollectionsPage({super.key});

  @override
  Component build(BuildContext context) {
    return main_(classes: 'page', [
      PageHeader(
        eyebrow: 'Collections',
        title: 'Organized thinking, not random posts',
        text:
            'Each collection becomes a focused shelf for lessons, product decisions, positioning notes, and mistakes worth revisiting.',
      ),
      section(classes: 'collection-grid', [
        for (final item in collections)
          div(classes: 'collection-card', [
            span(classes: 'count', [.text('${item.postCount} notes')]),
            h2([.text(item.title)]),
            p([.text(item.description)]),
          ]),
      ]),
    ]);
  }
}

class TimelinePage extends StatelessComponent {
  const TimelinePage({super.key});

  @override
  Component build(BuildContext context) {
    return main_(classes: 'page', [
      PageHeader(
        eyebrow: 'Timeline',
        title: 'The founder journey, kept in sequence',
        text:
            'A simple record of the moments that changed the product, the thinking, and the level of responsibility.',
      ),
      section(classes: 'timeline', [
        for (final event in timelineEvents)
          div(classes: 'timeline-item', [
            span(classes: 'date', [.text(event.date)]),
            div([
              h2([.text(event.title)]),
              p([.text(event.description)]),
            ]),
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

class PostPreview extends StatelessComponent {
  const PostPreview({required this.post, super.key});

  final Post post;

  @override
  Component build(BuildContext context) {
    return article(classes: 'post-preview', [
      div(classes: 'post-meta', [
        span([.text(post.category)]),
        span([.text('${post.readTimeMinutes} min')]),
      ]),
      h2([
        Link(to: '/notes/${post.slug}', child: span([.text(post.title)])),
      ]),
      p([.text(post.excerpt)]),
      div(classes: 'tag-row', [
        for (final tag in post.tags) _Chip(label: tag),
      ]),
    ]);
  }
}

class _Stat extends StatelessComponent {
  const _Stat({required this.label, required this.value});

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

class _Chip extends StatelessComponent {
  const _Chip({required this.label});

  final String label;

  @override
  Component build(BuildContext context) {
    return span(classes: 'chip', [.text(label)]);
  }
}
