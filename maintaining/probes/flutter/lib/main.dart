// The A11y probe for Flutter: a home list of the 44 entries of the mapping, and one screen per entry.
// Each screen implements the options the entry's page recommends for Flutter and nothing else.
// Each entry's name matches its folder under maintaining/entries; the build checks that they do.
// An entry's number only sets its place in the list. It is never shown.
//
// Opening one entry directly, for the recorders:
//   Android  the intent extra  entry  set to its name, for example aria-live
//   iOS      the launch arguments  -entry aria-live
// Either way the native side hands it over on the a11yprobe/launch method channel.

import 'package:flutter/services.dart' show MethodChannel;
import 'package:material_ui/material_ui.dart';

import 'entries.dart';

/// The entry the recorder asked for when it started the app, if any.
Future<String?> entryFromLaunch() async {
  try {
    return await const MethodChannel('a11yprobe/launch').invokeMethod<String>('entry');
  } catch (_) {
    return null;
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(ProbeApp(await entryFromLaunch()));
}

class ProbeApp extends StatelessWidget {
  const ProbeApp(this.asked, {super.key});
  final String? asked;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'A11y probe Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: const Color(0xFF0A58CA), brightness: Brightness.light),
      // Starting on an entry's route puts the home list underneath it, so Back still works.
      initialRoute: asked != null && entries.any((e) => e.name == asked) ? '/$asked' : '/',
      onGenerateRoute: (settings) {
        final name = (settings.name ?? '/').replaceFirst('/', '');
        final match = entries.where((e) => e.name == name);
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => match.isEmpty ? const Home() : EntryScreen(match.first),
        );
      },
    );
  }
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (final kind in const ['state', 'role']) {
      rows.add(
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
          child: Semantics(header: true, child: Text(kind == 'state' ? 'States and properties' : 'Roles', style: Theme.of(context).textTheme.titleMedium)),
        ),
      );
      for (final e in entries.where((e) => e.kind == kind)) {
        rows.add(ListTile(title: Text(e.name), onTap: () => Navigator.of(context).pushNamed('/${e.name}')));
        rows.add(const Divider(height: 1));
      }
    }
    return Scaffold(
      appBar: AppBar(title: const Text('A11y probe Flutter')),
      // A plain column in a scroll view, so every row exists for the recorder, not only the ones on screen.
      body: SafeArea(child: SingleChildScrollView(child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: rows))),
    );
  }
}

class EntryScreen extends StatelessWidget {
  const EntryScreen(this.entry, {super.key});
  final Entry entry;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // The app bar gives the screen its Back button and its name as the heading.
      appBar: AppBar(title: Text(entry.name)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 48),
          child: entry.screen(),
        ),
      ),
    );
  }
}
