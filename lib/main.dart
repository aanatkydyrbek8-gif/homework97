import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const HomeworkProviderApp());
}

class HomeworkProviderApp extends StatefulWidget {
  const HomeworkProviderApp({super.key});

  @override
  State<HomeworkProviderApp> createState() => _HomeworkProviderAppState();
}

class _HomeworkProviderAppState extends State<HomeworkProviderApp> {
  final _colors = ColorProvider();

  @override
  void dispose() {
    _colors.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ColorProviderScope(
      notifier: _colors,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Homework Provider',
        theme: ThemeData(
          useMaterial3: false,
          scaffoldBackgroundColor: Colors.white,
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.black,
            elevation: 0,
            systemOverlayStyle: SystemUiOverlayStyle.light,
          ),
        ),
        home: const HomePage(),
      ),
    );
  }
}

class ColorProvider extends ChangeNotifier {
  bool _enabled = true;
  int _paletteIndex = 0;

  bool get enabled => _enabled;
  Color get squareColor => _palettes[_paletteIndex].square;
  Color get titleColor => _palettes[_paletteIndex].title;

  static const _palettes = <_ColorPalette>[
    _ColorPalette(Color(0xFF55F20B), Color(0xFFE64AC0)),
    _ColorPalette(Color(0xFFC4E7A2), Color(0xFFD08A83)),
    _ColorPalette(Color(0xFF8060C5), Color(0xFF8C45A7)),
    _ColorPalette(Color(0xFF7626D0), Color(0xFFD8E76A)),
    _ColorPalette(Color(0xFF355DB7), Color(0xFFF2E766)),
    _ColorPalette(Color(0xFF7F3DC3), Color(0xFFD83220)),
    _ColorPalette(Color(0xFF78D9C2), Color(0xFFE9B0A3)),
  ];

  void toggle() {
    _enabled = !_enabled;
    var next = _paletteIndex;
    while (next == _paletteIndex) {
      next = Random().nextInt(_palettes.length);
    }
    _paletteIndex = next;
    notifyListeners();
  }
}

class _ColorPalette {
  const _ColorPalette(this.square, this.title);

  final Color square;
  final Color title;
}

class ColorProviderScope extends InheritedNotifier<ColorProvider> {
  const ColorProviderScope({
    super.key,
    required ColorProvider notifier,
    required super.child,
  }) : super(notifier: notifier);

  static ColorProvider of(BuildContext context) {
    final scope = context
        .dependOnInheritedWidgetOfExactType<ColorProviderScope>();
    assert(scope != null, 'ColorProviderScope not found above this widget.');
    return scope!.notifier!;
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = ColorProviderScope.of(context);

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: AnimatedBuilder(
          animation: colors,
          builder: (context, _) => Text(
            'Homework Provider',
            style: TextStyle(
              color: colors.titleColor,
              fontSize: 20,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
      body: Center(
        child: AnimatedBuilder(
          animation: colors,
          builder: (context, _) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 260),
                width: 190,
                height: 190,
                color: colors.squareColor,
              ),
              const SizedBox(height: 14),
              Switch(
                value: colors.enabled,
                onChanged: (_) => colors.toggle(),
                activeThumbColor: const Color(0xFF2196F3),
                activeTrackColor: const Color(0xFF90CAF9),
                inactiveThumbColor: Colors.white,
                inactiveTrackColor: const Color(0xFF9E9E9E),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
