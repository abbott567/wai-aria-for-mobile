// The attributes the guide covers so far. One widget for each, with its own state, in Flutter.
// The comment on each is the option's name on the attribute's page.

import 'package:material_ui/material_ui.dart';

import 'parts.dart';

class Entry {
  const Entry(this.number, this.name, this.screen);
  final int number;
  final String name;
  final Widget Function() screen;
}

// Set the label
class AriaLabel extends StatelessWidget {
  const AriaLabel({super.key});
  @override
  Widget build(BuildContext context) {
    return Stack12([
      const Variant('An icon with no text'),
      Semantics(
        label: 'Search',
        button: true,
        child: GestureDetector(onTap: () {}, child: const ExcludeSemantics(child: Padding(padding: EdgeInsets.all(10), child: Icon(Icons.search, size: 28)))),
      ),
      const Variant('Visible text replaced'),
      Semantics(
        label: 'Close',
        button: true,
        child: GestureDetector(onTap: () {}, child: const ExcludeSemantics(child: Padding(padding: EdgeInsets.all(10), child: Text('X', style: TextStyle(fontSize: 28))))),
      ),
    ]);
  }
}

// Put the label in the field
class AriaLabelledby extends StatelessWidget {
  const AriaLabelledby({super.key});
  @override
  Widget build(BuildContext context) {
    return Stack12([
      const Variant('Named by one text element'),
      Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Postcode', style: textStyle),
          const SizedBox(width: 8),
          Semantics(label: 'Postcode', child: const SizedBox(width: 220, child: TextField(decoration: InputDecoration(border: OutlineInputBorder(), isDense: true)))),
        ],
      ),
      const Variant('Named by two text elements'),
      Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Amount', style: textStyle),
          const SizedBox(width: 8),
          Semantics(label: 'Amount in pounds', child: const SizedBox(width: 120, child: TextField(decoration: InputDecoration(border: OutlineInputBorder(), isDense: true)))),
          const SizedBox(width: 8),
          const Text('in pounds', style: textStyle),
        ],
      ),
    ]);
  }
}

// Exclude it
class AriaHidden extends StatelessWidget {
  const AriaHidden({super.key});
  @override
  Widget build(BuildContext context) {
    return const Stack12([
      Row(mainAxisSize: MainAxisSize.min, children: [ExcludeSemantics(child: Text('★', style: textStyle)), Text(' Featured item', style: textStyle)]),
    ]);
  }
}

// Set checked and enabled
class AriaChecked extends StatefulWidget {
  const AriaChecked({super.key});
  @override
  State<AriaChecked> createState() => _AriaCheckedState();
}

class _AriaCheckedState extends State<AriaChecked> {
  bool agreed = true;
  @override
  Widget build(BuildContext context) {
    return Stack12([
      Semantics(
        checked: agreed,
        enabled: true,
        child: Pill('Agree to terms', symbol: agreed ? '☑' : '☐', onTap: () => setState(() => agreed = !agreed)),
      ),
      Semantics(checked: false, mixed: true, enabled: true, child: Pill('Select all', symbol: '▭', onTap: () {})),
    ]);
  }
}

final List<Entry> entries = [
  Entry(1, 'aria-label', () => const AriaLabel()),
  Entry(2, 'aria-labelledby', () => const AriaLabelledby()),
  Entry(4, 'aria-hidden', () => const AriaHidden()),
  Entry(6, 'aria-checked', () => const AriaChecked()),
];
