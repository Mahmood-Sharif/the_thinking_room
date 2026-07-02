import 'package:jaspr/dom.dart';

@css
List<StyleRule> get styles => [
      css.import(
        'https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Libre+Baskerville:wght@400;700&display=swap',
      ),
      css('html').styles(
        width: 100.percent,
        minHeight: 100.vh,
        backgroundColor: const Color('#F7F1E8'),
      ),
      css('body').styles(
        width: 100.percent,
        minHeight: 100.vh,
        padding: .zero,
        margin: .zero,
        backgroundColor: const Color('#F7F1E8'),
        color: const Color('#201E1A'),
        fontFamily: const .list([FontFamily('Inter'), FontFamilies.sansSerif]),
      ),
      css('main').styles(
        display: .block,
      ),
      css('h1, h2, h3, p').styles(
        margin: .zero,
      ),
      css('h1, h2').styles(
        fontFamily: const .list([FontFamily('Libre Baskerville'), FontFamilies.serif]),
        fontWeight: .w700,
      ),
      css('a').styles(
        color: const Color('#201E1A'),
      ),
      css('a:hover').styles(
        color: const Color('#A14D2E'),
      ),
      css('.band, .page, .article-page').styles(
        margin: .symmetric(horizontal: 5.vw),
      ),
      css('.hero', [
        css('&').styles(
          display: .flex,
          flexWrap: .wrap,
          alignItems: .stretch,
          gap: Gap(row: 28.px, column: 28.px),
          minHeight: 72.vh,
          padding: .symmetric(vertical: 44.px),
        ),
        css('.hero-copy').styles(
          display: .flex,
          flexDirection: .column,
          justifyContent: .center,
          flex: Flex(grow: 1, basis: 460.px),
          minWidth: 280.px,
        ),
        css('h1').styles(
          maxWidth: 760.px,
          fontSize: 4.8.rem,
          lineHeight: 1.02.em,
        ),
        css('.hero-text').styles(
          maxWidth: 680.px,
          margin: .symmetric(vertical: 26.px),
          color: const Color('#4E4A42'),
          fontSize: 1.24.rem,
          lineHeight: 1.7.em,
        ),
      ]),
      css('.eyebrow').styles(
        margin: .only(bottom: 14.px),
        color: const Color('#A14D2E'),
        fontSize: 0.78.rem,
        fontWeight: .w700,
      ),
      css('.hero-actions').styles(
        display: .flex,
        flexWrap: .wrap,
        gap: Gap(row: 12.px, column: 12.px),
      ),
      css('.button').styles(
        display: .inlineBlock,
        padding: .symmetric(horizontal: 18.px, vertical: 12.px),
        border: .all(width: 1.px, color: const Color('#201E1A')),
        radius: .all(.circular(999.px)),
        fontWeight: .w700,
        textDecoration: TextDecoration(line: .none),
      ),
      css('.button.primary').styles(
        backgroundColor: const Color('#201E1A'),
        color: const Color('#FCFAF5'),
      ),
      css('.button.secondary').styles(
        backgroundColor: const Color('#FCFAF5'),
      ),
      css('.button:hover').styles(
        backgroundColor: const Color('#A14D2E'),
        border: .all(width: 1.px, color: const Color('#A14D2E')),
        color: const Color('#FCFAF5'),
      ),
      css('.editorial-panel').styles(
        display: .flex,
        alignItems: .center,
        justifyContent: .center,
        flex: Flex(grow: 1, basis: 360.px),
        minWidth: 280.px,
        padding: .all(28.px),
        backgroundColor: const Color('#2F3326'),
      ),
      css('.paper').styles(
        width: 100.percent,
        maxWidth: 440.px,
        padding: .all(32.px),
        backgroundColor: const Color('#FCFAF5'),
        border: .all(width: 1.px, color: const Color('#DED6C8')),
      ),
      css('.paper:hover').styles(
        border: .all(width: 1.px, color: const Color('#A14D2E')),
      ),
      css('.paper-kicker').styles(
        color: const Color('#A14D2E'),
        fontSize: 0.78.rem,
        fontWeight: .w700,
      ),
      css('.paper h2').styles(
        margin: .symmetric(vertical: 18.px),
        fontSize: 2.rem,
        lineHeight: 1.2.em,
      ),
      css('.paper p').styles(
        color: const Color('#4E4A42'),
        fontSize: 1.rem,
        lineHeight: 1.7.em,
      ),
      css('.paper a').styles(
        display: .inlineBlock,
        margin: .only(top: 24.px),
        color: const Color('#A14D2E'),
        fontWeight: .w700,
        textDecoration: TextDecoration(line: .none),
      ),
      css('.paper-meta').styles(
        display: .flex,
        flexWrap: .wrap,
        gap: Gap(row: 12.px, column: 12.px),
        margin: .only(top: 18.px),
        color: const Color('#7C7467'),
        fontSize: 0.86.rem,
      ),
      css('.feature-row, .insight-strip').styles(
        display: .flex,
        flexWrap: .wrap,
        gap: Gap(row: 1.px, column: 1.px),
        margin: .symmetric(horizontal: 5.vw, vertical: 20.px),
        backgroundColor: const Color('#DED6C8'),
        border: .all(width: 1.px, color: const Color('#DED6C8')),
      ),
      css('.stat').styles(
        display: .flex,
        flexDirection: .column,
        gap: Gap(row: 8.px, column: 8.px),
        flex: Flex(grow: 1, basis: 210.px),
        padding: .all(24.px),
        backgroundColor: const Color('#FCFAF5'),
      ),
      css('.stat strong').styles(
        fontFamily: const .list([FontFamily('Libre Baskerville'), FontFamilies.serif]),
        fontSize: 2.2.rem,
      ),
      css('.stat span').styles(
        color: const Color('#6F6A5F'),
      ),
      css('.split').styles(
        display: .flex,
        flexWrap: .wrap,
        gap: Gap(row: 44.px, column: 44.px),
        padding: .symmetric(vertical: 70.px),
      ),
      css('.section-intro').styles(
        flex: Flex(grow: 1, basis: 300.px),
      ),
      css('.section-intro h2').styles(
        maxWidth: 460.px,
        fontSize: 2.7.rem,
        lineHeight: 1.16.em,
      ),
      css('.latest-section, .timeline-preview').styles(
        padding: .symmetric(vertical: 64.px),
      ),
      css('.section-heading').styles(
        maxWidth: 760.px,
        margin: .only(bottom: 28.px),
      ),
      css('.section-heading h2').styles(
        fontSize: 2.7.rem,
        lineHeight: 1.16.em,
      ),
      css('.notes-grid').styles(
        display: .flex,
        flexWrap: .wrap,
        gap: Gap(row: 18.px, column: 18.px),
      ),
      css('.archive-grid').styles(
        display: .flex,
        flexWrap: .wrap,
        gap: Gap(row: 18.px, column: 18.px),
        padding: .only(bottom: 72.px),
      ),
      css('.note-card').styles(
        display: .flex,
        flexDirection: .column,
        flex: Flex(grow: 1, basis: 280.px),
        minHeight: 310.px,
        padding: .all(26.px),
        backgroundColor: const Color('#FCFAF5'),
        border: .all(width: 1.px, color: const Color('#D7CDBE')),
      ),
      css('.note-card:hover').styles(
        border: .all(width: 1.px, color: const Color('#A14D2E')),
        backgroundColor: const Color('#FFFDF8'),
      ),
      css('.note-card h3').styles(
        margin: .symmetric(vertical: 16.px),
        fontFamily: const .list([FontFamily('Libre Baskerville'), FontFamilies.serif]),
        fontSize: 1.55.rem,
        lineHeight: 1.24.em,
      ),
      css('.note-card h3 a').styles(
        textDecoration: TextDecoration(line: .none),
      ),
      css('.note-card p').styles(
        color: const Color('#4E4A42'),
        lineHeight: 1.72.em,
      ),
      css('.post-list, .archive-list').styles(
        display: .flex,
        flexDirection: .column,
        flex: Flex(grow: 2, basis: 520.px),
        border: .only(top: BorderSide.solid(width: 1.px, color: const Color('#D7CDBE'))),
      ),
      css('.post-preview').styles(
        padding: .symmetric(vertical: 28.px),
        border: .only(bottom: BorderSide.solid(width: 1.px, color: const Color('#D7CDBE'))),
      ),
      css('.post-meta, .article-meta').styles(
        display: .flex,
        flexWrap: .wrap,
        gap: Gap(row: 12.px, column: 12.px),
        color: const Color('#7C7467'),
        fontSize: 0.86.rem,
      ),
      css('.post-preview h2').styles(
        margin: .symmetric(vertical: 10.px),
        fontSize: 1.7.rem,
        lineHeight: 1.24.em,
      ),
      css('.post-preview h2 a').styles(
        textDecoration: TextDecoration(line: .none),
      ),
      css('.post-preview p, .page-header p, .collection-card p, .timeline-item p').styles(
        color: const Color('#4E4A42'),
        lineHeight: 1.72.em,
      ),
      css('.tag-row, .article-chips').styles(
        display: .flex,
        flexWrap: .wrap,
        gap: Gap(row: 8.px, column: 8.px),
        margin: .only(top: 18.px),
      ),
      css('.badge').styles(
        display: .inlineBlock,
        padding: .symmetric(horizontal: 10.px, vertical: 6.px),
        radius: .all(.circular(999.px)),
        backgroundColor: const Color('#ECE3D6'),
        color: const Color('#5A554B'),
        fontSize: 0.78.rem,
      ),
      css('.category-badge').styles(
        margin: .only(bottom: 18.px),
        backgroundColor: const Color('#201E1A'),
        color: const Color('#FCFAF5'),
      ),
      css('.page').styles(
        padding: .symmetric(vertical: 34.px),
      ),
      css('.page-header').styles(
        maxWidth: 820.px,
        padding: .symmetric(vertical: 46.px),
      ),
      css('.page-header h1').styles(
        fontSize: 3.4.rem,
        lineHeight: 1.1.em,
      ),
      css('.page-header p:not(.eyebrow)').styles(
        margin: .only(top: 18.px),
        fontSize: 1.14.rem,
      ),
      css('.collection-grid').styles(
        display: .flex,
        flexWrap: .wrap,
        gap: Gap(row: 18.px, column: 18.px),
        padding: .only(bottom: 70.px),
      ),
      css('.collection-card').styles(
        flex: Flex(grow: 1, basis: 280.px),
        minHeight: 240.px,
        padding: .all(28.px),
        backgroundColor: const Color('#FCFAF5'),
        border: .all(width: 1.px, color: const Color('#D7CDBE')),
      ),
      css('.collection-card h2').styles(
        margin: .symmetric(vertical: 22.px),
        fontSize: 1.75.rem,
      ),
      css('.count, .date').styles(
        color: const Color('#A14D2E'),
        fontSize: 0.84.rem,
        fontWeight: .w700,
      ),
      css('.timeline').styles(
        maxWidth: 920.px,
        padding: .only(bottom: 70.px),
      ),
      css('.timeline-item').styles(
        display: .flex,
        gap: Gap(row: 28.px, column: 28.px),
        padding: .symmetric(vertical: 28.px),
        border: .only(top: BorderSide.solid(width: 1.px, color: const Color('#D7CDBE'))),
      ),
      css('.timeline-item h2').styles(
        margin: .only(bottom: 10.px),
        fontSize: 1.55.rem,
      ),
      css('.date').styles(
        minWidth: 120.px,
      ),
      css('.article-page').styles(
        padding: .symmetric(vertical: 58.px),
      ),
      css('.article-shell').styles(
        maxWidth: 780.px,
      ),
      css('.article-page h1').styles(
        margin: .symmetric(vertical: 18.px),
        fontSize: 3.7.rem,
        lineHeight: 1.08.em,
      ),
      css('.subtitle').styles(
        color: const Color('#6F6A5F'),
        fontSize: 1.26.rem,
        lineHeight: 1.6.em,
      ),
      css('.article-page article > p:not(.subtitle)').styles(
        margin: .only(top: 28.px),
        color: const Color('#322F29'),
        fontSize: 1.08.rem,
        lineHeight: 1.9.em,
      ),
      css('.back-link').styles(
        display: .inlineBlock,
        margin: .only(bottom: 28.px),
        color: const Color('#A14D2E'),
        fontWeight: .w700,
        textDecoration: TextDecoration(line: .none),
      ),
      css('.takeaway-box').styles(
        margin: .symmetric(vertical: 42.px),
        padding: .all(28.px),
        backgroundColor: const Color('#ECE3D6'),
        border: .all(width: 1.px, color: const Color('#D7CDBE')),
      ),
      css('.takeaway-box h2').styles(
        fontSize: 1.55.rem,
        lineHeight: 1.45.em,
      ),
      css('.related-section').styles(
        padding: .symmetric(vertical: 52.px),
      ),
      css('.notes-grid.compact .note-card').styles(
        minHeight: 250.px,
      ),
      css('.state-page').styles(
        display: .flex,
        alignItems: .center,
        justifyContent: .center,
        minHeight: 64.vh,
        margin: .symmetric(horizontal: 5.vw),
      ),
      css('.state-card').styles(
        maxWidth: 680.px,
        padding: .all(34.px),
        backgroundColor: const Color('#FCFAF5'),
        border: .all(width: 1.px, color: const Color('#D7CDBE')),
      ),
      css('.state-card h1').styles(
        margin: .only(bottom: 16.px),
        fontSize: 2.4.rem,
        lineHeight: 1.18.em,
      ),
      css('.state-card p:not(.eyebrow)').styles(
        color: const Color('#4E4A42'),
        lineHeight: 1.72.em,
      ),
    ];

