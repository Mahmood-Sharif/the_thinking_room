library;

import 'package:jaspr/server.dart';

import 'app.dart';
import 'components/header.dart';
import 'constants/theme.dart' as theme;

void main() {
  Jaspr.initializeApp(
    options: ServerOptions(
      styles: () => [
        ...theme.styles,
        ...App.styles,
        ...Header.styles,
      ],
    ),
  );

  runApp(Document(
    title: 'The Thinking Room',
    body: const App(),
  ));
}
