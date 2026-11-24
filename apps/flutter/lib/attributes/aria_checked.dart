// The aria-checked screen. Each example sits between its markers, which carry its caption. An example with state has
// two marked parts: its state at the top of the class, and its widget further down.

import 'package:material_ui/material_ui.dart';

import '../parts.dart';

class AriaChecked extends StatefulWidget {
  const AriaChecked({super.key});
  @override
  State<AriaChecked> createState() => _AriaCheckedState();
}

class _AriaCheckedState extends State<AriaChecked> {
  // example: Checked or unchecked
  bool agreed = true;
  // end example

  // example: Indeterminate
  bool? selectAll; // null is indeterminate
  // end example

  // example: Don't: leave the state off
  bool remember = true;
  // end example

  @override
  Widget build(BuildContext context) {
    return Stack12([
      const Caption('Checked or unchecked'),

      // example: Checked or unchecked
      Semantics(
        checked: agreed,
        enabled: true,
        child: Pill('Agree to terms', symbol: agreed ? '☑' : '☐', onTap: () => setState(() => agreed = !agreed)),
      ),
      // end example

      // Indeterminate to start with. A press checks it, and after that it checks and unchecks.
      const Caption('Indeterminate'),

      // example: Indeterminate
      Semantics(
        checked: selectAll ?? false,
        mixed: selectAll == null,
        enabled: true,
        child: Pill(
          'Select all',
          symbol: selectAll == null ? '▭' : (selectAll! ? '☑' : '☐'),
          onTap: () => setState(() => selectAll = selectAll != true),
        ),
      ),
      // end example

      const Caption('Not set'),

      // example: Not set
      Semantics(
        button: true,
        child: Pill('Read the terms', onTap: () {}),
      ),
      // end example

      // A mistake, shown on purpose so that it can be heard: the checkmark is drawn, but no state is given.
      const Caption("Don't: leave the state off"),

      // example: Don't: leave the state off
      Pill('Remember me', symbol: remember ? '☑' : '☐', onTap: () => setState(() => remember = !remember)),
      // end example
    ]);
  }
}
