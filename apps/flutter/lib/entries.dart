// The attributes the guide covers so far. One widget for each, with its own state, in Flutter.
// The comment on each is the option's name on the attribute's page.

import 'dart:io' show Platform;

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
    // Every star has a label, so it would be read if nothing hid it.
    const star = Icon(Icons.star, semanticLabel: 'Star', size: 24);
    const featured = Text(' Featured item', style: textStyle);
    Widget row(List<Widget> children) => Row(mainAxisSize: MainAxisSize.min, children: children);
    return Stack12([
      const Variant('Hidden image'),
      row([const ExcludeSemantics(child: star), featured]),
      const Variant('Hidden text'),
      row([const ExcludeSemantics(child: Text('New', style: textStyle)), featured]),
      const Variant('Hidden with everything inside it'),
      row([ExcludeSemantics(child: row([star, const Text(' New', style: textStyle)])), featured]),
      const Variant('Set to not hidden'),
      row([const ExcludeSemantics(excluding: false, child: star), featured]),
      const Variant('Not set'),
      row([star, featured]),
      // An image with no name and nothing set, like an image with no alt text on the web.
      const Variant('Not set, with no name'),
      row([const Icon(Icons.star, size: 24), featured]),
      // A mistake, shown on purpose so that it can be heard: ARIA in HTML says not to hide focusable elements.
      const Variant("Don't: hide a control"),
      row([ExcludeSemantics(child: ElevatedButton(onPressed: () {}, child: const Text('Save'))), featured]),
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
  bool? selectAll; // null is indeterminate
  bool remember = true;
  String box(bool? on) => on == null ? '▭' : (on ? '☑' : '☐');
  @override
  Widget build(BuildContext context) {
    return Stack12([
      const Variant('Checked or unchecked'),
      Semantics(
        checked: agreed,
        enabled: true,
        child: Pill('Agree to terms', symbol: box(agreed), onTap: () => setState(() => agreed = !agreed)),
      ),
      // Indeterminate to start with. A press checks it, and after that it checks and unchecks.
      const Variant('Indeterminate'),
      Semantics(
        checked: selectAll ?? false,
        mixed: selectAll == null,
        enabled: true,
        child: Pill('Select all', symbol: box(selectAll), onTap: () => setState(() => selectAll = selectAll != true)),
      ),
      const Variant('Not set'),
      const Btn('Read the terms'),
      // A mistake, shown on purpose so that it can be heard: the checkmark is drawn, but no state is given.
      const Variant("Don't: leave the state off"),
      Pill('Remember me', symbol: box(remember), onTap: () => setState(() => remember = !remember)),
    ]);
  }
}

// Set the expanded state
class AriaExpanded extends StatefulWidget {
  const AriaExpanded({super.key});
  @override
  State<AriaExpanded> createState() => _AriaExpandedState();
}

class _AriaExpandedState extends State<AriaExpanded> {
  bool delivery = false;
  bool returns = false;
  // The arrow points right when collapsed and down when expanded. The pill keeps it from the screen reader.
  String arrow(bool open) => open ? '▾' : '▸';
  void toggleDelivery() => setState(() => delivery = !delivery);
  @override
  Widget build(BuildContext context) {
    return Stack12([
      // TalkBack is given the expanded state, but VoiceOver is not (Flutter 3.50, heard by hand on 23 November 2026).
      // So on iOS the state is written into the label, which takes the place of the button's own text and tap. It is
      // not written into the label on Android too: there, TalkBack said nothing when the label changed, where the
      // expanded state is announced (heard by hand on 23 November 2026).
      const Variant('Collapsed or expanded'),
      Semantics(
        button: true,
        expanded: delivery,
        label: Platform.isIOS ? 'Delivery options, ${delivery ? 'expanded' : 'collapsed'}' : null,
        excludeSemantics: Platform.isIOS,
        onTap: Platform.isIOS ? toggleDelivery : null,
        child: Pill('Delivery options', symbol: arrow(delivery), onTap: toggleDelivery),
      ),
      if (delivery) const Text('Standard delivery takes 3 to 5 working days.', style: textStyle),
      const Variant('Not set'),
      const Btn('Contact us'),
      // A mistake, shown on purpose so that it can be heard: the arrow turns and the text shows, but no state is given.
      const Variant("Don't: leave the state off"),
      Semantics(button: true, child: Pill('Returns policy', symbol: arrow(returns), onTap: () => setState(() => returns = !returns))),
      if (returns) const Text('You can return an item within 30 days.', style: textStyle),
    ]);
  }
}

final List<Entry> entries = [
  Entry(1, 'aria-label', () => const AriaLabel()),
  Entry(2, 'aria-labelledby', () => const AriaLabelledby()),
  Entry(4, 'aria-hidden', () => const AriaHidden()),
  Entry(6, 'aria-checked', () => const AriaChecked()),
  Entry(7, 'aria-expanded', () => const AriaExpanded()),
];
