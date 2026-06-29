import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

class Header extends StatelessComponent {
  const Header({super.key});

  @override
  Component build(BuildContext context) {
    final activePath = context.url;
    final routes = [
      (label: 'Notes', path: '/notes'),
      (label: 'Collections', path: '/collections'),
      (label: 'Timeline', path: '/timeline'),
    ];

    return header(classes: 'site-header', [
      Link(
        to: '/',
        child: div(classes: 'brand', [
          span(classes: 'brand-mark', [.text('TR')]),
          span([.text('The Thinking Room')]),
        ]),
      ),
      nav([
        for (final route in routes)
          Link(
            to: route.path,
            child: span(
              classes: activePath.startsWith(route.path) ? 'active' : null,
              [.text(route.label)],
            ),
          ),
      ]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
        css('.site-header', [
          css('&').styles(
            display: .flex,
            alignItems: .center,
            justifyContent: .spaceBetween,
            gap: 24.px,
            padding: .symmetric(horizontal: 5.vw, vertical: 24.px),
          ),
          css('a').styles(
            color: const Color('#201E1A'),
            textDecoration: TextDecoration(line: .none),
          ),
          css('nav').styles(
            display: .flex,
            flexWrap: .wrap,
            gap: 8.px,
            justifyContent: .end,
          ),
          css('nav span').styles(
            display: .block,
            padding: .symmetric(horizontal: 14.px, vertical: 9.px),
            radius: .all(.circular(999.px)),
            color: const Color('#6F6A5F'),
            fontSize: 0.92.rem,
          ),
          css('nav span.active').styles(
            backgroundColor: const Color('#201E1A'),
            color: const Color('#FCFAF5'),
          ),
          css('nav span:hover').styles(
            backgroundColor: const Color('#EFE7DA'),
            color: const Color('#201E1A'),
          ),
          css('.brand').styles(
            display: .flex,
            alignItems: .center,
            gap: 12.px,
            fontWeight: .w700,
          ),
          css('.brand-mark').styles(
            display: .flex,
            alignItems: .center,
            justifyContent: .center,
            width: 42.px,
            height: 42.px,
            border: .all(.solid(width: 1.px, color: const Color('#201E1A'))),
            radius: .all(.circular(50.percent)),
            backgroundColor: const Color('#FCFAF5'),
            color: const Color('#201E1A'),
            fontSize: 0.78.rem,
          ),
        ]),
      ];
}
