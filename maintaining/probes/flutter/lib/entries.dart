// The 44 entries. One widget per entry, each with its own state, implementing what the entry's page
// recommends for Flutter. The comment on each is the option's name on that page.

import 'package:flutter/foundation.dart' show TargetPlatform, defaultTargetPlatform;
import 'package:flutter/semantics.dart';
import 'package:material_ui/material_ui.dart';

import 'parts.dart';

class Entry {
  const Entry(this.number, this.name, this.screen);
  final int number;
  final String name;
  final Widget Function() screen;
  String get kind => number <= 21 ? 'state' : 'role';
}

void _announce(BuildContext context, String message) {
  SemanticsService.sendAnnouncement(View.of(context), message, Directionality.of(context));
}

// ---- States and properties ----------------------------------------------------------------------

// Set the label
class AriaLabel extends StatelessWidget {
  const AriaLabel({super.key});
  @override
  Widget build(BuildContext context) {
    return Stack12([
      Semantics(
        label: 'Search',
        button: true,
        child: GestureDetector(onTap: () {}, child: const ExcludeSemantics(child: Padding(padding: EdgeInsets.all(10), child: Icon(Icons.search, size: 28)))),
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
      Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Postcode', style: textStyle),
          const SizedBox(width: 8),
          Semantics(label: 'Postcode', child: const SizedBox(width: 220, child: TextField(decoration: InputDecoration(border: OutlineInputBorder(), isDense: true)))),
        ],
      ),
    ]);
  }
}

// Set the hint
class AriaDescribedby extends StatelessWidget {
  const AriaDescribedby({super.key});
  @override
  Widget build(BuildContext context) {
    return Stack12([Semantics(button: true, hint: 'Opens in a new window', child: Pill('Open report', onTap: () {}))]);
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

// Set expanded, and put it in the label for iOS
class AriaExpanded extends StatefulWidget {
  const AriaExpanded({super.key});
  @override
  State<AriaExpanded> createState() => _AriaExpandedState();
}

class _AriaExpandedState extends State<AriaExpanded> {
  bool open = false;
  void toggle() => setState(() => open = !open);
  @override
  Widget build(BuildContext context) {
    return Stack12([
      Semantics(
        button: true,
        expanded: open,
        value: open ? 'expanded' : 'collapsed',
        onExpand: open ? null : toggle,
        onCollapse: open ? toggle : null,
        child: Pill('Show details', onTap: toggle),
      ),
      if (open) const Text('Delivery takes 3 to 5 days.', style: textStyle),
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

// Set selected
class AriaSelected extends StatefulWidget {
  const AriaSelected({super.key});
  @override
  State<AriaSelected> createState() => _AriaSelectedState();
}

class _AriaSelectedState extends State<AriaSelected> {
  int folder = 0;
  @override
  Widget build(BuildContext context) {
    return Stack12([
      Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final (i, name) in const ['Inbox', 'Sent'].indexed)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Semantics(button: true, selected: folder == i, child: Pill(name, on: folder == i, onTap: () => setState(() => folder = i))),
            ),
        ],
      ),
    ]);
  }
}

// Set toggled and enabled
class AriaPressed extends StatefulWidget {
  const AriaPressed({super.key});
  @override
  State<AriaPressed> createState() => _AriaPressedState();
}

class _AriaPressedState extends State<AriaPressed> {
  bool bold = true;
  @override
  Widget build(BuildContext context) {
    return Stack12([Semantics(toggled: bold, enabled: true, child: Pill('Bold', on: bold, onTap: () => setState(() => bold = !bold)))]);
  }
}

// Set enabled false
class AriaDisabled extends StatelessWidget {
  const AriaDisabled({super.key});
  @override
  Widget build(BuildContext context) {
    return Stack12([Semantics(button: true, enabled: false, child: const Pill('Submit'))]);
  }
}

// Mark it selected
class AriaCurrent extends StatelessWidget {
  const AriaCurrent({super.key});
  @override
  Widget build(BuildContext context) {
    return Stack12([
      Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final (i, name) in const ['Home', 'Orders', 'Account'].indexed)
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Semantics(link: true, selected: i == 0, child: Text(name, style: const TextStyle(fontSize: 17, color: Color(0xFF0A58CA)))),
            ),
        ],
      ),
    ]);
  }
}

// Say it in the text
class AriaBusy extends StatefulWidget {
  const AriaBusy({super.key});
  @override
  State<AriaBusy> createState() => _AriaBusyState();
}

class _AriaBusyState extends State<AriaBusy> {
  String results = 'Not started';
  void load() {
    setState(() => results = 'Loading results');
    Future<void>.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      setState(() => results = '3 results loaded');
      _announce(context, 'Results loaded');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack12([Btn('Load results', onTap: load), Text(results, style: textStyle)]);
  }
}

// Put the error in the label and announce it
class AriaInvalid extends StatefulWidget {
  const AriaInvalid({super.key});
  @override
  State<AriaInvalid> createState() => _AriaInvalidState();
}

class _AriaInvalidState extends State<AriaInvalid> {
  static const message = 'Enter an email address in the correct format';
  final email = TextEditingController(text: 'craig@');
  bool invalid = false;
  void validate() {
    final bad = !email.text.contains('@') || email.text.endsWith('@');
    setState(() => invalid = bad);
    if (bad) _announce(context, message);
  }

  @override
  Widget build(BuildContext context) {
    return Stack12([
      // The message appears inside this column, so the button below is never rebuilt and keeps the screen reader's focus.
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            label: invalid ? 'Email, invalid, $message' : 'Email',
            child: SizedBox(width: 260, child: TextField(controller: email, decoration: const InputDecoration(border: OutlineInputBorder(), isDense: true))),
          ),
          if (invalid) const Padding(padding: EdgeInsets.only(top: 12), child: Text(message, style: TextStyle(fontSize: 14, color: Color(0xFFB00020)))),
        ],
      ),
      Btn('Validate', onTap: validate),
    ]);
  }
}

// Mark it a live region
class AriaLive extends StatefulWidget {
  const AriaLive({super.key});
  @override
  State<AriaLive> createState() => _AriaLiveState();
}

class _AriaLiveState extends State<AriaLive> {
  int basket = 0;
  @override
  Widget build(BuildContext context) {
    return Stack12([
      Btn('Add item', onTap: () => setState(() => basket++)),
      Semantics(liveRegion: true, child: Text('$basket items in basket', style: textStyle)),
    ]);
  }
}

// Use showDialog
class AriaModal extends StatelessWidget {
  const AriaModal({super.key});
  @override
  Widget build(BuildContext context) {
    return Stack12([
      Btn(
        'Delete item',
        onTap: () => showDialog<void>(
          context: context,
          builder: (dialog) => AlertDialog(
            title: const Text('Delete this item?'),
            content: const Text('This cannot be undone.'),
            actions: [
              TextButton(onPressed: () => Navigator.of(dialog).pop(), child: const Text('Cancel')),
              TextButton(onPressed: () => Navigator.of(dialog).pop(), child: const Text('Delete')),
            ],
          ),
        ),
      ),
    ]);
  }
}

// Value with increase and decrease
class AriaValuenow extends StatefulWidget {
  const AriaValuenow({super.key});
  @override
  State<AriaValuenow> createState() => _AriaValuenowState();
}

class _AriaValuenowState extends State<AriaValuenow> {
  int volume = 40;
  void move(int by) => setState(() => volume = (volume + by).clamp(0, 100));
  @override
  Widget build(BuildContext context) {
    return Stack12([
      Semantics(
        label: 'Volume',
        value: '$volume percent',
        increasedValue: '${(volume + 10).clamp(0, 100)} percent',
        decreasedValue: '${(volume - 10).clamp(0, 100)} percent',
        onIncrease: () => move(10),
        onDecrease: () => move(-10),
        child: Track(volume / 100),
      ),
    ]);
  }
}

// Combo box or menu role for Android, hint for iOS
class AriaHaspopup extends StatefulWidget {
  const AriaHaspopup({super.key});
  @override
  State<AriaHaspopup> createState() => _AriaHaspopupState();
}

class _AriaHaspopupState extends State<AriaHaspopup> {
  bool open = false;
  @override
  Widget build(BuildContext context) {
    return Stack12([
      Semantics(
        role: SemanticsRole.comboBox,
        expanded: open,
        hint: 'Opens a menu',
        child: Pill('Options', onTap: () => setState(() => open = !open)),
      ),
      if (open)
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [Btn('Rename', onTap: () => setState(() => open = false)), const SizedBox(width: 8), Btn('Delete', onTap: () => setState(() => open = false))],
        ),
    ]);
  }
}

// Give it a heading level
class AriaLevel extends StatelessWidget {
  const AriaLevel({super.key});
  @override
  Widget build(BuildContext context) {
    return Stack12([Semantics(headingLevel: 2, child: const Text('Delivery', style: headingStyle))]);
  }
}

// Put the position in the label
class AriaPosinset extends StatelessWidget {
  const AriaPosinset({super.key});
  @override
  Widget build(BuildContext context) {
    return Stack12([
      for (final (i, item) in const ['Apples', 'Pears', 'Plums'].indexed)
        Semantics(label: '$item, ${i + 1} of 3', child: ExcludeSemantics(child: Text(item, style: textStyle))),
    ]);
  }
}

// Put required in the label
class AriaRequired extends StatelessWidget {
  const AriaRequired({super.key});
  @override
  Widget build(BuildContext context) {
    return Stack12([
      const SizedBox(width: 260, child: TextField(decoration: InputDecoration(border: OutlineInputBorder(), isDense: true, labelText: 'Name (required)'))),
    ]);
  }
}

// Put the word in the label
class AriaRoledescription extends StatelessWidget {
  const AriaRoledescription({super.key});
  @override
  Widget build(BuildContext context) {
    return Stack12([Semantics(label: 'Welcome to the tour, slide', child: const ExcludeSemantics(child: Text('Welcome to the tour', style: textStyle)))]);
  }
}

// Order the elements
class AriaControls extends StatefulWidget {
  const AriaControls({super.key});
  @override
  State<AriaControls> createState() => _AriaControlsState();
}

class _AriaControlsState extends State<AriaControls> {
  bool shown = false;
  @override
  Widget build(BuildContext context) {
    return Stack12([
      Semantics(sortKey: const OrdinalSortKey(1), child: Btn('Toggle filters', onTap: () => setState(() => shown = !shown))),
      if (shown) Semantics(sortKey: const OrdinalSortKey(2), child: const Text('Filter panel content', style: textStyle)),
    ]);
  }
}

// ---- Roles --------------------------------------------------------------------------------------

// Set button
class ButtonRole extends StatelessWidget {
  const ButtonRole({super.key});
  @override
  Widget build(BuildContext context) => const Stack12([Btn('Save')]);
}

// Set link with a URL
class LinkRole extends StatelessWidget {
  const LinkRole({super.key});
  @override
  Widget build(BuildContext context) {
    return Stack12([
      Semantics(
        link: true,
        linkUrl: Uri.parse('https://example.com'),
        child: GestureDetector(
          onTap: () {},
          child: const Text('Delivery policy', style: TextStyle(fontSize: 17, color: Color(0xFF0A58CA), decoration: TextDecoration.underline)),
        ),
      ),
    ]);
  }
}

// Set checked and enabled
class CheckboxRole extends StatefulWidget {
  const CheckboxRole({super.key});
  @override
  State<CheckboxRole> createState() => _CheckboxRoleState();
}

class _CheckboxRoleState extends State<CheckboxRole> {
  bool updates = true;
  @override
  Widget build(BuildContext context) {
    return Stack12([
      Semantics(
        checked: updates,
        enabled: true,
        child: Pill('Send me updates', symbol: updates ? '☑' : '☐', onTap: () => setState(() => updates = !updates)),
      ),
    ]);
  }
}

// Checked in a mutually exclusive group, and selected on iOS
class RadioRole extends StatefulWidget {
  const RadioRole({super.key});
  @override
  State<RadioRole> createState() => _RadioRoleState();
}

class _RadioRoleState extends State<RadioRole> {
  String speed = 'Standard';
  @override
  Widget build(BuildContext context) {
    return Stack12([
      Semantics(
        role: SemanticsRole.radioGroup,
        label: 'Delivery speed',
        explicitChildNodes: true,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final name in const ['Standard', 'Express'])
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Semantics(
                  checked: speed == name,
                  inMutuallyExclusiveGroup: true,
                  selected: defaultTargetPlatform == TargetPlatform.iOS ? speed == name : null,
                  child: Pill(name, symbol: speed == name ? '◉' : '○', onTap: () => setState(() => speed = name)),
                ),
              ),
          ],
        ),
      ),
    ]);
  }
}

// Set toggled and enabled
class SwitchRole extends StatefulWidget {
  const SwitchRole({super.key});
  @override
  State<SwitchRole> createState() => _SwitchRoleState();
}

class _SwitchRoleState extends State<SwitchRole> {
  bool on = true;
  @override
  Widget build(BuildContext context) {
    return Stack12([Semantics(toggled: on, enabled: true, child: Pill('Notifications', on: on, onTap: () => setState(() => on = !on)))]);
  }
}

// Use TextField
class TextboxRole extends StatelessWidget {
  const TextboxRole({super.key});
  @override
  Widget build(BuildContext context) {
    return const Stack12([
      Variant('Text field'),
      SizedBox(width: 260, child: TextField(decoration: InputDecoration(border: OutlineInputBorder(), isDense: true, labelText: 'Town'))),
      Variant('Search field'),
      SizedBox(width: 260, child: TextField(decoration: InputDecoration(border: OutlineInputBorder(), isDense: true, labelText: 'Search'))),
    ]);
  }
}

// Combo box role, with a hint for iOS
class ComboboxRole extends StatefulWidget {
  const ComboboxRole({super.key});
  @override
  State<ComboboxRole> createState() => _ComboboxRoleState();
}

class _ComboboxRoleState extends State<ComboboxRole> {
  static const countries = ['United Kingdom', 'Ireland', 'France'];
  String country = countries.first;
  bool open = false;
  @override
  Widget build(BuildContext context) {
    return Stack12([
      Semantics(
        role: SemanticsRole.comboBox,
        expanded: open,
        hint: 'Opens a list',
        child: Pill('Country: $country', onTap: () => setState(() => open = !open)),
      ),
      if (open)
        for (final name in countries)
          Semantics(
            button: true,
            selected: country == name,
            child: Pill(
              name,
              on: country == name,
              onTap: () => setState(() {
                country = name;
                open = false;
              }),
            ),
          ),
    ]);
  }
}

// Set slider with a value
class SliderRole extends StatefulWidget {
  const SliderRole({super.key});
  @override
  State<SliderRole> createState() => _SliderRoleState();
}

class _SliderRoleState extends State<SliderRole> {
  int brightness = 60;
  void move(int by) => setState(() => brightness = (brightness + by).clamp(0, 100));
  @override
  Widget build(BuildContext context) {
    return Stack12([
      Semantics(
        slider: true,
        label: 'Brightness',
        value: '$brightness',
        increasedValue: '${(brightness + 10).clamp(0, 100)}',
        decreasedValue: '${(brightness - 10).clamp(0, 100)}',
        onIncrease: () => move(10),
        onDecrease: () => move(-10),
        child: Track(brightness / 100),
      ),
    ]);
  }
}

// Use the slider machinery
class SpinbuttonRole extends StatefulWidget {
  const SpinbuttonRole({super.key});
  @override
  State<SpinbuttonRole> createState() => _SpinbuttonRoleState();
}

class _SpinbuttonRoleState extends State<SpinbuttonRole> {
  int quantity = 2;
  void move(int by) => setState(() => quantity = (quantity + by).clamp(1, 10));
  @override
  Widget build(BuildContext context) {
    return Stack12([
      Semantics(
        label: 'Quantity',
        value: '$quantity',
        increasedValue: '${(quantity + 1).clamp(1, 10)}',
        decreasedValue: '${(quantity - 1).clamp(1, 10)}',
        onIncrease: () => move(1),
        onDecrease: () => move(-1),
        child: ExcludeSemantics(child: Text('Quantity: $quantity', style: textStyle)),
      ),
    ]);
  }
}

// Progress bar role
class ProgressbarRole extends StatelessWidget {
  const ProgressbarRole({super.key});
  @override
  Widget build(BuildContext context) {
    return Stack12([Semantics(role: SemanticsRole.progressBar, label: 'Upload', value: '70 percent', child: const Track(0.7))]);
  }
}

// Set a heading level
class HeadingRole extends StatelessWidget {
  const HeadingRole({super.key});
  @override
  Widget build(BuildContext context) {
    return Stack12([Semantics(headingLevel: 2, child: const Text('Your basket', style: headingStyle))]);
  }
}

// Set image with a label
class ImgRole extends StatelessWidget {
  const ImgRole({super.key});
  @override
  Widget build(BuildContext context) {
    return Stack12([
      Semantics(image: true, label: 'A red bicycle leaning on a wall', child: Container(width: 80, height: 40, color: const Color(0xFFCC3333))),
      Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          ExcludeSemantics(child: Container(width: 16, height: 16, decoration: const BoxDecoration(color: Color(0xFF999999), shape: BoxShape.circle))),
          const SizedBox(width: 8),
          const Text('Decorative dot before this text', style: textStyle),
        ],
      ),
    ]);
  }
}

// List roles
class ListRole extends StatelessWidget {
  const ListRole({super.key});
  @override
  Widget build(BuildContext context) {
    return Stack12([
      Semantics(
        role: SemanticsRole.list,
        explicitChildNodes: true,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [for (final item in const ['Apples', 'Pears', 'Plums']) Semantics(role: SemanticsRole.listItem, child: Text(item, style: textStyle))],
        ),
      ),
    ]);
  }
}

// Group and label
class TableRole extends StatelessWidget {
  const TableRole({super.key});
  @override
  Widget build(BuildContext context) {
    Widget cell(Widget child) => SizedBox(width: 120, child: child);
    return Stack12([
      Semantics(
        label: 'Prices',
        container: true,
        explicitChildNodes: true,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MergeSemantics(
              child: Row(mainAxisSize: MainAxisSize.min, children: [cell(const Text('Item', style: headingStyle)), cell(const Text('Price', style: headingStyle))]),
            ),
            for (final (item, price) in const [('Apples', '£1.20'), ('Pears', '£1.50')])
              MergeSemantics(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [cell(Text(item, style: textStyle)), cell(Semantics(label: 'Price, $price', child: ExcludeSemantics(child: Text(price, style: textStyle))))],
                ),
              ),
          ],
        ),
      ),
    ]);
  }
}

// Selected on the active tab
class TablistRole extends StatefulWidget {
  const TablistRole({super.key});
  @override
  State<TablistRole> createState() => _TablistRoleState();
}

class _TablistRoleState extends State<TablistRole> {
  int tab = 0;
  @override
  Widget build(BuildContext context) {
    return Stack12([
      Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final (i, name) in const ['Summary', 'Items'].indexed)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Semantics(button: true, selected: tab == i, child: Pill(name, on: tab == i, onTap: () => setState(() => tab = i))),
            ),
        ],
      ),
      Text(tab == 0 ? 'Two items, £2.70' : 'Apples, Pears', style: textStyle),
    ]);
  }
}

// Menu roles
class MenuRole extends StatefulWidget {
  const MenuRole({super.key});
  @override
  State<MenuRole> createState() => _MenuRoleState();
}

class _MenuRoleState extends State<MenuRole> {
  bool open = false;
  @override
  Widget build(BuildContext context) {
    return Stack12([
      Btn('Edit', onTap: () => setState(() => open = !open)),
      if (open)
        Semantics(
          role: SemanticsRole.menu,
          label: 'Edit',
          explicitChildNodes: true,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final name in const ['Cut', 'Copy', 'Paste'])
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Semantics(role: SemanticsRole.menuItem, child: Pill(name, onTap: () => setState(() => open = false))),
                ),
            ],
          ),
        ),
    ]);
  }
}

// Use showDialog with a heading
class DialogRole extends StatelessWidget {
  const DialogRole({super.key});
  @override
  Widget build(BuildContext context) {
    return Stack12([
      Btn(
        'Open dialog',
        onTap: () => showDialog<void>(
          context: context,
          builder: (dialog) => Dialog(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Semantics(headingLevel: 2, child: const Text('Edit name', style: headingStyle)),
                  const SizedBox(height: 12),
                  TextButton(onPressed: () => Navigator.of(dialog).pop(), child: const Text('Done')),
                ],
              ),
            ),
          ),
        ),
      ),
      Btn(
        'Open alert dialog',
        onTap: () => showDialog<void>(
          context: context,
          builder: (dialog) => AlertDialog(
            title: Semantics(headingLevel: 2, child: const Text('Discard changes?')),
            actions: [
              TextButton(onPressed: () => Navigator.of(dialog).pop(), child: const Text('Keep')),
              TextButton(onPressed: () => Navigator.of(dialog).pop(), child: const Text('Discard')),
            ],
          ),
        ),
      ),
    ]);
  }
}

// Live region or announcement
class AlertRole extends StatefulWidget {
  const AlertRole({super.key});
  @override
  State<AlertRole> createState() => _AlertRoleState();
}

class _AlertRoleState extends State<AlertRole> {
  String status = '';
  String alert = '';
  @override
  Widget build(BuildContext context) {
    return Stack12([
      const Variant('Live region'),
      Btn('Save draft', onTap: () => setState(() => status = 'Saved')),
      Semantics(liveRegion: true, child: Text(status, style: textStyle)),
      const Variant('Announcement'),
      Btn(
        'Break connection',
        onTap: () {
          setState(() => alert = 'Connection lost');
          _announce(context, 'Connection lost');
        },
      ),
      Text(alert, style: textStyle),
    ]);
  }
}

// Set tooltip
class TooltipRole extends StatelessWidget {
  const TooltipRole({super.key});
  @override
  Widget build(BuildContext context) {
    return Stack12([Semantics(button: true, tooltip: 'Prices include VAT', child: Pill('Info', onTap: () {}))]);
  }
}

// Merge or group
class GroupRole extends StatelessWidget {
  const GroupRole({super.key});
  @override
  Widget build(BuildContext context) {
    return const Stack12([
      MergeSemantics(child: Row(mainAxisSize: MainAxisSize.min, children: [Text('Two items, ', style: textStyle), Text('£2.70', style: textStyle)])),
    ]);
  }
}

// Use headings instead
class LandmarksRole extends StatelessWidget {
  const LandmarksRole({super.key});
  @override
  Widget build(BuildContext context) {
    return Stack12([Semantics(headingLevel: 2, child: const Text('Landmarks have no equivalent; use headings.', style: headingStyle))]);
  }
}

// Nothing to ask for
class SeparatorRole extends StatelessWidget {
  const SeparatorRole({super.key});
  @override
  Widget build(BuildContext context) {
    return const Stack12([Text('Before the rule', style: textStyle), SizedBox(width: 260, child: Divider()), Text('After the rule', style: textStyle)]);
  }
}

// Exclude it
class PresentationRole extends StatelessWidget {
  const PresentationRole({super.key});
  @override
  Widget build(BuildContext context) {
    return const Stack12([ExcludeSemantics(child: Text('▢', style: textStyle)), Text('Text after a presentational image', style: textStyle)]);
  }
}

final List<Entry> entries = [
  Entry(1, 'aria-label', () => const AriaLabel()),
  Entry(2, 'aria-labelledby', () => const AriaLabelledby()),
  Entry(3, 'aria-describedby', () => const AriaDescribedby()),
  Entry(4, 'aria-hidden', () => const AriaHidden()),
  Entry(5, 'aria-expanded', () => const AriaExpanded()),
  Entry(6, 'aria-checked', () => const AriaChecked()),
  Entry(7, 'aria-selected', () => const AriaSelected()),
  Entry(8, 'aria-pressed', () => const AriaPressed()),
  Entry(9, 'aria-disabled', () => const AriaDisabled()),
  Entry(10, 'aria-current', () => const AriaCurrent()),
  Entry(11, 'aria-busy', () => const AriaBusy()),
  Entry(12, 'aria-invalid', () => const AriaInvalid()),
  Entry(13, 'aria-live', () => const AriaLive()),
  Entry(14, 'aria-modal', () => const AriaModal()),
  Entry(15, 'aria-valuenow', () => const AriaValuenow()),
  Entry(16, 'aria-haspopup', () => const AriaHaspopup()),
  Entry(17, 'aria-level', () => const AriaLevel()),
  Entry(18, 'aria-posinset', () => const AriaPosinset()),
  Entry(19, 'aria-required', () => const AriaRequired()),
  Entry(20, 'aria-roledescription', () => const AriaRoledescription()),
  Entry(21, 'aria-controls', () => const AriaControls()),
  Entry(22, 'button', () => const ButtonRole()),
  Entry(23, 'link', () => const LinkRole()),
  Entry(24, 'checkbox', () => const CheckboxRole()),
  Entry(25, 'radio', () => const RadioRole()),
  Entry(26, 'switch', () => const SwitchRole()),
  Entry(27, 'textbox', () => const TextboxRole()),
  Entry(28, 'combobox', () => const ComboboxRole()),
  Entry(29, 'slider', () => const SliderRole()),
  Entry(30, 'spinbutton', () => const SpinbuttonRole()),
  Entry(31, 'progressbar', () => const ProgressbarRole()),
  Entry(32, 'heading', () => const HeadingRole()),
  Entry(33, 'img', () => const ImgRole()),
  Entry(34, 'list', () => const ListRole()),
  Entry(35, 'table', () => const TableRole()),
  Entry(36, 'tablist', () => const TablistRole()),
  Entry(37, 'menu', () => const MenuRole()),
  Entry(38, 'dialog', () => const DialogRole()),
  Entry(39, 'alert', () => const AlertRole()),
  Entry(40, 'tooltip', () => const TooltipRole()),
  Entry(41, 'group', () => const GroupRole()),
  Entry(42, 'landmarks', () => const LandmarksRole()),
  Entry(43, 'separator', () => const SeparatorRole()),
  Entry(44, 'presentation', () => const PresentationRole()),
];
