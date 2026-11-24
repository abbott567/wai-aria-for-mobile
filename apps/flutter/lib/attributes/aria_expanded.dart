// The aria-expanded screen. Each example sits between its markers, which carry its caption. An example with state has
// two marked parts: its state at the top of the class, and its widget further down. The arrow on a button points
// right when collapsed and down when expanded. The pill keeps it from the screen reader.

import 'dart:io' show Platform;

import 'package:material_ui/material_ui.dart';

import '../parts.dart';

class AriaExpanded extends StatefulWidget {
  const AriaExpanded({super.key});
  @override
  State<AriaExpanded> createState() => _AriaExpandedState();
}

class _AriaExpandedState extends State<AriaExpanded> {
  // example: Collapsed or expanded
  bool delivery = false;
  void toggleDelivery() => setState(() => delivery = !delivery);
  // end example

  // example: Don't: leave the state off
  bool returns = false;
  // end example

  @override
  Widget build(BuildContext context) {
    return Stack12([
      // TalkBack is given the expanded state, but VoiceOver is not (Flutter 3.50, heard by hand on 23 November 2026).
      // So on iOS the state is written into the label, which takes the place of the button's own text and tap. It is
      // not written into the label on Android too: there, TalkBack said nothing when the label changed, where the
      // expanded state is announced (heard by hand on 23 November 2026).
      const Caption('Collapsed or expanded'),

      // example: Collapsed or expanded
      Semantics(
        button: true,
        expanded: delivery,
        label: Platform.isIOS ? 'Delivery options, ${delivery ? 'expanded' : 'collapsed'}' : null,
        excludeSemantics: Platform.isIOS,
        onTap: Platform.isIOS ? toggleDelivery : null,
        child: Pill('Delivery options', symbol: delivery ? '▾' : '▸', onTap: toggleDelivery),
      ),
      if (delivery) const Text('Standard delivery takes 3 to 5 working days.', style: textStyle),
      // end example

      const Caption('Not set'),

      // example: Not set
      Semantics(
        button: true,
        child: Pill('Contact us', onTap: () {}),
      ),
      // end example

      // A mistake, shown on purpose so that it can be heard: the arrow turns and the text shows, but no state is given.
      const Caption("Don't: leave the state off"),

      // example: Don't: leave the state off
      Semantics(
        button: true,
        child: Pill('Returns policy', symbol: returns ? '▾' : '▸', onTap: () => setState(() => returns = !returns)),
      ),
      if (returns) const Text('You can return an item within 30 days.', style: textStyle),
      // end example
    ]);
  }
}
