import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

import 'components/header.dart';
import 'pages/home.dart';

class App extends StatelessComponent {
  const App({super.key});

  @override
  Component build(BuildContext context) {
    return div(classes: 'app', [
      const Header(),
      Router(routes: [
        Route(
          path: '/',
          title: 'The Thinking Room',
          builder: (context, state) => const Home(),
        ),
        Route(
          path: '/notes',
          title: 'Notes | The Thinking Room',
          builder: (context, state) => const NotesPage(),
        ),
        for (final post in posts)
          Route(
            path: '/notes/${post.slug}',
            title: '${post.title} | The Thinking Room',
            builder: (context, state) => PostPage(post: post),
          ),
        Route(
          path: '/collections',
          title: 'Collections | The Thinking Room',
          builder: (context, state) => const CollectionsPage(),
        ),
        Route(
          path: '/timeline',
          title: 'Timeline | The Thinking Room',
          builder: (context, state) => const TimelinePage(),
        ),
      ]),
      footer(classes: 'site-footer', [
        span([.text('The Thinking Room')]),
        span([.text('Founder notes, lessons, and useful scars.')]),
      ]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
        css('.app').styles(
          minHeight: 100.vh,
        ),
        css('.site-footer', [
          css('&').styles(
            display: .flex,
            flexWrap: .wrap,
            justifyContent: .spaceBetween,
            margin: .symmetric(horizontal: 5.vw),
            padding: .symmetric(vertical: 32.px),
            border: .only(top: .solid(width: 1.px, color: const Color('#DED6C8'))),
            color: const Color('#6F6A5F'),
          ),
        ]),
      ];
}
