// The small pieces every screen uses for its captions, layout and styling.

import 'package:material_ui/material_ui.dart';

const _blue = Color(0xFF0A58CA);
const textStyle = TextStyle(fontSize: 17, color: Color(0xFF111111));

/// Something tappable that looks like a button and says nothing about itself: no role and no state.
/// It stands where an app's own visible widget would be. Each example wraps it in the `Semantics` its page asks for,
/// and the two become one element.
/// What it gives the screen reader is its text and a tap. A `symbol`, such as a drawn tick, is shown in front of the
/// label and kept from the screen reader, which hears the state from the `Semantics` instead.
class Pill extends StatelessWidget {
  const Pill(this.label, {this.symbol, this.onTap, super.key});
  final String label;
  final String? symbol;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        constraints: const BoxConstraints(minHeight: 44),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(color: const Color(0xFFE7EFFF), borderRadius: BorderRadius.circular(8)),
        child: symbol == null
            ? Text(label, style: const TextStyle(fontSize: 17, color: _blue))
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ExcludeSemantics(child: Text('$symbol ', style: const TextStyle(fontSize: 17, color: _blue))),
                  Text(label, style: const TextStyle(fontSize: 17, color: _blue)),
                ],
              ),
      ),
    );
  }
}

/// The caption above an example. The text is the example's name on the attribute's page.
class Caption extends StatelessWidget {
  const Caption(this.name, {super.key});
  final String name;

  @override
  Widget build(BuildContext context) => Text(name, style: const TextStyle(fontSize: 13, color: Color(0xFF666666)));
}

/// The captions and examples of one screen, stacked with a gap, each as wide as it needs to be.
class Stack12 extends StatelessWidget {
  const Stack12(this.children, {super.key});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [for (final c in children) Padding(padding: const EdgeInsets.only(bottom: 12), child: c)],
    );
  }
}
