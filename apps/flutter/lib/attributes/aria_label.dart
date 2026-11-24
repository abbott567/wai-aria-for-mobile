// The aria-label screen. Each example sits between its markers, which carry its caption.

import 'package:material_ui/material_ui.dart';

import '../parts.dart';

class AriaLabel extends StatelessWidget {
  const AriaLabel({super.key});
  @override
  Widget build(BuildContext context) {
    return Stack12([
      const Caption('An icon with no text'),

      // example: An icon with no text
      Semantics(
        label: 'Search',
        button: true,
        child: GestureDetector(
          onTap: () {},
          child: const ExcludeSemantics(
            child: Padding(padding: EdgeInsets.all(10), child: Icon(Icons.search, size: 28)),
          ),
        ),
      ),
      // end example

      const Caption('Visible text replaced'),

      // example: Visible text replaced
      Semantics(
        label: 'Close',
        button: true,
        child: GestureDetector(
          onTap: () {},
          child: const ExcludeSemantics(
            child: Padding(padding: EdgeInsets.all(10), child: Text('X', style: TextStyle(fontSize: 28))),
          ),
        ),
      ),
      // end example
    ]);
  }
}
