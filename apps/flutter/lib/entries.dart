// The attributes the guide covers so far, in the order of the home list. Each has a file of its own in attributes/.
// An entry's name is the attribute's name, the same as its folder in the guide.

import 'package:material_ui/material_ui.dart';

import 'attributes/aria_checked.dart';
import 'attributes/aria_expanded.dart';
import 'attributes/aria_hidden.dart';
import 'attributes/aria_label.dart';
import 'attributes/aria_labelledby.dart';

class Entry {
  const Entry(this.name, this.screen);
  final String name;
  final Widget Function() screen;
}

final List<Entry> entries = [
  Entry('aria-label', () => const AriaLabel()),
  Entry('aria-labelledby', () => const AriaLabelledby()),
  Entry('aria-hidden', () => const AriaHidden()),
  Entry('aria-checked', () => const AriaChecked()),
  Entry('aria-expanded', () => const AriaExpanded()),
];
