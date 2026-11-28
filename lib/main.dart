import 'package:flutter/material.dart';

void main() => runApp(const WashWiseApp());

class WashWiseApp extends StatelessWidget {
  const WashWiseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WashWise',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF1E88E5),
      ),
      home: const SymbolGuidePage(),
    );
  }
}

// ---------------------------------------------------------------
// Data
// ---------------------------------------------------------------

enum Category { all, wash, bleach, dry, iron, dryClean }

extension CategoryName on Category {
  String get title {
    switch (this) {
      case Category.all:
        return 'All';
      case Category.wash:
        return 'Wash';
      case Category.bleach:
        return 'Bleach';
      case Category.dry:
        return 'Dry';
      case Category.iron:
        return 'Iron';
      case Category.dryClean:
        return 'Dry clean';
    }
  }
}

/// The base shape of a care symbol.
enum SymKind { tub, triangle, dryer, iron, circle }

class CareSymbol {
  final String name;
  final Category category;
  final SymKind kind;
  final String label; // text inside the symbol (temperature, letter)
  final int dots; // number of heat dots
  final bool crossed; // "do not" symbols have an X over them
  final String meaning;
  final String tip;

  const CareSymbol({
    required this.name,
    required this.category,
    required this.kind,
    this.label = '',
    this.dots = 0,
    this.crossed = false,
    required this.meaning,
    required this.tip,
  });
}

const List<CareSymbol> symbols = [
  // ---- Wash ----
  CareSymbol(
    name: 'Machine wash',
    category: Category.wash,
    kind: SymKind.tub,
    meaning: 'Use a normal wash cycle. Check the garment label for the temperature.',
    tip: 'Do not overload the drum. Clothes need room to move.',
  ),
  CareSymbol(
    name: 'Wash at 30°C',
    category: Category.wash,
    kind: SymKind.tub,
    label: '30',
    meaning: 'Machine wash in cool water, maximum 30°C.',
    tip: 'Best for dark colors, so they do not fade.',
  ),
  CareSymbol(
    name: 'Wash at 40°C',
    category: Category.wash,
    kind: SymKind.tub,
    label: '40',
    meaning: 'Machine wash in warm water, maximum 40°C.',
    tip: 'A good everyday choice for most cotton and synthetics.',
  ),
  CareSymbol(
    name: 'Wash at 60°C',
    category: Category.wash,
    kind: SymKind.tub,
    label: '60',
    meaning: 'Machine wash in hot water, maximum 60°C.',
    tip: 'Use for white cotton, towels, and bed sheets.',
  ),
  CareSymbol(
    name: 'Hand wash',
    category: Category.wash,
    kind: SymKind.tub,
    label: 'H',
    meaning: 'Wash by hand in lukewarm water, maximum 30°C.',
    tip: 'Do not wring or twist. Press the water out gently.',
  ),
  CareSymbol(
    name: 'Do not wash',
    category: Category.wash,
    kind: SymKind.tub,
    crossed: true,
    meaning: 'This item must not be washed in water.',
    tip: 'Take it to a dry cleaner or spot clean only.',
  ),

  // ---- Bleach ----
  CareSymbol(
    name: 'Bleach allowed',
    category: Category.bleach,
    kind: SymKind.triangle,
    meaning: 'Any bleach can be used when needed.',
    tip: 'Dilute bleach first and rinse well afterwards.',
  ),
  CareSymbol(
    name: 'Do not bleach',
    category: Category.bleach,
    kind: SymKind.triangle,
    crossed: true,
    meaning: 'Bleach will damage the fabric or the color.',
    tip: 'Use a mild stain remover instead.',
  ),

  // ---- Dry ----
  CareSymbol(
    name: 'Tumble dry',
    category: Category.dry,
    kind: SymKind.dryer,
    meaning: 'The item can be dried in a tumble dryer.',
    tip: 'Clean the lint filter before every load.',
  ),
  CareSymbol(
    name: 'Tumble dry low',
    category: Category.dry,
    kind: SymKind.dryer,
    dots: 1,
    meaning: 'Tumble dry on low heat only.',
    tip: 'Good for synthetics, which can melt at high heat.',
  ),
  CareSymbol(
    name: 'Tumble dry normal',
    category: Category.dry,
    kind: SymKind.dryer,
    dots: 2,
    meaning: 'Tumble dry on normal (medium) heat.',
    tip: 'Remove while slightly damp to reduce wrinkles.',
  ),
  CareSymbol(
    name: 'Do not tumble dry',
    category: Category.dry,
    kind: SymKind.dryer,
    crossed: true,
    meaning: 'Heat and tumbling will shrink or damage the item.',
    tip: 'Dry it flat or hang it on a line.',
  ),

  // ---- Iron ----
  CareSymbol(
    name: 'Iron',
    category: Category.iron,
    kind: SymKind.iron,
    meaning: 'The item can be ironed.',
    tip: 'Check the dots to find the right heat setting.',
  ),
  CareSymbol(
    name: 'Iron low heat',
    category: Category.iron,
    kind: SymKind.iron,
    dots: 1,
    meaning: 'Iron at low heat, maximum 110°C.',
    tip: 'For silk, polyester, and nylon.',
  ),
  CareSymbol(
    name: 'Iron medium heat',
    category: Category.iron,
    kind: SymKind.iron,
    dots: 2,
    meaning: 'Iron at medium heat, maximum 150°C.',
    tip: 'For wool and polyester blends.',
  ),
  CareSymbol(
    name: 'Iron high heat',
    category: Category.iron,
    kind: SymKind.iron,
    dots: 3,
    meaning: 'Iron at high heat, maximum 200°C.',
    tip: 'For cotton and linen. Iron while slightly damp.',
  ),
  CareSymbol(
    name: 'Do not iron',
    category: Category.iron,
    kind: SymKind.iron,
    crossed: true,
    meaning: 'Ironing will damage this fabric.',
    tip: 'Hang it in the bathroom while you shower to loosen wrinkles.',
  ),

  // ---- Dry clean ----
  CareSymbol(
    name: 'Dry clean',
    category: Category.dryClean,
    kind: SymKind.circle,
    meaning: 'The item can be professionally dry cleaned.',
    tip: 'Tell the cleaner about any stains.',
  ),
  CareSymbol(
    name: 'Dry clean (P)',
    category: Category.dryClean,
    kind: SymKind.circle,
    label: 'P',
    meaning: 'Dry clean with standard solvents only.',
    tip: 'Show this symbol to the dry cleaner.',
  ),
  CareSymbol(
    name: 'Do not dry clean',
    category: Category.dryClean,
    kind: SymKind.circle,
    crossed: true,
    meaning: 'Dry cleaning chemicals will harm this item.',
    tip: 'Follow the washing instructions on the label instead.',
  ),
];

// ---------------------------------------------------------------
// Page
// ---------------------------------------------------------------

class SymbolGuidePage extends StatefulWidget {
  const SymbolGuidePage({super.key});

  @override
  State<SymbolGuidePage> createState() => _SymbolGuidePageState();
}

class _SymbolGuidePageState extends State<SymbolGuidePage> {
  Category _selected = Category.all;
  String _query = '';

  List<CareSymbol> get _filtered {
    return symbols.where((s) {
      final matchesCategory =
          _selected == Category.all || s.category == _selected;
      final matchesSearch = s.name.toLowerCase().contains(_query.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();
  }

  Widget _symbolWidget(CareSymbol s, Color color) {
    return AspectRatio(
      aspectRatio: 1,
      child: CustomPaint(
        painter: SymbolPainter(
          kind: s.kind,
          label: s.label,
          dots: s.dots,
          crossed: s.crossed,
          color: color,
        ),
      ),
    );
  }

  void _showDetails(CareSymbol s) {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      builder: (ctx) {
        final scheme = Theme.of(ctx).colorScheme;
        return Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 110,
                height: 110,
                child: _symbolWidget(s, scheme.primary),
              ),
              const SizedBox(height: 16),
              Text(
                s.name,
                textAlign: TextAlign.center,
                style: Theme.of(ctx).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(s.meaning, textAlign: TextAlign.center),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: scheme.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.lightbulb_outline),
                    const SizedBox(width: 8),
                    Expanded(child: Text(s.tip)),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final shown = _filtered;

    return Scaffold(
      appBar: AppBar(
        title: const Text('WashWise'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Intro + search
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.local_laundry_service,
                        size: 36, color: scheme.primary),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        'Laundry Care Guide\nTap any symbol to see what it means.',
                        style: TextStyle(fontSize: 15),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Search a symbol (e.g. bleach)',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                    isDense: true,
                  ),
                  onChanged: (v) => setState(() => _query = v),
                ),
              ],
            ),
          ),

          // Category chips
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: Category.values.map((c) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(c.title),
                    selected: _selected == c,
                    onSelected: (_) => setState(() => _selected = c),
                  ),
                );
              }).toList(),
            ),
          ),

          // Symbol grid
          Expanded(
            child: shown.isEmpty
                ? const Center(child: Text('No symbols found'))
                : GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.9,
                    ),
                    itemCount: shown.length,
                    itemBuilder: (ctx, i) {
                      final s = shown[i];
                      return Card(
                        elevation: 2,
                        clipBehavior: Clip.antiAlias,
                        child: InkWell(
                          onTap: () => _showDetails(s),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              children: [
                                Expanded(
                                  child: Center(
                                    child: _symbolWidget(s, scheme.primary),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  s.name,
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------
// Custom painter: draws the care symbols with code (no images)
// ---------------------------------------------------------------

class SymbolPainter extends CustomPainter {
  final SymKind kind;
  final String label;
  final int dots;
  final bool crossed;
  final Color color;

  SymbolPainter({
    required this.kind,
    required this.label,
    required this.dots,
    required this.crossed,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final line = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.05
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;

    final fill = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    Offset center;

    switch (kind) {
      case SymKind.tub:
        final tub = Path()
          ..moveTo(w * 0.10, h * 0.30)
          ..lineTo(w * 0.90, h * 0.30)
          ..lineTo(w * 0.78, h * 0.80)
          ..lineTo(w * 0.22, h * 0.80)
          ..close();
        canvas.drawPath(tub, line);
        final wave = Path()
          ..moveTo(w * 0.16, h * 0.40)
          ..quadraticBezierTo(w * 0.30, h * 0.33, w * 0.50, h * 0.40)
          ..quadraticBezierTo(w * 0.70, h * 0.47, w * 0.84, h * 0.40);
        canvas.drawPath(wave, line);
        center = Offset(w * 0.50, h * 0.62);
        break;

      case SymKind.triangle:
        final tri = Path()
          ..moveTo(w * 0.50, h * 0.12)
          ..lineTo(w * 0.92, h * 0.85)
          ..lineTo(w * 0.08, h * 0.85)
          ..close();
        canvas.drawPath(tri, line);
        center = Offset(w * 0.50, h * 0.68);
        break;

      case SymKind.dryer:
        canvas.drawRect(Rect.fromLTWH(w * 0.10, h * 0.10, w * 0.80, h * 0.80), line);
        canvas.drawCircle(Offset(w * 0.50, h * 0.50), w * 0.30, line);
        center = Offset(w * 0.50, h * 0.50);
        break;

      case SymKind.iron:
        final iron = Path()
          ..moveTo(w * 0.08, h * 0.78)
          ..lineTo(w * 0.92, h * 0.78)
          ..cubicTo(w * 0.92, h * 0.58, w * 0.80, h * 0.36, w * 0.58, h * 0.36)
          ..lineTo(w * 0.08, h * 0.36)
          ..close();
        canvas.drawPath(iron, line);
        center = Offset(w * 0.45, h * 0.58);
        break;

      case SymKind.circle:
        canvas.drawCircle(Offset(w * 0.50, h * 0.50), w * 0.38, line);
        center = Offset(w * 0.50, h * 0.50);
        break;
    }

    // Heat dots
    if (dots > 0) {
      final r = w * 0.035;
      final gap = r * 3.4;
      final startX = center.dx - gap * (dots - 1) / 2;
      for (int i = 0; i < dots; i++) {
        canvas.drawCircle(Offset(startX + gap * i, center.dy), r, fill);
      }
    }

    // Label text (temperature or letter)
    if (label.isNotEmpty) {
      final tp = TextPainter(
        text: TextSpan(
          text: label,
          style: TextStyle(
            color: color,
            fontSize: w * 0.22,
            fontWeight: FontWeight.bold,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(
        canvas,
        Offset(center.dx - tp.width / 2, center.dy - tp.height / 2),
      );
    }

    // "Do not" cross
    if (crossed) {
      final cross = Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.06
        ..strokeCap = StrokeCap.round;
      canvas.drawLine(Offset(w * 0.05, h * 0.05), Offset(w * 0.95, h * 0.95), cross);
      canvas.drawLine(Offset(w * 0.95, h * 0.05), Offset(w * 0.05, h * 0.95), cross);
    }
  }

  @override
  bool shouldRepaint(covariant SymbolPainter old) {
    return old.kind != kind ||
        old.label != label ||
        old.dots != dots ||
        old.crossed != crossed ||
        old.color != color;
  }
}
