// The aria-labelledby screen. Each example sits between its markers, which carry its caption.

import 'package:material_ui/material_ui.dart';

import '../parts.dart';

class AriaLabelledby extends StatelessWidget {
  const AriaLabelledby({super.key});
  @override
  Widget build(BuildContext context) {
    return Stack12([
      const Caption('Named by one text element'),

      // example: Named by one text element
      Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Postcode', style: textStyle),
          const SizedBox(width: 8),
          Semantics(
            label: 'Postcode',
            child: const SizedBox(
              width: 220,
              child: TextField(decoration: InputDecoration(border: OutlineInputBorder(), isDense: true)),
            ),
          ),
        ],
      ),
      // end example

      const Caption('Named by two text elements'),

      // example: Named by two text elements
      Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Amount', style: textStyle),
          const SizedBox(width: 8),
          Semantics(
            label: 'Amount in pounds',
            child: const SizedBox(
              width: 120,
              child: TextField(decoration: InputDecoration(border: OutlineInputBorder(), isDense: true)),
            ),
          ),
          const SizedBox(width: 8),
          const Text('in pounds', style: textStyle),
        ],
      ),
      // end example
    ]);
  }
}
