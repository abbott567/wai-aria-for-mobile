// The small pieces every screen uses.

import 'package:material_ui/material_ui.dart';

const _blue = Color(0xFF0A58CA);
const textStyle = TextStyle(fontSize: 17, color: Color(0xFF111111));
const headingStyle = TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Color(0xFF111111));

/// Something tappable that looks like a button and says nothing about itself: no role and no state.
/// Each screen wraps it in the `Semantics` its page asks for, and the two become one element.
/// A `symbol`, such as a drawn tick, is shown in front of the label and kept from the screen reader, which hears
/// the state from the `Semantics` instead.
class Pill extends StatelessWidget {
  const Pill(this.label, {this.symbol, this.onTap, this.on = false, super.key});
  final String label;
  final String? symbol;
  final VoidCallback? onTap;
  final bool on;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        constraints: const BoxConstraints(minHeight: 44),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(color: on ? const Color(0xFFCFE0FF) : const Color(0xFFE7EFFF), borderRadius: BorderRadius.circular(8)),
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

/// A plain button: `Semantics(button: true)`, which is what the button entry recommends.
class Btn extends StatelessWidget {
  const Btn(this.label, {this.onTap, super.key});
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Semantics(button: true, child: Pill(label, onTap: onTap ?? () {}));
}

/// Says which part of the page's option the next component shows, where there is more than one.
class Variant extends StatelessWidget {
  const Variant(this.name, {super.key});
  final String name;

  @override
  Widget build(BuildContext context) => Text(name, style: const TextStyle(fontSize: 13, color: Color(0xFF666666)));
}

/// The components of one screen, stacked with a gap, each as wide as it needs to be.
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

/// A bar part filled, for the slider and progress examples.
class Track extends StatelessWidget {
  const Track(this.fraction, {super.key});
  final double fraction;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      height: 12,
      decoration: BoxDecoration(color: const Color(0xFFCCCCCC), borderRadius: BorderRadius.circular(6)),
      alignment: Alignment.centerLeft,
      child: FractionallySizedBox(
        widthFactor: fraction.clamp(0, 1).toDouble(),
        child: Container(decoration: BoxDecoration(color: _blue, borderRadius: BorderRadius.circular(6))),
      ),
    );
  }
}
