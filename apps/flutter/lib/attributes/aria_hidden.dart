// The aria-hidden screen. Each example sits between its markers, which carry its caption, and beside the text
// "Featured item". Every star but one has a label, so it would be read if nothing hid it.

import 'package:material_ui/material_ui.dart';

import '../parts.dart';

class AriaHidden extends StatelessWidget {
  const AriaHidden({super.key});
  @override
  Widget build(BuildContext context) {
    const featured = Text(' Featured item', style: textStyle);
    Widget row(List<Widget> children) => Row(mainAxisSize: MainAxisSize.min, children: children);
    return Stack12([
      const Caption('Hidden image'),
      row([
        // example: Hidden image
        const ExcludeSemantics(
          child: Icon(Icons.star, semanticLabel: 'Star', size: 24),
        ),
        // end example

        featured,
      ]),
      const Caption('Hidden text'),
      row([
        // example: Hidden text
        const ExcludeSemantics(
          child: Text('New', style: textStyle),
        ),
        // end example

        featured,
      ]),
      const Caption('Hidden with everything inside it'),
      row([
        // example: Hidden with everything inside it
        const ExcludeSemantics(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.star, semanticLabel: 'Star', size: 24),
              Text(' New', style: textStyle),
            ],
          ),
        ),
        // end example

        featured,
      ]),
      const Caption('Set to not hidden'),
      row([
        // example: Set to not hidden
        const ExcludeSemantics(
          excluding: false,
          child: Icon(Icons.star, semanticLabel: 'Star', size: 24),
        ),
        // end example

        featured,
      ]),
      const Caption('Not set'),
      row([
        // example: Not set
        const Icon(Icons.star, semanticLabel: 'Star', size: 24),
        // end example

        featured,
      ]),
      // An image with no name and nothing set, like an image with no alt text on the web.
      const Caption('Not set, with no name'),
      row([
        // example: Not set, with no name
        const Icon(Icons.star, size: 24),
        // end example

        featured,
      ]),
      // A mistake, shown on purpose so that it can be heard: ARIA in HTML says not to hide focusable elements.
      const Caption("Don't: hide a control"),
      row([
        // example: Don't: hide a control
        ExcludeSemantics(
          child: ElevatedButton(onPressed: () {}, child: const Text('Save')),
        ),
        // end example

        featured,
      ]),
    ]);
  }
}
